"""
의도 검증기(nl2sql/src/prompts/intent_validator_prompt.py) 프롬프트만 따로 평가하는 도구.

전체 파이프라인(판정 → 생성 → 검증 → 실행)을 돌리지 않고, 이미 생성된 SQL 에 검증기만 다시 적용한다.
프롬프트를 고칠 때마다 케이스당 LLM 1회로 "정상 SQL 을 거부한 수"와 "결함 SQL 을 통과시킨 수"를 잰다.

    collect  LangSmith 의 validator 실행 기록에서 견적 케이스를 모으고, SQL 을 DB 에서 실행해 정답(통과해야 하나)을 붙인다
    run      지금 프롬프트로 케이스마다 검증기를 한 번 부르고 정답과 비교한다

정답 기준(품질 하한): 견적 SQL 을 실행한 결과가 실행기(tools/nl2sql_eval.py)의 견적 검사
(필수 칸, CPU–보드·램–보드·GPU–파워 호환, 예산 합계)를 모두 통과하면 "통과해야 함", 하나라도 실패하면 "거부해야 함".
SQL 실행이 실패하면(문법·권한) 케이스에서 뺀다 — 검증기의 EXPLAIN 단계가 이미 막는 경우라서다.

사용법:
    python tools/intent_validator_eval.py collect            # LANGSMITH_READ_API_KEY 필요 (.env)
    python tools/intent_validator_eval.py run                # CEREBRAS_API_KEY 필요 (.env)
    python tools/intent_validator_eval.py run --limit 10 --delay 15

결과: docs/test/intent-validator/
    cases.jsonl              케이스 (질문, 입력, SQL, 정답, 원래 판정)
    runs/<시각>/results.jsonl  케이스별 판정
    runs/<시각>/report.md      요약 (프롬프트 해시, 혼동표, 틀린 케이스와 사유)

LLM 호출은 nl2sql 과 같은 모델·설정(Cerebras gpt-oss-120b, temperature 0, json 모드)으로 한다.
키 값은 어디에도 출력·기록하지 않는다.
"""

from __future__ import annotations

import argparse
import hashlib
import importlib.util
import json
import re
import sys
import time
import urllib.error
import urllib.request
from collections import Counter
from datetime import datetime
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT / "tools"))
sys.path.insert(0, str(ROOT / "nl2sql"))

import nl2sql_eval as E  # noqa: E402  (check_build, run_mysql 재사용)

OUT_DIR = ROOT / "docs/test/intent-validator"
CASES_PATH = OUT_DIR / "cases.jsonl"
PROMPT_PATH = ROOT / "nl2sql/src/prompts/intent_validator_prompt.py"
LANGSMITH_URL = "https://api.smith.langchain.com/api/v1/runs/query"
LANGSMITH_PROJECT_ID = "46df5795-d1db-4403-b8cf-594c1aa4986f"  # db_proj
CEREBRAS_URL = "https://api.cerebras.ai/v1/chat/completions"
MODEL = "gpt-oss-120b"
MAX_TOKENS = 8192


def env(name: str) -> str:
    for line in (ROOT / ".env").read_text(encoding="utf-8").splitlines():
        if line.startswith(f"{name}="):
            return line.split("=", 1)[1].strip().strip('"')
    sys.exit(f".env 에 {name} 가 없습니다.")


# ---------------------------------------------------------------------------
# 정답 기준: 견적 검사 스펙 (지난 테스트 질문 파일의 build_checks)
# ---------------------------------------------------------------------------

def known_build_checks() -> dict[str, dict]:
    checks: dict[str, dict] = {}
    for path in sorted((ROOT / "docs/test").glob("*/*questions.json")):
        for case in json.loads(path.read_text(encoding="utf-8")).get("cases", []):
            if case.get("build_checks") and case.get("question"):
                checks[case["question"]] = case["build_checks"]
    return checks


def run_rows(sql: str) -> tuple[list[dict] | None, str | None]:
    """SQL 을 MySQL 컨테이너에서 실행해 행(dict)을 돌려준다. 조회만 한다."""
    import subprocess
    result = subprocess.run(
        ["docker", "exec", "-i", E.MYSQL_CONTAINER, "sh", "-c",
         'mysql --default-character-set=utf8mb4 -u"$MYSQL_USER" -p"$MYSQL_PASSWORD" "$MYSQL_DATABASE" -B 2>&1 '
         '| grep -v "Using a password"'],
        input=sql.rstrip().rstrip(";") + ";", capture_output=True, text=True, encoding="utf-8", errors="replace")
    out = result.stdout.strip()
    if not out or out.startswith("ERROR"):
        return None, out[:300] or "빈 결과"
    lines = out.splitlines()
    header = lines[0].split("\t")
    return [dict(zip(header, line.split("\t"))) for line in lines[1:]], None


# ---------------------------------------------------------------------------
# collect
# ---------------------------------------------------------------------------

# 의도 검증이 들어온 시각(c73d145, 2026-11-29 17:15 KST). 그 전 validator 기록은 문법 검증만 해서
# "통과"가 의도 검증 통과를 뜻하지 않는다. 케이스로 쓰면 안 된다.
INTENT_SINCE = "2026-11-29T08:15:00"


def langsmith_validator_runs(key: str, max_pages: int = 100) -> list[dict]:
    runs, cursor = [], None
    for _ in range(max_pages):
        body = {"session": [LANGSMITH_PROJECT_ID], "limit": 40,
                "filter": f'and(eq(name, "validator"), gte(start_time, "{INTENT_SINCE}"))',
                "select": ["inputs", "outputs", "start_time"]}
        if cursor:
            body["cursor"] = cursor
        for attempt in range(6):
            req = urllib.request.Request(LANGSMITH_URL, data=json.dumps(body).encode(), method="POST",
                                         headers={"x-api-key": key, "Content-Type": "application/json"})
            try:
                page = json.load(urllib.request.urlopen(req, timeout=60))
                break
            except urllib.error.HTTPError as e:
                if e.code != 429:
                    raise
                time.sleep(min(int(e.headers.get("Retry-After") or 10), 30))
        else:
            sys.exit("LangSmith 요청 한도에 계속 걸립니다. 잠시 뒤 다시 실행하세요.")
        runs += page["runs"]
        cursor = (page.get("cursors") or {}).get("next")
        if not cursor:
            break
        time.sleep(2)
    return runs


def collect(args: argparse.Namespace) -> None:
    checks = known_build_checks()
    runs = langsmith_validator_runs(env("LANGSMITH_READ_API_KEY"))
    print(f"validator 실행 기록 {len(runs)}건")

    cases, seen, skipped = [], set(), Counter()
    for run in sorted(runs, key=lambda r: r["start_time"]):
        inputs, outputs = run.get("inputs") or {}, run.get("outputs") or {}
        question, sql = inputs.get("question") or "", (inputs.get("query") or "").strip()
        error = outputs.get("error") or ""
        if question not in checks:
            skipped["견적 검사 스펙 없음 (견적 아님)"] += 1
            continue
        if error and "의도" not in error:
            skipped["문법·EXPLAIN 실패 (의도 검증 전에 끝남)"] += 1
            continue
        key = (question, re.sub(r"\s+", " ", sql))
        if key in seen:
            skipped["같은 질문·SQL 중복"] += 1
            continue
        seen.add(key)
        rows, run_error = run_rows(sql)
        if rows is None:
            skipped["SQL 실행 실패"] += 1
            continue
        build = E.check_build(checks[question], rows)
        cases.append({
            "id": f"C{len(cases) + 1:03d}",
            "question": question,
            "inputs": {k: inputs.get(k) for k in ("schema_info", "programs", "program_specs", "usage",
                                                    "budget_min", "budget_max")},
            "query": sql,
            "expected_match": all(c["ok"] for c in build["checks"]),
            "build_checks": [c for c in build["checks"]],
            "original": {"match": not error, "reason": error.split(": ", 1)[-1] if error else "",
                         "at": run["start_time"]},
        })

    OUT_DIR.mkdir(parents=True, exist_ok=True)
    CASES_PATH.write_text("".join(json.dumps(c, ensure_ascii=False) + "\n" for c in cases), encoding="utf-8")
    exp = Counter(c["expected_match"] for c in cases)
    orig = Counter((c["expected_match"], c["original"]["match"]) for c in cases)
    print(f"케이스 {len(cases)}개 → {CASES_PATH.relative_to(ROOT)}")
    print(f"  정답: 통과해야 함 {exp[True]} / 거부해야 함 {exp[False]}")
    print(f"  원래 검증기: 정상인데 거부 {orig[(True, False)]}, 결함인데 통과 {orig[(False, True)]}, "
          f"맞게 통과 {orig[(True, True)]}, 맞게 거부 {orig[(False, False)]}")
    for reason, n in skipped.most_common():
        print(f"  뺀 기록: {reason} {n}")


# ---------------------------------------------------------------------------
# run
# ---------------------------------------------------------------------------

def defect_kind(case: dict) -> str:
    """정답 분류. ok: 견적 검사 전부 통과 / structural: 칸·module_id·호환 같은 구조 결함 /
    budget_only: 구조는 맞고 예산 합계만 어긋남.

    검증기는 SQL 만 보고 가격을 모르므로 합계가 예산 안인지 판단할 수 없다. 그래서 budget_only 는
    "거부해야 함"으로 세지 않고 따로 보여 준다. 품질 하한은 structural 을 통과시키지 않는 것이다.
    """
    failed = [c["name"] for c in case["build_checks"] if not c["ok"]]
    if not failed:
        return "ok"
    if all(name.startswith("견적: 합계") for name in failed):
        return "budget_only"
    return "structural"


def load_prompts():
    spec = importlib.util.spec_from_file_location("intent_validator_prompt", PROMPT_PATH)
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module.INTENT_SYSTEM_PROMPT, module.INTENT_HUMAN_PROMPT


def render(case: dict, human_template: str) -> str:
    """nl2sql/src/nodes/validator.py _check_intent 와 같은 값으로 채운다."""
    from tools.budget import format_part_budgets  # nl2sql/tools/budget.py
    inp = case["inputs"]
    budget_min, budget_max, usage = inp.get("budget_min"), inp.get("budget_max"), inp.get("usage") or ""
    part_budgets = ""
    if usage and budget_max is not None:
        part_budgets = f"- 용도: {usage}\n- 부품별 가격 상한:\n{format_part_budgets(usage, budget_max)}"
    values = {
        "schema_info": inp.get("schema_info") or "없음",
        "question": case["question"],
        "programs": ", ".join(inp.get("programs") or []) or "없음",
        "budget_min": f"{budget_min}원" if budget_min is not None else "제한 없음",
        "budget_max": f"{budget_max}원" if budget_max is not None else "제한 없음",
        "part_budgets": part_budgets,
        "query": case["query"],
        "program_specs": inp.get("program_specs") or "없음",  # 템플릿에 넣으면 쓰인다 (validator.py 도 같이 고쳐야 함)
    }
    return human_template.format(**{k: v for k, v in values.items() if "{" + k + "}" in human_template})


def call_llm(key: str, system: str, human: str) -> tuple[bool | None, str]:
    body = {"model": MODEL, "temperature": 0, "max_tokens": MAX_TOKENS, "response_format": {"type": "json_object"},
            "messages": [{"role": "system", "content": system}, {"role": "user", "content": human}]}
    for attempt in range(5):
        req = urllib.request.Request(CEREBRAS_URL, data=json.dumps(body).encode(), method="POST",
                                     headers={"Authorization": f"Bearer {key}", "Content-Type": "application/json"})
        try:
            data = json.load(urllib.request.urlopen(req, timeout=120))
            text = data["choices"][0]["message"]["content"]
            parsed = json.loads(text)
            return bool(parsed.get("match", True)), parsed.get("reason", "")
        except urllib.error.HTTPError as e:
            if e.code == 429:
                time.sleep(min(int(e.headers.get("retry-after") or 20), 60))
                continue
            return None, f"HTTP {e.code}"
        except (json.JSONDecodeError, KeyError) as e:
            return None, f"응답 해석 실패: {e}"
    return None, "LLM 요청 한도"


def run(args: argparse.Namespace) -> None:
    if not CASES_PATH.exists():
        sys.exit("cases.jsonl 이 없습니다. 먼저 collect 를 실행하세요.")
    cases = [json.loads(l) for l in CASES_PATH.read_text(encoding="utf-8").splitlines() if l.strip()]
    if args.only:
        cases = [c for c in cases if c["id"] in set(args.only.split(","))]
    if args.limit:
        cases = cases[:args.limit]
    system_raw, human_template = load_prompts()
    system = system_raw.format()  # ChatPromptTemplate 처럼 {{ }} → { }
    prompt_hash = hashlib.sha256(PROMPT_PATH.read_bytes()).hexdigest()[:12]
    key = env("CEREBRAS_API_KEY")

    out = OUT_DIR / "runs" / datetime.now().strftime("%Y%m%d-%H%M%S")
    out.mkdir(parents=True, exist_ok=True)
    results = []
    for i, case in enumerate(cases, 1):
        t0 = time.perf_counter()
        match, reason = call_llm(key, system, render(case, human_template))
        ms = round((time.perf_counter() - t0) * 1000)
        kind = defect_kind(case)
        verdict = ("오류" if match is None else
                   ("맞게 통과" if match else "정상인데 거부") if kind == "ok" else
                   ("구조 결함인데 통과" if match else "맞게 거부") if kind == "structural" else
                   ("예산만 어긋남-통과" if match else "예산만 어긋남-거부"))
        results.append({"id": case["id"], "question": case["question"], "expected_match": case["expected_match"],
                        "kind": kind, "match": match, "reason": reason, "verdict": verdict, "ms": ms,
                        "original_match": case["original"]["match"]})
        print(f"[{i:3}/{len(cases)}] {case['id']} {verdict:8} {ms / 1000:4.1f}s {case['question'][:30]}"
              + (f" | {reason[:80]}" if reason else ""))
        with open(out / "results.jsonl", "a", encoding="utf-8") as f:
            f.write(json.dumps(results[-1], ensure_ascii=False) + "\n")
        if i < len(cases):
            time.sleep(args.delay)

    write_report(out, results, prompt_hash)
    print(f"\n보고서: {(out / 'report.md').relative_to(ROOT)}")


def write_report(out: Path, results: list[dict], prompt_hash: str) -> None:
    c = Counter(r["verdict"] for r in results)
    kinds = Counter(r["kind"] for r in results)
    orig = Counter()
    for r in results:
        if r["kind"] == "ok":
            orig["정상인데 거부" if not r["original_match"] else "맞게 통과"] += 1
        elif r["kind"] == "structural":
            orig["구조 결함인데 통과" if r["original_match"] else "맞게 거부"] += 1
        else:
            orig["예산만 어긋남-통과" if r["original_match"] else "예산만 어긋남-거부"] += 1
    rows = [("**정상인데 거부** (너무 엄격 → 재생성 루프)", "정상인데 거부"),
            ("**구조 결함인데 통과** (품질 하한 붕괴)", "구조 결함인데 통과"),
            ("맞게 통과", "맞게 통과"), ("맞게 거부 (구조 결함)", "맞게 거부"),
            ("예산 합계만 어긋남 → 통과", "예산만 어긋남-통과"), ("예산 합계만 어긋남 → 거부", "예산만 어긋남-거부")]
    lines = [
        f"# 의도 검증기 평가 — {out.name}", "",
        f"- 프롬프트: `{PROMPT_PATH.relative_to(ROOT).as_posix()}` (sha256 앞 12자 `{prompt_hash}`)",
        f"- 케이스: {len(results)}개 — 견적 검사 전부 통과(ok) {kinds['ok']}, 구조 결함(structural) {kinds['structural']}, "
        f"예산 합계만 어긋남(budget_only) {kinds['budget_only']}",
        f"- 모델: Cerebras `{MODEL}`, temperature 0, json 모드",
        "- 목표: **정상인데 거부 → 0 에 가깝게, 구조 결함인데 통과 → 늘리지 않기.** 예산 합계는 검증기가 SQL 만 보고 알 수 없어 참고로만 본다.",
        "", "| 판정 | 지금 프롬프트 | 기록 당시 검증기 |", "|---|---|---|",
    ]
    lines += [f"| {label} | {c[key]} | {orig[key]} |" for label, key in rows]
    lines += [f"| 오류 (LLM) | {c['오류']} | |", "",
              "## 틀린 케이스", "", "| ID | 분류 | 질문 | 판정 | 검증기 사유 |", "|---|---|---|---|---|"]
    for r in results:
        if r["verdict"] in ("정상인데 거부", "구조 결함인데 통과", "오류"):
            lines.append(f"| {r['id']} | {r['kind']} | {r['question'][:40]} | {r['verdict']} | "
                         f"{r['reason'][:200].replace('|', '/')} |")
    (out / "report.md").write_text("\n".join(lines) + "\n", encoding="utf-8")


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    sub = parser.add_subparsers(dest="cmd", required=True)
    sub.add_parser("collect", help="LangSmith 에서 견적 케이스를 모으고 정답을 붙인다")
    p = sub.add_parser("run", help="지금 프롬프트로 케이스를 평가한다")
    p.add_argument("--limit", type=int, help="앞에서부터 N개만")
    p.add_argument("--only", help="케이스 ID, 쉼표로 구분")
    p.add_argument("--delay", type=float, default=13.0, help="케이스 사이 간격(초). Cerebras 분당 5회")
    args = parser.parse_args()
    {"collect": collect, "run": run}[args.cmd](args)


if __name__ == "__main__":
    main()
