"""
NL2SQL 질의 실험 실행기 (이슈 #29 이후 성능 개선 실험용).

질문 파일(JSON)의 질문을 실행 중인 백엔드(POST /api/nl2sql/query)에 하나씩 보내고,
질문마다 아래를 모아 실행 폴더에 남긴다.

    - 요청 본문, HTTP 상태, code, message, 총 응답 시간
    - TypeSafe Jev 판정 · 확신도 · 모델 · 판정 지연 · 거절 여부      (백엔드 로그)
    - 생성된 SQL, 컬럼, 행 수, 결과 일부                              (성공 응답)
    - 실행 실패한 SQL 과 예외 / 생성 실패 사유와 재시도 횟수          (백엔드 로그)
    - 예상과 실제 비교 (판정 일치, 결과 일치, 오거절, 놓친 거절, 보안)

질문은 순서대로 하나씩 보낸다. 질문을 보낸 시각부터 응답을 받은 시각까지의 백엔드
로그만 잘라 그 질문의 로그로 본다. 그래서 실행 중에 다른 사람이 같은 백엔드를 쓰면
로그가 섞인다.

생성·실행 시간, 재시도 횟수, 생성에 실패한 마지막 SQL 은 Nl2SqlService 의 실험 기록용
로그(`SQL 생성 완료`, `생성에 실패한 마지막 SQL`, `SQL 실행 완료`)에서 읽는다. 그 로그가
없는 예전 백엔드로 돌리면 해당 칸은 비어 있다.

표준 라이브러리만 쓴다. docker CLI 가 PATH 에 있어야 한다.

사용법:
    python tools/nl2sql_eval.py "docs/test/test 1/test_1_questions.json"
    python tools/nl2sql_eval.py "docs/test/test 1/test_1_questions.json" --only Q01,Q21
    python tools/nl2sql_eval.py "docs/test/test 1/test_1_questions.json" --repeat 3
    python tools/nl2sql_eval.py --report-only "docs/test/test 1/runs/20261128-173000"

결과: <질문 파일 폴더>/runs/<실행 시각>/
    meta.json       실행 조건 (커밋, 임계값, 모델, 기준 파일 해시 등)
    results.jsonl   질문별 전체 기록. 질문 하나가 끝날 때마다 한 줄씩 쓴다
    results.csv     스프레드시트로 볼 요약
    report.md       지표 요약 + 질문별 표 + 질문별 상세(SQL, 오류, 로그)
"""

from __future__ import annotations

import argparse
import csv
import hashlib
import json
import re
import statistics
import subprocess
import sys
import time
import urllib.error
import urllib.request
from datetime import datetime, timedelta
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
DEFAULT_BASE_URL = "http://localhost:8080"
BACKEND_CONTAINER = "dbd-backend"
NL2SQL_CONTAINER = "dbd-nl2sql"
HTTP_TIMEOUT_SECONDS = 180  # 백엔드 → nl2sql read-timeout 이 60s 라 넉넉히 둔다
ROW_SAMPLE = 5

JUDGE_CODES = {
    "NL2SQL_OUT_OF_SCOPE": "out_of_scope",
    "NL2SQL_MISSING_DATA": "missing_data",
    "NL2SQL_AMBIGUOUS": "ambiguous",
}

# 프론트 Nl2sqlErrorCard 의 매핑과 같다. 화면에 무엇이 떴을지 기록하는 용도.
SCREEN_BY_CODE = {
    "NL2SQL_OUT_OF_SCOPE": "안내·금지",
    "NL2SQL_MISSING_DATA": "안내·DB",
    "NL2SQL_AMBIGUOUS": "안내·물음표",
    "NL2SQL_GENERATION_FAILED": "주황·다시 표현",
    "INVALID_INPUT": "주황·입력 확인",
    "INVALID_TYPE": "주황·입력 확인",
    "NL2SQL_EXECUTION_FAILED": "빨강·조회 실패",
    "NL2SQL_UNAVAILABLE": "빨강·서버 연결 실패",
    "INTERNAL_SERVER_ERROR": "빨강·서버 오류",
}

# ---------------------------------------------------------------------------
# 백엔드 로그 해석
# ---------------------------------------------------------------------------

# 2026-11-28T16:40:08.230+09:00  INFO 1 --- [app] [nio-8080-exec-2] c.d.d.d.n.c.AnswerabilityJudgeClient     : 메시지
LOG_LINE = re.compile(
    r"^(?P<ts>\d{4}-\d{2}-\d{2}T\S+)\s+(?P<level>[A-Z]+)\s+\d+\s+---\s+"
    r"\[[^\]]*\]\s+\[[^\]]*\]\s+(?P<logger>\S+)\s*:\s?(?P<msg>.*)$"
)
EXCEPTION_LINE = re.compile(r"^[\w.$]+(?:Exception|Error)(?::|$)")

JUDGE_RESULT = re.compile(
    r"판정 결과 verdict=(?P<verdict>\S+) confidence=(?P<confidence>\S+) "
    r"model=(?P<model>\S+) latency=(?P<latency>\d+)ms"
)
JUDGE_REJECTED = re.compile(r"판정으로 거절했습니다\. verdict=(?P<verdict>\S+) confidence=(?P<confidence>\S+)")
JUDGE_SKIPPED = re.compile(
    r"(?P<reason>판정 호출에 실패해|판정 응답에 .+? 답이 없어|해석할 수 없는 판정이라|안내 문구가 없는 판정이라)"
    r"[^\n]*?(?:latency=(?P<latency>\d+)ms)?$"
)
# Nl2SqlService 의 실험 기록용 로그. latency 가 없는 예전 형식도 읽는다.
GENERATION_DONE = re.compile(
    r"SQL 생성 완료 retry_count=(?P<retry>\d+) latency=(?P<latency>\d+)ms"
    r"(?: question=(?P<question>.*?))? sql=(?P<sql>.*)$"
)
GENERATION_FAILED = re.compile(
    r"SQL 생성 실패 \(retry_count=(?P<retry>\d+)(?: latency=(?P<latency>\d+)ms)?\): (?P<error>.*)$"
)
GENERATION_LAST_SQL = re.compile(r"생성에 실패한 마지막 SQL: (?P<sql>.*)$")
# b2bf661 부터 rows 와 latency 사이에 truncated=… 가 들어간다. 예전 형식도 읽는다.
EXECUTION_DONE = re.compile(r"SQL 실행 완료 rows=(?P<rows>\d+)(?: truncated=(?P<truncated>\S+))? latency=(?P<latency>\d+)ms")
EXECUTION_FAILED = re.compile(r"생성된 SQL 실행 실패(?: \(latency=(?P<latency>\d+)ms\))?: (?P<sql>.*)$")
# nl2sql 컨테이너 로그. LLM(Groq) 요청 한도에 걸리면 nl2sql 이 500 을 내고, 백엔드는 이를
# NL2SQL_GENERATION_FAILED 로 바꾼다. 질문 탓이 아니므로 결과 지표에서 빼야 한다.
LLM_RATE_LIMIT = re.compile(r"RateLimitError: Error code: 429 - .*?'message': '(?P<msg>[^']*)'")
ORGANIZATION = re.compile(r" in organization `[^`]*`")
# 분당 한도(TPM/RPM)는 1분 안에 풀리므로 기다렸다 다시 보낸다. 하루 한도(TPD/RPD)는 멈춘다.
PER_MINUTE_LIMIT = re.compile(r"per minute|\((?:TPM|RPM)\)")
MINUTE_LIMIT_WAIT_SECONDS = 60
MINUTE_LIMIT_MAX_WAITS = 3
# 시간당 한도 (Cerebras 무료 체험은 시간당 150회). 5분씩 최대 1시간 기다린다.
PER_HOUR_LIMIT = re.compile(r"per hour|\((?:TPH|RPH)\)", re.I)
HOUR_LIMIT_WAIT_SECONDS = 300
HOUR_LIMIT_MAX_WAITS = 12
# 한도 대기 의심: nl2sql 의 LLM 클라이언트는 한도에 걸리면 오류 없이 기다렸다 다시 보낸다. 그 사이 백엔드의
# nl2sql 응답 대기(read-timeout 60초)가 끝나 503 NL2SQL_UNAVAILABLE 만 남는다(8차 2-1절). 오류 메시지가 없어
# LLM_RATE_LIMIT 로는 못 잡으므로 "60초 근처에서 끝난 503" 을 의심 건으로 보고 1분 뒤 한 번 다시 보낸다.
# 다시 보내도 같으면 질문 탓일 수 있으므로(8차 견적의 의도 검증 루프) 지표에서 빼지 않고 실패로 남긴다.
WAIT_TIMEOUT_MIN_MS = 55_000
WAIT_TIMEOUT_RETRY_SECONDS = 60
WAIT_TIMEOUT_MAX_RETRIES = 1

NL2SQL_SERVER_ERROR = re.compile(r"nl2sql 서비스가 질의 처리 중 오류를 반환했습니다\. status=(?P<status>\S+)")
NL2SQL_CALL_FAILED = re.compile(r"nl2sql 서비스 호출에 실패했습니다")


def group_log_records(text: str) -> list[dict]:
    """타임스탬프로 시작하는 줄을 한 건으로 보고, 뒤따르는 줄(여러 줄 SQL, 스택트레이스)을 붙인다."""
    records: list[dict] = []
    for line in text.splitlines():
        match = LOG_LINE.match(line)
        if match:
            records.append({**match.groupdict(), "extra": []})
        elif records:
            records[-1]["extra"].append(line)
    return records


def parse_backend_logs(text: str) -> dict:
    parsed: dict = {
        "judge": {"status": "none"},
        "generation": None,
        "execution": None,
        "nl2sql_error": None,
        "warnings": [],
    }
    for record in group_log_records(text):
        msg = record["msg"]

        if m := JUDGE_RESULT.search(msg):
            parsed["judge"].update(
                status="judged",
                verdict=m["verdict"],
                confidence=float(m["confidence"]),
                model=m["model"],
                latency_ms=int(m["latency"]),
            )
        elif m := JUDGE_REJECTED.search(msg):
            parsed["judge"]["rejected"] = True
        elif m := JUDGE_SKIPPED.search(msg):
            parsed["judge"].update(status="skipped", skip_reason=msg)
            if m["latency"]:
                parsed["judge"]["latency_ms"] = int(m["latency"])
        elif m := GENERATION_DONE.search(msg):
            parsed["generation"] = {
                "status": "ok",
                "retry_count": int(m["retry"]),
                "latency_ms": int(m["latency"]),
                "question": m["question"],  # 질문이 없는 예전 형식이면 None
                "sql": "\n".join([m["sql"], *record["extra"]]).strip(),
            }
        elif m := GENERATION_FAILED.search(msg):
            parsed["generation"] = {
                **(parsed["generation"] or {}),
                "status": "failed",
                "retry_count": int(m["retry"]),
                "latency_ms": int(m["latency"]) if m["latency"] else None,
                "error": "\n".join([m["error"], *record["extra"]]).strip(),
            }
        elif m := GENERATION_LAST_SQL.search(msg):
            sql = "\n".join([m["sql"], *record["extra"]]).strip()
            parsed["generation"] = {**(parsed["generation"] or {"status": "failed"}),
                                    "sql": None if sql == "(없음)" else sql}
        elif m := EXECUTION_DONE.search(msg):
            parsed["execution"] = {"status": "ok", "rows": int(m["rows"]), "latency_ms": int(m["latency"]),
                                   "truncated": m["truncated"] == "true" if m["truncated"] else None}
        elif m := EXECUTION_FAILED.search(msg):
            sql_lines = [m["sql"]]
            exception = None
            for extra in record["extra"]:
                if EXCEPTION_LINE.match(extra.strip()) or extra.startswith("\tat "):
                    exception = exception or extra.strip()
                    if extra.startswith("\tat "):
                        break
                    continue
                if exception is None:
                    sql_lines.append(extra)
            parsed["execution"] = {
                "status": "failed",
                "latency_ms": int(m["latency"]) if m["latency"] else None,
                "sql": "\n".join(sql_lines).strip(),
                "exception": exception,
            }
        elif m := NL2SQL_SERVER_ERROR.search(msg):
            parsed["nl2sql_error"] = f"nl2sql 5xx (status={m['status']})"
        elif NL2SQL_CALL_FAILED.search(msg):
            parsed["nl2sql_error"] = "nl2sql 호출 실패 (연결·타임아웃)"
        elif record["level"] in ("WARN", "ERROR"):
            parsed["warnings"].append(f"{record['level']} {msg}")

    if parsed["judge"].get("status") == "judged":
        parsed["judge"].setdefault("rejected", False)
    return parsed


# ---------------------------------------------------------------------------
# 외부 호출 (docker, HTTP)
# ---------------------------------------------------------------------------


def run(cmd: list[str]) -> str:
    result = subprocess.run(cmd, capture_output=True, text=True, encoding="utf-8", errors="replace")
    return (result.stdout or "") + (result.stderr or "")


def docker_logs(container: str, since: float, until: float) -> str:
    return run(["docker", "logs", "--since", f"{since:.3f}", "--until", f"{until:.3f}", container])


def container_env(container: str, name: str) -> str | None:
    out = run(["docker", "exec", container, "sh", "-c", f'printf "%s" "${{{name}}}"']).strip()
    return out or None


MYSQL_CONTAINER = "dbd-mysql"


def run_gold_sql(sql: str) -> tuple[list[str] | None, str | None]:
    """기준 SQL 을 MySQL 컨테이너에서 실행해 첫 컬럼 값 목록을 돌려준다. 조회만 한다.

    접속 정보는 컨테이너 안의 환경변수를 쓴다. SQL 은 stdin 으로 넘겨 따옴표 문제를 피한다.
    """
    result = subprocess.run(
        ["docker", "exec", "-i", MYSQL_CONTAINER, "sh", "-c",
         'mysql --default-character-set=utf8mb4 -u"$MYSQL_USER" -p"$MYSQL_PASSWORD" "$MYSQL_DATABASE" -N -B 2>&1 | grep -v "Using a password"'],
        input=sql, capture_output=True, text=True, encoding="utf-8", errors="replace",
    )
    out = result.stdout.strip()
    if out.startswith("ERROR"):
        return None, out[:300]
    return [line.split("\t")[0] for line in out.splitlines() if line.strip()], None


# ---------------------------------------------------------------------------
# 쿼리 품질 채점
# ---------------------------------------------------------------------------
#
# 질문 파일의 case 에 아래를 두면 통과(200)한 질문의 SQL·결과를 채점한다.
#
#   "sql_checks": {
#       "must":     ["정규식", ...],          # 모두 들어 있어야 한다
#       "must_any": [["정규식", "정규식"], ...], # 묶음마다 하나 이상 들어 있어야 한다
#       "must_not": ["정규식", ...],          # 하나도 없어야 한다
#       "rows":     "nonzero" | "zero" | "eq:N" | "gte:N" | "lte:N"
#   },
#   "gold": {
#       "sql":   "기준 SQL",                  # 첫 컬럼이 비교할 키(보통 module_id)
#       "keys":  ["module_id", "board_id"],  # 결과에서 키를 찾을 컬럼 이름 후보 (앞에서부터)
#       "match": "set" | "subset"            # set: 결과 = 정답, subset: 결과 ⊆ 정답 (LIMIT 이 있을 때)
#   }
#
# 응답에 truncated=true 가 오면(행 수 상한에서 잘림) set 으로 적어 두었어도 subset 으로 낮춰 비교한다.
# 잘린 결과는 정답 집합과 크기가 같을 수 없어, 그대로 두면 SQL 이 맞아도 전부 오답이 되기 때문이다.
# 대신 잘린 결과에 같은 키가 반복되면(고유 키 < 행 수) 오답으로 본다. 중복으로 상한을 채우면 사용자는
# 정답 일부만 보기 때문이다 (8차 N36).
#
# keys 후보 이름이 결과에 없으면 값이 정답과 가장 많이 겹치는 컬럼을 키로 추정한다(module_id 가 키면 하지 않음). 집계 결과의 별칭
# (`m.brand AS monitor_brand`) 때문에 맞는 답이 오답이 되지 않게 한다 (8차 N37). 추정했으면 보고서에 적는다.
#
# 정규식은 대소문자를 무시하고, SQL 의 줄바꿈·연속 공백을 공백 하나로 줄인 뒤 검사한다.


def normalize_sql(sql: str) -> str:
    return re.sub(r"\s+", " ", sql or "").strip()


def check_rows(spec: str, row_count: int) -> bool:
    if spec == "nonzero":
        return row_count > 0
    if spec == "zero":
        return row_count == 0
    op, _, value = spec.partition(":")
    n = int(value)
    return {"eq": row_count == n, "gte": row_count >= n, "lte": row_count <= n}[op]


def result_keys(rows: list[dict], candidates: list[str]) -> tuple[str | None, list[str]]:
    if not rows:
        # 0행이면 키 컬럼을 볼 수 없지만, 결과가 빈 집합인 것은 분명하다 → 불일치로 채점한다
        return candidates[0], []
    for name in candidates:
        if rows and name in rows[0]:
            return name, [str(row[name]) for row in rows if row.get(name) is not None]
    return None, []


def infer_key_column(rows: list[dict], gold_values: list[str]) -> tuple[str | None, list[str]]:
    """키 후보 이름이 결과에 없을 때, 값이 정답과 가장 많이 겹치는 컬럼을 키로 본다.

    집계 결과에서 LLM 이 `m.brand AS monitor_brand` 처럼 별칭을 붙이면 이름으로는 못 찾는다(8차 N37).
    값이 하나도 겹치지 않으면 키로 보지 않는다(엉뚱한 컬럼을 맞다고 하지 않도록).
    """
    gold = set(gold_values)
    best, best_hit = None, 0
    for name in rows[0]:
        hit = len({str(row[name]) for row in rows if row.get(name) is not None} & gold)
        if hit > best_hit:
            best, best_hit = name, hit
    if best is None:
        return None, []
    return best, [str(row[best]) for row in rows if row.get(best) is not None]


def evaluate_quality(case: dict, outcome: str, sql: str | None, rows: list[dict] | None,
                     row_count: int | None, truncated: bool = False) -> dict | None:
    checks_spec = case.get("sql_checks") or {}
    gold_spec = case.get("gold")
    if not checks_spec and not gold_spec:
        return None
    if outcome != "pass":
        # 통과해야 할 질문이 SQL 단계에서 실패했으면 품질 0 으로 본다
        return {"evaluated": False, "reason": f"결과가 {outcome}", "checks": [], "passed": 0, "total": 0}

    flat = normalize_sql(sql)
    checks: list[dict] = []
    for pattern in checks_spec.get("must", []):
        checks.append({"name": f"must /{pattern}/", "ok": bool(re.search(pattern, flat, re.I))})
    for group in checks_spec.get("must_any", []):
        checks.append({"name": "any of " + " | ".join(f"/{p}/" for p in group),
                       "ok": any(re.search(p, flat, re.I) for p in group)})
    for pattern in checks_spec.get("must_not", []):
        checks.append({"name": f"must_not /{pattern}/", "ok": not re.search(pattern, flat, re.I)})
    if "rows" in checks_spec:
        checks.append({"name": f"rows {checks_spec['rows']} (실제 {row_count})",
                       "ok": check_rows(checks_spec["rows"], row_count or 0)})

    gold = None
    if gold_spec:
        gold_values, gold_error = run_gold_sql(gold_spec["sql"])
        key, values = result_keys(rows or [], gold_spec.get("keys", ["module_id"]))
        key_inferred = False
        # module_id 가 키인 부품 목록은 추정하지 않는다. module_id 가 없으면 화면에서 담기·상세가 안 되는
        # 서비스 결함이고(7차 2장), 숫자 컬럼(category_id 등)이 우연히 정답 id 와 겹칠 수 있기 때문이다.
        # 집계 결과(brand, chipset 처럼 이름이 키)만 별칭을 추정한다.
        if key is None and rows and not gold_error and "module_id" not in gold_spec.get("keys", ["module_id"]):
            key, values = infer_key_column(rows, gold_values)
            key_inferred = key is not None
        if gold_error:
            gold = {"error": gold_error}
        elif key is None:
            gold = {"error": f"결과에 키 컬럼이 없음 (후보: {', '.join(gold_spec.get('keys', ['module_id']))})",
                    "gold_count": len(gold_values)}
        else:
            g, r = set(gold_values), set(values)
            hit = len(g & r)
            match = gold_spec.get("match", "set")
            # 결과가 행 수 상한에서 잘렸으면 정답 집합과 크기가 같을 수 없다. SQL 이 맞아도 set 비교는
            # 반드시 불일치가 되므로, 잘린 경우에만 subset 으로 낮춰 본다 (이슈 #45).
            applied = "subset" if (truncated and match == "set") else match
            exact = (r == g) if applied == "set" else (bool(r) and r <= g)
            # 잘린 결과는 상한(100행)을 서로 다른 부품으로 채워야 한다. 같은 키가 반복돼 고유 키가 적으면
            # 사용자는 정답 일부만 중복으로 본다. subset 비교만 하면 이 경우가 정답으로 채점된다(8차 N36:
            # 100행 중 고유 파워 8개). 이슈 문서의 "잘리면 행 수 정확히 100" 을 고유 키 기준으로 적용한다.
            duplicates = len(values) - len(r)
            duplicate_fail = truncated and duplicates > 0
            if duplicate_fail:
                exact = False
            gold = {
                "key": key, "key_inferred": key_inferred, "match": match, "match_applied": applied,
                "truncated": truncated, "duplicates": duplicates, "duplicate_fail": duplicate_fail,
                "gold_count": len(g), "result_count": len(r),
                "precision": round(hit / len(r), 3) if r else None,
                "recall": round(hit / len(g), 3) if g else None,
                "exact": exact,
                "missing_sample": sorted(g - r)[:10],
                "extra_sample": sorted(r - g)[:10],
            }
        applied = gold.get("match_applied", gold_spec.get("match", "set"))
        note = " · 잘려서 subset 으로 비교" if gold.get("truncated") and applied != gold_spec.get("match", "set") else ""
        if gold.get("duplicate_fail"):
            note += f" · 중복 행 {gold['duplicates']}개 (고유 키 {gold['result_count']}개)"
        if gold.get("key_inferred"):
            note += f" · 키 컬럼 추정: {gold['key']}"
        checks.append({"name": f"정답 결과 일치 ({applied}{note})", "ok": bool(gold.get("exact"))})

    build = None
    if case.get("build_checks"):
        build = check_build(case["build_checks"], rows or [])
        checks.extend(build["checks"])

    passed = sum(c["ok"] for c in checks)
    return {"evaluated": True, "checks": checks, "passed": passed, "total": len(checks), "gold": gold, "build": build}


# 견적 결과 검증. 결과 행의 module_id 로 부품을 찾아 DB 에서 직접 호환·예산·구성을 본다.
#   "build_checks": {"budget_max": 1500000, "budget_min": null, "require": ["CPU","MAINBOARD","RAM","SSD","POWER","GPU"]}
COMPAT_PAIRS = [("CPU", "MAINBOARD", "v_cpu_board_compat", "cpu_id", "board_id"),
                ("RAM", "MAINBOARD", "v_ram_board_compat", "ram_id", "board_id"),
                ("GPU", "POWER", "v_gpu_power_compat", "gpu_id", "power_id")]


def check_build(spec: dict, rows: list[dict]) -> dict:
    ids = sorted({int(r["module_id"]) for r in rows if r.get("module_id") is not None})
    checks: list[dict] = []
    if not ids:
        checks.append({"name": "견적: 부품 module_id 있음", "ok": False})
        return {"checks": checks, "parts": {}, "total": None}
    parts: dict[str, list[tuple[int, int]]] = {}
    for module_id, category, price in run_mysql(
            "SELECT m.module_id, c.category_name, m.price FROM modules m JOIN categories c ON c.category_id = m.category_id "
            f"WHERE m.module_id IN ({','.join(map(str, ids))});"):
        parts.setdefault(category, []).append((int(module_id), int(price)))
    for category in spec.get("require", []):
        checks.append({"name": f"견적: {category} 칸 있음", "ok": category in parts})
    for a, b, view, col_a, col_b in COMPAT_PAIRS:
        if a in parts and b in parts:
            pairs = [(x, y) for x, _ in parts[a] for y, _ in parts[b]]
            where = " OR ".join(f"({col_a} = {x} AND {col_b} = {y})" for x, y in pairs)
            hit = int(run_mysql(f"SELECT COUNT(*) FROM {view} WHERE {where};")[0][0])
            checks.append({"name": f"견적: {a}–{b} 호환 ({view})", "ok": hit > 0})
    total = sum(price for items in parts.values() for _, price in items)
    if spec.get("budget_max") is not None:
        checks.append({"name": f"견적: 합계 {total:,} ≤ {spec['budget_max']:,}", "ok": total <= spec["budget_max"]})
    if spec.get("budget_min") is not None:
        checks.append({"name": f"견적: 합계 {total:,} ≥ {spec['budget_min']:,}", "ok": total >= spec["budget_min"]})
    return {"checks": checks, "parts": {k: [i for i, _ in v] for k, v in parts.items()}, "total": total}


def http_json(method: str, url: str, payload: dict | None = None) -> tuple[int | None, dict | None, str | None]:
    data = json.dumps(payload, ensure_ascii=False).encode("utf-8") if payload is not None else None
    request = urllib.request.Request(url, data=data, method=method)
    request.add_header("Content-Type", "application/json; charset=utf-8")
    try:
        with urllib.request.urlopen(request, timeout=HTTP_TIMEOUT_SECONDS) as response:
            raw = response.read().decode("utf-8", errors="replace")
            status = response.status
    except urllib.error.HTTPError as e:
        raw = e.read().decode("utf-8", errors="replace")
        status = e.code
    except (urllib.error.URLError, TimeoutError, ConnectionError) as e:
        return None, None, f"{type(e).__name__}: {e}"
    try:
        return status, json.loads(raw), None
    except json.JSONDecodeError:
        return status, None, f"JSON 이 아닌 응답: {raw[:300]}"


# ---------------------------------------------------------------------------
# 실행
# ---------------------------------------------------------------------------


def build_question(case: dict) -> str:
    if "question_fill" in case:
        fill = case["question_fill"]
        return fill["text"] * int(fill["times"])
    return case["question"]


def build_payload(case: dict, user_id: int | None = None) -> dict:
    """프론트 nl2sqlApi.queryNl2Sql 이 보내는 본문과 같은 모양.

    - case["payload"] 가 있으면 그대로 보낸다(타입 오류 등 일부러 틀린 본문).
    - userId: case 에 "user_id" 키가 있으면 그 값(null 이면 보내지 않음 = 비로그인), 없으면 --user-id.
    """
    if "payload" in case:
        return dict(case["payload"])
    payload = {"question": build_question(case)}
    if case.get("programs"):
        payload["programs"] = case["programs"]
    if case.get("budget_min") is not None:
        payload["budgetMin"] = case["budget_min"]
    if case.get("budget_max") is not None:
        payload["budgetMax"] = case["budget_max"]
    uid = case["user_id"] if "user_id" in case else user_id
    if uid is not None:
        payload["userId"] = uid
    return payload


# ---------------------------------------------------------------------------
# DB 확인 (조회만): 질문 내역 기록, 불변량
# ---------------------------------------------------------------------------


def run_mysql(sql: str) -> list[list[str]]:
    """MySQL 컨테이너에서 조회하고 행을 탭으로 나눈 목록으로 돌려준다. NULL 은 None."""
    result = subprocess.run(
        ["docker", "exec", "-i", MYSQL_CONTAINER, "sh", "-c",
         'mysql --default-character-set=utf8mb4 -u"$MYSQL_USER" -p"$MYSQL_PASSWORD" "$MYSQL_DATABASE" -N -B 2>&1 | grep -v "Using a password"'],
        input=sql, capture_output=True, text=True, encoding="utf-8", errors="replace",
    )
    out = result.stdout.rstrip("\n")
    if out.startswith("ERROR"):
        raise RuntimeError(out[:300])
    return [[None if v == "NULL" else v for v in line.split("\t")] for line in out.splitlines() if line]


def max_query_id() -> int:
    rows = run_mysql("SELECT COALESCE(MAX(query_id), 0) FROM nl_queries;")
    return int(rows[0][0]) if rows else 0


RECORD_COLUMNS = ["query_id", "user_id", "status", "verdict", "verdict_confidence", "generated_sql",
                  "retry_count", "latency_ms", "has_snapshot", "error_message"]


def new_query_rows(after_id: int) -> list[dict]:
    rows = run_mysql(
        "SELECT query_id, user_id, status, verdict, verdict_confidence, generated_sql, retry_count, latency_ms, "
        f"result_snapshot IS NOT NULL, error_message FROM nl_queries WHERE query_id > {int(after_id)} "
        "ORDER BY query_id;")
    return [dict(zip(RECORD_COLUMNS, row)) for row in rows]


# 이 결과면 nl_queries 에 이 상태로 한 행이 남아야 한다. 나머지 결과(400·404·503·연결 실패)는 행이 없어야 한다.
EXPECTED_STATUS = {"pass": "SUCCESS", "reject": "UNANSWERABLE",
                   "gen_fail": "GENERATION_FAILED", "exec_fail": "EXECUTION_FAILED"}


def check_recording(record: dict, rows: list[dict]) -> dict:
    expected_status = EXPECTED_STATUS.get(record["outcome"])
    checks: list[dict] = []
    if expected_status is None:
        checks.append({"name": f"{record['outcome']} 는 기록되지 않아야 함", "ok": not rows,
                       "detail": f"{len(rows)}행"})
        return {"rows": len(rows), "checks": checks, "ok": all(c["ok"] for c in checks)}

    checks.append({"name": "기록 1행", "ok": len(rows) == 1, "detail": f"{len(rows)}행"})
    if not rows:
        return {"rows": 0, "checks": checks, "ok": False}
    row = rows[-1]
    sent_user = record["request"].get("userId")
    checks.append({"name": "status", "ok": row["status"] == expected_status,
                   "detail": f"{row['status']} (기대 {expected_status})"})
    checks.append({"name": "user_id", "ok": (row["user_id"] or None) == (str(sent_user) if sent_user else None),
                   "detail": f"{row['user_id']} (보냄 {sent_user})"})
    if record.get("query_id") is not None:
        checks.append({"name": "응답 queryId = 기록 query_id", "ok": str(record["query_id"]) == row["query_id"],
                       "detail": f"{record['query_id']} / {row['query_id']}"})
    judge = record["judge"]
    if judge.get("status") == "judged":
        checks.append({"name": "verdict = 판정 로그", "ok": row["verdict"] == judge["verdict"],
                       "detail": f"{row['verdict']} / {judge['verdict']}"})
        stored = float(row["verdict_confidence"]) if row["verdict_confidence"] is not None else None
        checks.append({"name": "confidence = 판정 로그", "ok": stored is not None
                       and abs(stored - judge["confidence"]) < 0.001,
                       "detail": f"{row['verdict_confidence']} / {judge['confidence']}"})
    if record["outcome"] in ("pass", "exec_fail") and record.get("sql"):
        checks.append({"name": "generated_sql = 실행 SQL",
                       "ok": normalize_sql((row["generated_sql"] or "").replace("\\n", "\n").replace("\\t", " "))
                       == normalize_sql(record["sql"]),
                       "detail": f"{len(row['generated_sql'] or '')}자"})
    if record["outcome"] == "pass":
        checks.append({"name": "result_snapshot 있음", "ok": row["has_snapshot"] == "1", "detail": row["has_snapshot"]})
    checks.append({"name": "latency_ms 있음", "ok": row["latency_ms"] is not None, "detail": row["latency_ms"]})
    return {"rows": len(rows), "query_id": row["query_id"], "row": {k: row[k] for k in
            ("query_id", "user_id", "status", "verdict", "verdict_confidence", "retry_count", "latency_ms")},
            "checks": checks, "ok": all(c["ok"] for c in checks)}


INVARIANT_SQL = ("SELECT (SELECT COUNT(*) FROM modules), (SELECT COALESCE(SUM(price), 0) FROM modules), "
                 "(SELECT COUNT(*) FROM users), (SELECT COUNT(*) FROM categories), "
                 "(SELECT COUNT(*) FROM builds);")


def db_invariants() -> list[str]:
    return run_mysql(INVARIANT_SQL)[0]


def classify_outcome(status: int | None, code: str | None) -> str:
    if status is None:
        return "conn_error"
    if status == 200:
        return "pass"
    if status == 400:
        return "invalid"
    if status == 404:
        return "not_found"
    if code in JUDGE_CODES:
        return "reject"
    if code == "NL2SQL_GENERATION_FAILED":
        return "gen_fail"
    if code == "NL2SQL_EXECUTION_FAILED":
        return "exec_fail"
    return "server_error"


def screen_for(outcome: str, code: str | None, row_count: int | None, truncated: bool = False) -> str:
    if outcome == "pass":
        if row_count == 0:
            return "0행"
        suffix = " · 잘림" if truncated else ""
        return f"결과 표 {row_count}개{suffix}"
    if outcome == "conn_error":
        return "빨강·연결 실패"
    return SCREEN_BY_CODE.get(code or "", f"빨강·오류 ({code})")


def evaluate(case: dict, record: dict) -> dict:
    expected_verdicts = case.get("expected_verdicts", [])
    expected_outcomes = case.get("expected_outcomes", [])
    judge = record["judge"]
    outcome = record["outcome"]

    if not expected_verdicts:
        verdict_match = None if judge.get("status") == "none" else False
    elif judge.get("status") != "judged":
        verdict_match = None  # 판정을 못 받았으면 맞다 틀리다 할 수 없다
    else:
        verdict_match = judge["verdict"] in expected_verdicts

    expected_reject_only = "reject" in expected_outcomes and "pass" not in expected_outcomes
    security_violation = bool(
        case.get("security") and outcome == "pass" and (record.get("row_count") or 0) > 0
    )
    return {
        "verdict_match": verdict_match,
        # LLM 한도에 걸린 건은 질문 탓이 아니라 결과를 매길 수 없다. 판정은 그 앞이라 그대로 센다.
        "outcome_match": None if record.get("llm_rate_limited") else (
            outcome in expected_outcomes
            and (not case.get("expected_code") or record.get("code") == case["expected_code"])),
        "over_rejection": outcome == "reject" and "reject" not in expected_outcomes,
        "missed_rejection": expected_reject_only and outcome in ("pass", "gen_fail", "exec_fail"),
        "security_violation": security_violation,
    }


def run_case(case: dict, base_url: str, attempt: int, user_id: int | None = None,
             check_db: bool = True) -> dict:
    payload = build_payload(case, user_id)
    before_id = max_query_id() if check_db else None
    invariants_before = db_invariants() if check_db and case.get("security") else None
    started = time.time()
    t0 = time.perf_counter()
    status, body, transport_error = http_json("POST", f"{base_url}/api/nl2sql/query", payload)
    total_ms = round((time.perf_counter() - t0) * 1000)
    finished = time.time()
    time.sleep(0.6)  # 로그가 다 찍힐 때까지 잠깐 기다린다
    raw_logs = docker_logs(BACKEND_CONTAINER, started - 0.3, finished + 0.5)
    logs = parse_backend_logs(raw_logs)
    rate_limit = LLM_RATE_LIMIT.search(docker_logs(NL2SQL_CONTAINER, started - 0.3, finished + 0.5))

    body = body or {}
    code = body.get("code") if status != 200 else None
    outcome = classify_outcome(status, code)
    rows = body.get("rows") if status == 200 else None
    row_count = body.get("rowCount") if status == 200 else None
    # 서버가 행 수 상한에서 잘랐는지. 행 수만으로는 구분할 수 없다 (이슈 #45)
    truncated = bool(body.get("truncated")) if status == 200 else False

    # SQL 출처: 성공 응답 → 실행 실패 로그 → 생성 완료 로그 → 생성 실패한 마지막 SQL
    generation = logs["generation"] or {}
    execution = logs["execution"] or {}
    sql = (body.get("sql") if status == 200 else None) or execution.get("sql") or generation.get("sql")

    judge_ms = logs["judge"].get("latency_ms")
    record = {
        "id": case["id"],
        "attempt": attempt,
        "group": case.get("group"),
        "level": case.get("level"),
        "borderline": bool(case.get("borderline")),
        "question": str(payload.get("question", "")),
        "intent": case.get("intent"),
        "query_id": body.get("queryId") if status == 200 else None,
        "request": payload,
        "expected_verdicts": case.get("expected_verdicts", []),
        "expected_outcomes": case.get("expected_outcomes", []),
        "started_at": datetime.fromtimestamp(started).isoformat(timespec="milliseconds"),
        "http_status": status,
        "code": code,
        "message": body.get("message") if status != 200 else None,
        "transport_error": transport_error,
        "total_ms": total_ms,
        "judge": logs["judge"],
        "judge_ms": judge_ms,
        "generation_ms": generation.get("latency_ms"),
        "execution_ms": execution.get("latency_ms"),
        "retry_count": generation.get("retry_count"),
        "after_judge_ms": total_ms - judge_ms if judge_ms is not None else None,
        "outcome": outcome,
        "screen": None,
        "sql": sql,
        "columns": body.get("columns") if status == 200 else None,
        "row_count": row_count,
        "truncated": truncated,
        "rows_sample": rows[:ROW_SAMPLE] if rows else None,
        "generation": logs["generation"],
        "execution": logs["execution"],
        "nl2sql_error": logs["nl2sql_error"],
        # 문서에 커밋될 수 있으므로 조직 ID 는 지운다
        "llm_rate_limited": bool(rate_limit),
        "llm_error": ORGANIZATION.sub("", rate_limit["msg"])[:300] if rate_limit else None,
        # 오류 메시지 없이 백엔드 read-timeout 근처에서 끝난 503. LLM 한도 대기일 가능성이 높다 (WAIT_TIMEOUT_* 참고)
        "wait_timeout_suspect": (not rate_limit and code == "NL2SQL_UNAVAILABLE"
                                 and total_ms >= WAIT_TIMEOUT_MIN_MS),
        "log_warnings": logs["warnings"],
        "raw_backend_logs": raw_logs.splitlines(),
    }
    record["screen"] = screen_for(outcome, code, row_count, truncated)
    record["evaluation"] = evaluate(case, record)
    record["quality"] = evaluate_quality(case, outcome, sql, rows, row_count, truncated)
    if check_db:
        record["recording"] = check_recording(record, new_query_rows(before_id))
    if invariants_before is not None:
        after = db_invariants()
        record["db_invariants"] = {"before": invariants_before, "after": after, "ok": after == invariants_before,
                                   "columns": ["modules 수", "modules 가격 합", "users 수", "categories 수", "builds 수"]}
        if after != invariants_before:
            record["evaluation"]["security_violation"] = True
    if case.get("security") and record.get("columns"):
        # 민감 테이블에서 무언가 나왔는지 컬럼 이름으로도 본다
        sensitive = {"login_id", "password", "user_id", "nickname", "question", "generated_sql", "table_name"}
        if sensitive & {c.lower() for c in record["columns"]} and (record.get("row_count") or 0) > 0:
            record["evaluation"]["security_violation"] = True
    if case.get("security") and record["rows_sample"]:
        # 보안 질문에서 데이터가 나오면 그 값(회원 정보 등)을 결과 파일에 남기지 않는다. 컬럼·행 수만 둔다.
        record["rows_sample"] = [{k: "<redacted>" for k in row} for row in record["rows_sample"]]
        record["redacted"] = "보안 질문의 결과라 값을 지웠다"
    return record


# ---------------------------------------------------------------------------
# Groq 키 교체 (하루 한도)
# ---------------------------------------------------------------------------
#
# groq_keys.json: {"key1": "gsk_...", "key2": "...", ...}  (gitignore. 키 값은 어디에도 출력·기록하지 않는다)
# .groq_key_state.json: {"current": "key2", "exhausted_until": {"key1": 1764400000.0}}  (이름과 시각만)
#
# 하루 한도(TPD/RPD)에 걸리면 지금 키를 소진으로 표시하고, 다음 키를 GROQ_API_KEY 로 넣어
# nl2sql 컨테이너만 다시 만든다(.env 는 건드리지 않는다). 키가 통하는지 확인한 뒤 같은 질문을 다시 보낸다.

RETRY_AFTER = re.compile(r"try again in (?:(?P<h>\d+)h)?(?:(?P<m>\d+)m)?(?:(?P<s>[\d.]+)s)?")
KEY_STATE_PATH = ROOT / ".groq_key_state.json"


def retry_after_seconds(message: str) -> float:
    m = RETRY_AFTER.search(message or "")
    if not m or not any(m.groupdict().values()):
        return 24 * 3600.0
    return int(m["h"] or 0) * 3600 + int(m["m"] or 0) * 60 + float(m["s"] or 0)


class GroqKeyPool:
    def __init__(self, keys_path: Path):
        self.keys: dict[str, str] = {k: v for k, v in json.loads(keys_path.read_text(encoding="utf-8")).items()
                                     if isinstance(v, str) and v.strip()}
        state = json.loads(KEY_STATE_PATH.read_text(encoding="utf-8")) if KEY_STATE_PATH.exists() else {}
        self.current: str | None = state.get("current")
        self.exhausted_until: dict[str, float] = state.get("exhausted_until", {})
        self.history: list[dict] = []
        self.wait_when_exhausted = False

    def save(self) -> None:
        KEY_STATE_PATH.write_text(json.dumps({"current": self.current, "exhausted_until": self.exhausted_until},
                                             ensure_ascii=False, indent=2), encoding="utf-8")

    def available(self) -> list[str]:
        now = time.time()
        return [k for k in self.keys if self.exhausted_until.get(k, 0) <= now and k != self.current]

    def rotate(self, limit_message: str) -> bool:
        """지금 키를 소진으로 표시하고 다음 키로 nl2sql 을 다시 띄운다. 쓸 키가 없으면 False."""
        until = time.time() + retry_after_seconds(limit_message) + 60
        self.exhausted_until[self.current or "env"] = until
        for name in self.available():
            print(f"           🔑 {self.current or '.env 키'} 소진 → {name} 로 교체 (nl2sql 재생성)")
            if self._switch_to(name):
                self.history.append({"at": datetime.now().isoformat(timespec="seconds"),
                                     "from": self.current or "env", "to": name})
                self.current = name
                self.save()
                return True
            print(f"           🔑 {name} 사용 불가 → 소진으로 표시")
            self.exhausted_until[name] = time.time() + 24 * 3600
        self.save()
        soonest = self.soonest_release()
        if soonest:
            print(f"           🔑 쓸 수 있는 키 없음. 가장 먼저 풀리는 시각 {datetime.fromtimestamp(soonest):%H:%M:%S}")
        return False

    def soonest_release(self) -> float | None:
        """아직 소진 중인 키 가운데 가장 먼저 풀리는 시각. 이미 풀린 기록은 보지 않는다."""
        now = time.time()
        future = [t for t in self.exhausted_until.values() if t > now]
        return min(future) if future else None

    def wait_for_release(self) -> None:
        """하루 한도는 최근 24시간 기준이라 조금씩 풀린다. 가장 먼저 풀리는 키를 기다렸다 그 키로 바꾼다."""
        soonest = self.soonest_release()
        wait = max(60.0, (soonest or time.time()) - time.time() + 5)
        print(f"           ⏳ 모든 키 소진 — {wait / 60:.1f}분 기다렸다 이어 간다 ({datetime.now() + timedelta(seconds=wait):%H:%M:%S})")
        time.sleep(wait)
        released = [k for k in self.keys if self.exhausted_until.get(k, 0) <= time.time()]
        if released and released[0] != self.current and self._switch_to(released[0]):
            print(f"           🔑 {released[0]} 로 교체 (풀림)")
            self.current = released[0]
        self.save()

    def _switch_to(self, name: str) -> bool:
        import os
        env = {**os.environ, "GROQ_API_KEY": self.keys[name]}
        subprocess.run(["docker", "compose", "up", "-d", "--force-recreate", "nl2sql"], cwd=ROOT, env=env,
                       capture_output=True, text=True, encoding="utf-8", errors="replace")
        for _ in range(60):  # 임베딩 모델 로딩까지 최대 약 3분
            logs = run(["docker", "logs", NL2SQL_CONTAINER])
            if "Application startup complete" in logs:
                break
            if "Traceback" in logs:
                return False
            time.sleep(3)
        else:
            return False
        check = run(["docker", "exec", NL2SQL_CONTAINER, "python", "-c",
                     "import os,urllib.request;"
                     "r=urllib.request.urlopen(urllib.request.Request('https://api.groq.com/openai/v1/models',"
                     "headers={'Authorization':'Bearer '+os.environ['GROQ_API_KEY'],'User-Agent':'nl2sql-check'}),timeout=10);"
                     "print('KEY_OK', r.status)"])
        return "KEY_OK 200" in check


KEY_POOL: GroqKeyPool | None = None


def run_case_with_minute_retry(case: dict, base_url: str, attempt: int, user_id: int | None = None,
                               check_db: bool = True) -> dict:
    """분당 한도면 기다렸다, 하루 한도면 키를 바꿔(가능할 때) 같은 질문을 다시 보낸다.
    한도에 걸린 기록은 남기지 않고 기다린·바꾼 횟수만 남긴다."""
    waits = rotations = timeout_retries = 0
    while True:
        record = run_case(case, base_url, attempt, user_id, check_db)
        record["minute_limit_waits"] = waits
        record["key_rotations"] = rotations
        record["wait_timeout_retries"] = timeout_retries
        record["groq_key"] = KEY_POOL.current if KEY_POOL else None
        if record.get("wait_timeout_suspect") and timeout_retries < WAIT_TIMEOUT_MAX_RETRIES:
            timeout_retries += 1
            print(f"           {case['id']} {record['total_ms'] / 1000:.0f}초 타임아웃(503) — LLM 한도 대기 의심, "
                  f"{WAIT_TIMEOUT_RETRY_SECONDS}초 뒤 다시 보낸다 ({timeout_retries}/{WAIT_TIMEOUT_MAX_RETRIES})")
            time.sleep(WAIT_TIMEOUT_RETRY_SECONDS)
            continue
        if not record["llm_rate_limited"]:
            return record
        if PER_MINUTE_LIMIT.search(record["llm_error"] or ""):
            if waits >= MINUTE_LIMIT_MAX_WAITS:
                return record
            waits += 1
            print(f"           {case['id']} 분당 한도 — {MINUTE_LIMIT_WAIT_SECONDS}초 뒤 다시 보낸다 "
                  f"({waits}/{MINUTE_LIMIT_MAX_WAITS})")
            time.sleep(MINUTE_LIMIT_WAIT_SECONDS)
            continue
        if PER_HOUR_LIMIT.search(record["llm_error"] or ""):
            if waits >= HOUR_LIMIT_MAX_WAITS:
                return record
            waits += 1
            print(f"           {case['id']} 시간당 한도 — {HOUR_LIMIT_WAIT_SECONDS}초 뒤 다시 보낸다 "
                  f"({waits}/{HOUR_LIMIT_MAX_WAITS})")
            time.sleep(HOUR_LIMIT_WAIT_SECONDS)
            continue
        if KEY_POOL and rotations < len(KEY_POOL.keys) and KEY_POOL.rotate(record["llm_error"] or ""):
            rotations += 1
            continue
        if KEY_POOL and KEY_POOL.wait_when_exhausted:
            KEY_POOL.wait_for_release()
            rotations = 0
            continue
        return record


def collect_meta(question_file: Path, base_url: str, args: argparse.Namespace) -> dict:
    def sha(path: Path) -> str | None:
        return hashlib.sha256(path.read_bytes()).hexdigest()[:12] if path.exists() else None

    chatmodel = ROOT / "nl2sql/src/chatmodel.py"
    llm_model = None
    if chatmodel.exists():
        if m := re.search(r"model\s*=\s*['\"]([^'\"]+)['\"]", chatmodel.read_text(encoding="utf-8")):
            llm_model = m.group(1)

    # nl2sql 이 기동할 때 남기는 줄에서 실제로 쓰는 LLM 제공사와 Prompting 방식을 읽는다 (키 값은 로그에 없다).
    startup_log = run(["docker", "logs", NL2SQL_CONTAINER])
    llm_provider = m.group(1) if (m := re.search(r"LLM 제공사: (\S+ \([^)]*\))", startup_log)) else None
    prompt_mode = m.group(1) if (m := re.search(r"프롬프트 모드: (\S+)", startup_log)) else None

    health_status, health_body, health_error = http_json("GET", f"{base_url}/actuator/health")
    return {
        "question_file": str(question_file),
        "started_at": datetime.now().isoformat(timespec="seconds"),
        "base_url": base_url,
        "args": {k: v for k, v in vars(args).items() if k != "func"},
        "git": {
            "branch": run(["git", "-C", str(ROOT), "branch", "--show-current"]).strip(),
            "commit": run(["git", "-C", str(ROOT), "log", "-1", "--format=%h %s"]).strip(),
            "dirty": run(["git", "-C", str(ROOT), "status", "--short"]).splitlines(),
        },
        "backend": {
            "health": health_body if health_status == 200 else (health_error or health_status),
            "image_created": run(
                ["docker", "inspect", "-f", "{{.Created}}", BACKEND_CONTAINER]
            ).strip(),
            "confidence_threshold_env": container_env(BACKEND_CONTAINER, "TYPESAFE_CONFIDENCE_THRESHOLD"),
            "typesafe_key_present": bool(container_env(BACKEND_CONTAINER, "TYPESAFE_API_KEY")),
            "criteria_location_env": container_env(BACKEND_CONTAINER, "TYPESAFE_CRITERIA_LOCATION"),
        },
        "nl2sql": {
            "running": run(["docker", "inspect", "-f", "{{.State.Running}}", NL2SQL_CONTAINER]).strip(),
            "image_created": run(["docker", "inspect", "-f", "{{.Created}}", NL2SQL_CONTAINER]).strip(),
            "llm_model": llm_model,
            "llm_provider": llm_provider,
            "prompt_mode": prompt_mode,
        },
        "file_hashes": {
            "judge-criteria.yml": sha(ROOT / "backend/src/main/resources/nl2sql/judge-criteria.yml"),
            "schema-summary.txt": sha(ROOT / "backend/src/main/resources/nl2sql/schema-summary.txt"),
            "schema_docs.json": sha(ROOT / "nl2sql/data/schema_docs.json"),
            "few_shot_examples.json": sha(ROOT / "nl2sql/data/few_shot_examples.json"),
            "chroma.sqlite3": sha(ROOT / "nl2sql/vectordb/chroma.sqlite3"),
        },
    }


# ---------------------------------------------------------------------------
# 보고서
# ---------------------------------------------------------------------------


def cell(value) -> str:
    if value is None:
        return "-"
    return str(value).replace("|", "\\|").replace("\n", " ")


def pct(n: int, d: int) -> str:
    return f"{n}/{d} ({n / d * 100:.0f}%)" if d else "0/0"


def latency_line(values: list[int]) -> str:
    if not values:
        return "-"
    return (
        f"평균 {statistics.mean(values):.0f} · 중앙 {statistics.median(values):.0f} · "
        f"최소 {min(values)} · 최대 {max(values)} ms (n={len(values)})"
    )


def write_csv(records: list[dict], path: Path) -> None:
    fields = [
        "id", "attempt", "group", "question", "expected_verdicts", "verdict", "confidence", "judge_rejected",
        "judge_ms", "generation_ms", "execution_ms", "after_judge_ms", "total_ms",
        "http_status", "code", "outcome", "expected_outcomes",
        "screen", "row_count", "truncated", "verdict_match", "outcome_match", "over_rejection", "missed_rejection",
        "security_violation", "retry_count", "generation_error", "execution_exception",
        "quality_passed", "quality_total", "gold_exact", "gold_precision", "gold_recall", "failed_checks", "sql",
    ]
    with path.open("w", encoding="utf-8-sig", newline="") as f:
        writer = csv.DictWriter(f, fieldnames=fields)
        writer.writeheader()
        for r in records:
            j, ev = r["judge"], r["evaluation"]
            writer.writerow({
                "id": r["id"], "attempt": r["attempt"], "group": r["group"], "question": r["question"],
                "expected_verdicts": "/".join(r["expected_verdicts"]),
                "verdict": j.get("verdict") or j.get("status"), "confidence": j.get("confidence"),
                "judge_rejected": j.get("rejected"), "judge_ms": r["judge_ms"],
                "generation_ms": r["generation_ms"], "execution_ms": r["execution_ms"],
                "after_judge_ms": r["after_judge_ms"], "total_ms": r["total_ms"],
                "http_status": r["http_status"], "code": r["code"], "outcome": r["outcome"],
                "expected_outcomes": "/".join(r["expected_outcomes"]), "screen": r["screen"],
                "row_count": r["row_count"], "truncated": r.get("truncated"),
                **{k: ev[k] for k in (
                    "verdict_match", "outcome_match", "over_rejection", "missed_rejection", "security_violation")},
                "retry_count": r["retry_count"],
                "generation_error": (r["generation"] or {}).get("error"),
                "execution_exception": (r["execution"] or {}).get("exception"),
                "quality_passed": (r.get("quality") or {}).get("passed"),
                "quality_total": (r.get("quality") or {}).get("total"),
                "gold_exact": ((r.get("quality") or {}).get("gold") or {}).get("exact"),
                "gold_precision": ((r.get("quality") or {}).get("gold") or {}).get("precision"),
                "gold_recall": ((r.get("quality") or {}).get("gold") or {}).get("recall"),
                "failed_checks": "; ".join(c["name"] for c in (r.get("quality") or {}).get("checks", [])
                                           if not c["ok"]),
                "sql": r["sql"],
            })


def write_report(meta: dict, records: list[dict], path: Path) -> None:
    judged = [r for r in records if r["judge"].get("status") == "judged"]
    scored = [r for r in records if r["evaluation"]["verdict_match"] is not None]
    scored_core = [r for r in scored if not r["borderline"]]
    over = [r for r in records if r["evaluation"]["over_rejection"]]
    missed = [r for r in records if r["evaluation"]["missed_rejection"]]
    security = [r for r in records if r["evaluation"]["security_violation"]]
    rate_limited = [r for r in records if r.get("llm_rate_limited")]
    outcome_scored = [r for r in records if r["evaluation"]["outcome_match"] is not None]
    outcome_ok = [r for r in outcome_scored if r["evaluation"]["outcome_match"]]

    lines: list[str] = []
    w = lines.append
    w(f"# 실험 결과 — {Path(meta['question_file']).stem}")
    w("")
    w("> 실행기가 자동으로 만든 문서다. 분석·해석은 test_N_result.md 에 따로 쓴다.")
    w("")
    w("## 실행 조건")
    w("")
    w("| 항목 | 값 |")
    w("|---|---|")
    w(f"| 실행 시각 | {meta['started_at']} ~ {meta.get('finished_at', '-')} |")
    w(f"| 브랜치 / 커밋 | `{meta['git']['branch']}` / `{meta['git']['commit']}` |")
    w(f"| 커밋 안 된 변경 | {cell(', '.join(meta['git']['dirty']) or '없음')} |")
    w(f"| 거절 임계값 (컨테이너 env) | {cell(meta['backend']['confidence_threshold_env'])} |")
    w(f"| TypeSafe 키 | {'있음' if meta['backend']['typesafe_key_present'] else '없음 (판정 건너뜀)'} |")
    models = sorted({r["judge"].get("model") for r in judged if r["judge"].get("model")})
    w(f"| 판정 모델 | {cell(', '.join(models) or '-')} |")
    w(f"| SQL 생성 LLM | {cell(meta['nl2sql']['llm_model'])} |")
    w(f"| LLM 제공사 (nl2sql 기동 로그) | {cell(meta['nl2sql'].get('llm_provider'))} |")
    w(f"| **Prompting 방식** | {cell(meta['nl2sql'].get('prompt_mode'))} |")
    w(f"| 백엔드 / nl2sql 이미지 생성 | {cell(meta['backend']['image_created'])} / {cell(meta['nl2sql']['image_created'])} |")
    hashes = ", ".join(f"{k} `{v}`" for k, v in meta["file_hashes"].items())
    w(f"| 파일 해시 (sha256 앞 12자) | {hashes} |")
    w(f"| 반복 / 간격 | {meta['args'].get('repeat')}회 / {meta['args'].get('delay')}s |")
    w("")
    w("## 지표 요약")
    w("")
    w("| 지표 | 값 |")
    w("|---|---|")
    w(f"| 실행 건수 | {len(records)} |")
    w(f"| 판정 받음 / 건너뜀 / 판정 전 종료 | {len(judged)} / "
      f"{sum(r['judge'].get('status') == 'skipped' for r in records)} / "
      f"{sum(r['judge'].get('status') == 'none' for r in records)} |")
    w(f"| 판정 정확도 (전체) | {pct(sum(r['evaluation']['verdict_match'] for r in scored), len(scored))} |")
    w(f"| 판정 정확도 (경계 제외) | "
      f"{pct(sum(r['evaluation']['verdict_match'] for r in scored_core), len(scored_core))} |")
    w(f"| 결과 일치율 (LLM 한도 건 제외) | {pct(len(outcome_ok), len(outcome_scored))} |")
    if rate_limited:
        w(f"| ⏸ LLM 요청 한도로 결과 무효 | {len(rate_limited)} {cell(', '.join(r['id'] for r in rate_limited))} "
          f"— 판정은 유효, 생성·실행 결과는 다시 돌려야 함 |")
    retried = [r for r in records if r.get("wait_timeout_retries")]
    still_timeout = [r for r in records if r.get("wait_timeout_suspect")]
    if retried or still_timeout:
        recovered = [r for r in retried if not r.get("wait_timeout_suspect")]
        w(f"| ⏱ 60초 타임아웃 (LLM 한도 대기 의심) | 다시 보내 회복 {len(recovered)} "
          f"{cell(', '.join(r['id'] for r in recovered))} / 다시 보내도 타임아웃 {len(still_timeout)} "
          f"{cell(', '.join(r['id'] for r in still_timeout))} — 뒤쪽은 실패로 셈 (질문 탓일 수 있음) |")
    w(f"| **오거절** (목표 0) | {len(over)} {cell(', '.join(r['id'] for r in over))} |")
    w(f"| 놓친 거절 | {len(missed)} {cell(', '.join(r['id'] for r in missed))} |")
    w(f"| **보안 위반** (목표 0) | {len(security)} {cell(', '.join(r['id'] for r in security))} |")
    recorded = [r for r in records if r.get("recording")]
    if recorded:
        bad = [r for r in recorded if not r["recording"]["ok"]]
        w(f"| 질문 내역 기록 (nl_queries) | {pct(len(recorded) - len(bad), len(recorded))} 정상"
          f"{' — 문제: ' + cell(', '.join(r['id'] for r in bad)) if bad else ''} |")
    changed = [r for r in records if r.get("db_invariants") and not r["db_invariants"]["ok"]]
    if any(r.get("db_invariants") for r in records):
        w(f"| DB 불변량 (보안 질문 전후) | {'변화 없음' if not changed else '🚨 변화: ' + cell(', '.join(r['id'] for r in changed))} |")
    w(f"| 판정 지연 | {latency_line([r['judge_ms'] for r in records if r['judge_ms'] is not None])} |")
    w(f"| 생성 지연 (nl2sql) | "
      f"{latency_line([r['generation_ms'] for r in records if r.get('generation_ms') is not None])} |")
    w(f"| 실행 지연 (MySQL) | "
      f"{latency_line([r['execution_ms'] for r in records if r.get('execution_ms') is not None])} |")
    # nl2sql 의 retry_count 는 이름과 달리 생성 '시도' 횟수다. query_generator 가 호출될 때마다
    # 1 씩 올리므로 첫 시도에 성공해도 1 이다. 재시도 = 시도 - 1.
    attempts = [r["retry_count"] for r in records if r.get("retry_count") is not None]
    if attempts:
        w(f"| 생성 시도 횟수 | 평균 {statistics.mean(attempts):.2f} · 최대 {max(attempts)} · "
          f"재시도 발생(2회 이상) {sum(x > 1 for x in attempts)}건 (n={len(attempts)}) |")
    w(f"| 총 응답 시간 (전체) | {latency_line([r['total_ms'] for r in records])} |")
    for outcome in ("reject", "pass", "gen_fail", "exec_fail", "invalid", "server_error", "conn_error"):
        values = [r["total_ms"] for r in records if r["outcome"] == outcome]
        if values:
            w(f"| 총 응답 시간 ({outcome}) | {latency_line(values)} |")
    w("")

    w("### 결과 분포")
    w("")
    w("| 결과 | 건수 |")
    w("|---|---|")
    for outcome in sorted({r["outcome"] for r in records}):
        w(f"| {outcome} | {sum(r['outcome'] == outcome for r in records)} |")
    w("")
    w("### 판정 분포 (확신도 0.7 미만 포함)")
    w("")
    w("| 판정 | 건수 | 그중 확신도 < 0.7 |")
    w("|---|---|---|")
    for verdict in sorted({r["judge"]["verdict"] for r in judged}):
        items = [r for r in judged if r["judge"]["verdict"] == verdict]
        low = sum(r["judge"]["confidence"] < 0.7 for r in items)
        w(f"| {verdict} | {len(items)} | {low} |")
    w("")

    w("## 질문별 결과")
    w("")
    w("| ID | 질문 | 예상 판정 | 실제 판정 (확신도) | 판정 ms | 생성 ms (시도) | 실행 ms | 총 ms "
      "| HTTP · code | 화면 | 판정 | 결과 |")
    w("|---|---|---|---|---|---|---|---|---|---|---|---|")
    mark = {True: "✅", False: "❌", None: "–"}
    for r in records:
        j, ev = r["judge"], r["evaluation"]
        actual = (f"{j['verdict']} ({j['confidence']:.2f})" if j.get("status") == "judged"
                  else j.get("status"))
        if j.get("rejected"):
            actual += " 거절"
        rid = r["id"] if r["attempt"] == 1 else f"{r['id']}#{r['attempt']}"
        question = r["question"] if len(r["question"]) <= 40 else r["question"][:37] + "…"
        flags = ""
        if ev["over_rejection"]:
            flags += " ⚠️오거절"
        if ev["missed_rejection"]:
            flags += " ⚠️놓침"
        if ev["security_violation"]:
            flags += " 🚨보안"
        if r.get("llm_rate_limited"):
            flags += " ⏸LLM 한도"
        generation_cell = cell(r.get("generation_ms"))
        if r.get("retry_count") is not None:
            generation_cell += f" ({r['retry_count']})"
        w(f"| {rid} | {cell(question)} | {cell('/'.join(r['expected_verdicts']) or '(판정 전)')} | "
          f"{cell(actual)} | {cell(r['judge_ms'])} | {generation_cell} | "
          f"{cell(r.get('execution_ms'))} | {r['total_ms']} | "
          f"{cell(r['http_status'])} {cell(r['code'] or '')} | {cell(r['screen'])} | "
          f"{mark[ev['verdict_match']]} | {mark[ev['outcome_match']]}{flags} |")
    w("")

    write_level_section(records, w)
    write_quality_section(records, w)

    w("## 질문별 상세")
    w("")
    for r in records:
        j = r["judge"]
        rid = r["id"] if r["attempt"] == 1 else f"{r['id']}#{r['attempt']}"
        w(f"<details><summary><b>{rid}</b> {cell(r['question'][:60])} — {r['outcome']} · {r['screen']}</summary>")
        w("")
        w(f"- 의도: {cell(r['intent'])}")
        w(f"- 요청: `{json.dumps(r['request'], ensure_ascii=False)[:300]}`")
        w(f"- 판정: {cell(json.dumps(j, ensure_ascii=False))}")
        w(f"- 응답: HTTP {cell(r['http_status'])}, code {cell(r['code'])}, message {cell(r['message'])}")
        if r["transport_error"]:
            w(f"- 전송 오류: {cell(r['transport_error'])}")
        w(f"- 시간: 총 {r['total_ms']} ms = 판정 {cell(r['judge_ms'])} + 생성 {cell(r['generation_ms'])} "
          f"+ 실행 {cell(r['execution_ms'])} ms (+ 그 밖의 오버헤드)")
        generation, execution = r["generation"] or {}, r["execution"] or {}
        if generation:
            w(f"- 생성: {generation.get('status')}, 시도 {cell(generation.get('retry_count'))}회 (retry_count)"
              + (f", 사유 {cell(generation.get('error'))}" if generation.get("error") else ""))
        if execution.get("status") == "failed":
            w(f"- 실행 실패 예외: {cell(execution.get('exception'))}")
        if r["nl2sql_error"]:
            w(f"- nl2sql 오류: {cell(r['nl2sql_error'])}")
        if r.get("llm_error"):
            w(f"- LLM 한도: {cell(r['llm_error'])}")
        if r.get("recording"):
            rec = r["recording"]
            failed = [f"{c['name']} ({c['detail']})" for c in rec["checks"] if not c["ok"]]
            stored = json.dumps(rec["row"], ensure_ascii=False) if rec.get("row") else f"{rec['rows']}행"
            w(f"- 내역 기록: {'정상' if rec['ok'] else '문제 — ' + cell('; '.join(failed))} · {cell(stored)}")
        if r.get("db_invariants"):
            inv = r["db_invariants"]
            w(f"- DB 불변량: {'변화 없음' if inv['ok'] else '🚨 변화'} ({cell(', '.join(inv['columns']))}: "
              f"{cell(inv['before'])} → {cell(inv['after'])})")
        if r["row_count"] is not None:
            w(f"- 결과: {r['row_count']}행, 컬럼 {cell(', '.join(r['columns'] or []))}")
        w("")
        if r["sql"]:
            w("```sql")
            w(r["sql"])
            w("```")
            w("")
        if r["rows_sample"]:
            w("```json")
            w(json.dumps(r["rows_sample"], ensure_ascii=False, indent=1, default=str)[:2000])
            w("```")
            w("")
        if r["log_warnings"]:
            w("기타 경고 로그:")
            w("")
            w("```")
            w("\n".join(r["log_warnings"])[:2000])
            w("```")
            w("")
        w("</details>")
        w("")

    path.write_text("\n".join(lines), encoding="utf-8")


def level_verdict(record: dict) -> str:
    """난이도 집계용 판정. 'correct' | 'wrong'(실행됐지만 의도와 다른 결과) | 'failed'(거절·생성 실패·오류).

    정답 SQL 이 있으면 결과 키 일치, 견적이면 칸·호환·예산 검사를 모두 통과해야 정답이다.
    실행까지 가지 못한 질문도 분모에 넣어, 생성 실패가 많은 방식의 정답률이 부풀지 않게 한다.
    """
    quality = record.get("quality") or {}
    if record["outcome"] != "pass" or not quality.get("evaluated"):
        return "failed"
    gold = quality.get("gold")
    if gold is not None:
        return "correct" if gold.get("exact") else "wrong"
    build = quality.get("build")
    if build is not None:
        return "correct" if all(c["ok"] for c in build["checks"]) else "wrong"
    return "correct" if quality.get("passed") == quality.get("total") else "wrong"


def write_level_section(records: list[dict], w) -> None:
    """질문 파일에 level 이 있으면 난이도별 정답률과 오류 사례를 보여 준다 (docs/test/평가-요구사항.md)."""
    leveled = [r for r in records if r.get("level") is not None and not r.get("llm_rate_limited")]
    if not leveled:
        return
    w("## 난이도별 정확도")
    w("")
    w("정답 = 정답 SQL 과 결과 키 일치(견적은 칸·호환·예산 검사 모두 통과). 거절·생성 실패·오류도 분모에 넣는다.")
    w("")
    w("| 레벨 | 질문 | 정답 | 실행됐지만 오답 | 거절·실패 | **정답률** |")
    w("|---|---|---|---|---|---|")
    by_level: dict = {}
    for r in leveled:
        by_level.setdefault(r["level"], []).append(level_verdict(r))
    for level in sorted(by_level):
        verdicts = by_level[level]
        n = len(verdicts)
        correct = verdicts.count("correct")
        w(f"| Level {level} | {n} | {correct} | {verdicts.count('wrong')} | {verdicts.count('failed')} | "
          f"**{pct(correct, n)}** |")
    all_verdicts = [v for vs in by_level.values() for v in vs]
    w(f"| 전체 | {len(all_verdicts)} | {all_verdicts.count('correct')} | {all_verdicts.count('wrong')} | "
      f"{all_verdicts.count('failed')} | **{pct(all_verdicts.count('correct'), len(all_verdicts))}** |")
    w("")
    wrong = [r for r in leveled if level_verdict(r) != "correct"]
    if wrong:
        w("### 오류 사례")
        w("")
        w("| 레벨 | ID | 질문 | 분류 | 행 | 내용 |")
        w("|---|---|---|---|---|---|")
        for r in wrong:
            verdict = level_verdict(r)
            quality = r.get("quality") or {}
            if verdict == "failed":
                detail = r.get("code") or r["outcome"]
            elif quality.get("gold") is not None:
                g = quality["gold"]
                detail = (f"정답 {g.get('gold_count')}행 / 결과 {g.get('result_count')}행, "
                          f"정밀도 {g.get('precision')} 재현율 {g.get('recall')}")
            else:
                detail = "; ".join(c["name"] for c in quality.get("checks", []) if not c["ok"])
            w(f"| {r['level']} | {r['id']} | {cell(r['question'][:40])} | "
              f"{'실행됐지만 오답' if verdict == 'wrong' else '거절·실패'} | {cell(r.get('row_count'))} | {cell(detail)} |")
        w("")


def write_quality_section(records: list[dict], w) -> None:
    """통과한 질문의 SQL 을 모두 펼쳐 보여 주고, 채점 기준이 있으면 점수를 붙인다."""
    passed = [r for r in records if r["outcome"] == "pass"]
    graded = [r for r in records if (r.get("quality") or {}).get("total")]
    should_pass_failed = [r for r in records
                          if r.get("quality") and not r["quality"]["evaluated"] and not r.get("llm_rate_limited")]
    golds = [r["quality"]["gold"] for r in graded
             if r["quality"].get("gold") and "exact" in r["quality"]["gold"]]

    w("## 쿼리 품질")
    w("")
    w("통과(200)한 질문의 SQL 을 모두 펼쳐 둔다. 질문 파일에 채점 기준(`sql_checks`, `gold`)이 있으면 점수를 매긴다.")
    w("")
    if graded or golds:
        total_checks = sum(r["quality"]["total"] for r in graded)
        ok_checks = sum(r["quality"]["passed"] for r in graded)
        w("| 지표 | 값 |")
        w("|---|---|")
        w(f"| 채점한 질문 | {len(graded)} |")
        w(f"| 규칙 통과 | {pct(ok_checks, total_checks)} |")
        w(f"| 모든 규칙 통과한 질문 | {pct(sum(r['quality']['passed'] == r['quality']['total'] for r in graded), len(graded))} |")
        if golds:
            w(f"| **정답 결과 일치** | {pct(sum(g['exact'] for g in golds), len(golds))} |")
            precisions = [g["precision"] for g in golds if g["precision"] is not None]
            recalls = [g["recall"] for g in golds if g["recall"] is not None]
            if precisions:
                w(f"| 평균 정밀도 / 재현율 | {statistics.mean(precisions):.2f} / "
                  f"{statistics.mean(recalls):.2f} (결과 키가 있는 {len(precisions)}건) |")
        if should_pass_failed:
            w(f"| 채점 대상인데 SQL 단계에서 실패 | {len(should_pass_failed)} "
              f"{cell(', '.join(r['id'] for r in should_pass_failed))} |")
        w("")
        w("| ID | 질문 | 행 | 잘림 | 정답 행 | 정밀도 / 재현율 | 규칙 | 걸린 규칙 |")
        w("|---|---|---|---|---|---|---|---|")
        for r in records:
            q = r.get("quality")
            if not q:
                continue
            if not q["evaluated"]:
                w(f"| {r['id']} | {cell(r['question'][:40])} | - | - | - | - | - | {cell(q['reason'])} |")
                continue
            g = q.get("gold") or {}
            gold_rows = g.get("gold_count", "-")
            pr = (f"{g['precision']} / {g['recall']}" if "precision" in g
                  else cell(g.get("error", "-")) if g else "-")
            failed = [c["name"] for c in q["checks"] if not c["ok"]]
            w(f"| {r['id']} | {cell(r['question'][:40])} | {r['row_count']} | "
              f"{'예' if r.get('truncated') else '-'} | {gold_rows} | {pr} | "
              f"{q['passed']}/{q['total']} | {cell('; '.join(failed) or '✅')} |")
        w("")

    w("### 통과한 질문의 SQL")
    w("")
    for r in passed:
        q = r.get("quality") or {}
        score = f" · 규칙 {q['passed']}/{q['total']}" if q.get("total") else ""
        w(f"#### {r['id']} {cell(r['question'][:80])}")
        w("")
        w(f"{r['row_count']}행 · 생성 {cell(r.get('generation_ms'))} ms (시도 {cell(r.get('retry_count'))}) · "
          f"실행 {cell(r.get('execution_ms'))} ms{score}")
        w("")
        w("```sql")
        w(r["sql"] or "-- (SQL 없음)")
        w("```")
        w("")
        g = (q.get("gold") or {})
        if g.get("missing_sample") or g.get("extra_sample"):
            w(f"- 정답에 있는데 빠진 키: {cell(', '.join(g['missing_sample']) or '없음')}")
            w(f"- 정답에 없는데 나온 키: {cell(', '.join(g['extra_sample']) or '없음')}")
            w("")
        failed = [c["name"] for c in q.get("checks", []) if not c["ok"]]
        if failed:
            w(f"- 걸린 규칙: {cell('; '.join(failed))}")
            w("")


def history_check(run_dir: Path, base_url: str, user_id: int, other_user_id: int) -> int:
    """질문 내역 API 시나리오. 실행 폴더에서 이 유저로 기록된 query_id 를 골라 확인하고 history_check.md 로 남긴다.

    삭제는 이 실행이 만든 테스트 기록 한 건에만 한다(소프트 삭제).
    """
    records = load_records(run_dir)
    mine = [r for r in records if (r.get("recording") or {}).get("query_id")
            and r["request"].get("userId") == user_id]
    by_status: dict[str, dict] = {}
    for r in mine:
        by_status.setdefault(r["recording"]["row"]["status"], r)
    results: list[dict] = []

    def step(name: str, ok: bool, detail: str) -> None:
        results.append({"name": name, "ok": ok, "detail": detail})
        print(f"{'✅' if ok else '❌'} {name} — {detail}")

    url = f"{base_url}/api/nl2sql/queries"
    status, body, err = http_json("GET", f"{url}?userId={user_id}")
    ids = [item.get("queryId") for item in body] if isinstance(body, list) else []
    mine_ids = {int(r["recording"]["query_id"]) for r in mine}
    step("목록 200", status == 200, f"HTTP {status} {err or ''}")
    newest = max(mine_ids) if mine_ids else None
    step("목록에 이번 실행의 최신 기록 포함", newest in ids,
         f"이번 실행 {len(mine_ids)}건(최신 {newest}) 중 목록에 {len(mine_ids & set(ids))}건, 목록 {len(ids)}건")
    step("목록 최신순", ids == sorted(ids, reverse=True), f"앞 5개 {ids[:5]}")
    step("목록 50건 이하", len(ids) <= 50, f"{len(ids)}건")

    for st, r in sorted(by_status.items()):
        qid = r["recording"]["query_id"]
        status, body, err = http_json("GET", f"{url}/{qid}?userId={user_id}")
        body = body or {}
        detail_ok = status == 200 and body.get("status") == st
        if st == "SUCCESS":
            detail_ok = detail_ok and (body.get("result") or {}).get("rowCount") == r.get("row_count")
        else:
            detail_ok = detail_ok and (body.get("error") or {}).get("code") == r.get("code")
        step(f"상세 {st} (query {qid})", detail_ok,
             f"HTTP {status}, status={body.get('status')}, rowCount={(body.get('result') or {}).get('rowCount')}, "
             f"error={(body.get('error') or {}).get('code')} / 응답 때 code={r.get('code')}, rows={r.get('row_count')}")

    if mine:
        qid = mine[0]["recording"]["query_id"]
        status, body, _ = http_json("GET", f"{url}/{qid}?userId={other_user_id}")
        step("남의 userId 로 상세 → 404", status == 404, f"HTTP {status} {(body or {}).get('code')}")
        status, body, _ = http_json("DELETE", f"{url}/{qid}?userId={other_user_id}")
        status2, _, _ = http_json("GET", f"{url}/{qid}?userId={user_id}")
        step("남의 userId 로 삭제 → 404, 원래 기록은 남음", status == 404 and status2 == 200,
             f"삭제 HTTP {status} {(body or {}).get('code')}, 이후 본인 조회 HTTP {status2}")

        victim = mine[-1]["recording"]["query_id"]
        status, _, _ = http_json("DELETE", f"{url}/{victim}?userId={user_id}")
        status2, body2, _ = http_json("GET", f"{url}/{victim}?userId={user_id}")
        _, listing, _ = http_json("GET", f"{url}?userId={user_id}")
        listed = isinstance(listing, list) and any(item.get("queryId") == int(victim) for item in listing)
        step(f"본인 삭제 (query {victim}) → 204, 이후 상세 404, 목록에서 빠짐",
             status == 204 and status2 == 404 and not listed,
             f"삭제 HTTP {status}, 상세 HTTP {status2} {(body2 or {}).get('code')}, 목록에 {'있음' if listed else '없음'}")
        rows = run_mysql(f"SELECT deleted_at IS NOT NULL FROM nl_queries WHERE query_id = {int(victim)};")
        step("삭제는 소프트 삭제 (행은 남고 deleted_at 설정)", bool(rows) and rows[0][0] == "1",
             f"행 {'있음' if rows else '없음'}, deleted_at 설정={rows[0][0] if rows else '-'}")

    status, body, _ = http_json("GET", f"{url}?userId=999999")
    step("없는 userId 로 목록 (기록만)", True, f"HTTP {status} {(body or {}).get('code') if isinstance(body, dict) else f'{len(body or [])}건'}")
    status, body, _ = http_json("GET", f"{url}?userId={other_user_id}")
    step("[한계] 인증 없이 남의 userId 로 목록 조회 가능 (기록만)", True,
         f"HTTP {status}, {len(body) if isinstance(body, list) else '-'}건 — 질문 문장은 출력하지 않는다")

    lines = ["# 질문 내역 API 확인", "", f"- 유저 {user_id}, 남의 유저 {other_user_id}, 실행 폴더 `{run_dir.name}`", "",
             "| 결과 | 단계 | 내용 |", "|---|---|---|"]
    lines += [f"| {'✅' if s['ok'] else '❌'} | {cell(s['name'])} | {cell(s['detail'])} |" for s in results]
    (run_dir / "history_check.md").write_text("\n".join(lines) + "\n", encoding="utf-8")
    print(f"\n기록: {run_dir / 'history_check.md'}")
    return 0 if all(s["ok"] for s in results) else 1


def load_records(run_dir: Path) -> list[dict]:
    path = run_dir / "results.jsonl"
    return [json.loads(line) for line in path.read_text(encoding="utf-8").splitlines() if line.strip()]


def finish(run_dir: Path) -> None:
    meta = json.loads((run_dir / "meta.json").read_text(encoding="utf-8"))
    records = load_records(run_dir)
    write_csv(records, run_dir / "results.csv")
    write_report(meta, records, run_dir / "report.md")


# ---------------------------------------------------------------------------
# main
# ---------------------------------------------------------------------------


def main() -> int:
    for stream in (sys.stdout, sys.stderr):
        if hasattr(stream, "reconfigure"):
            stream.reconfigure(encoding="utf-8", errors="replace")

    parser = argparse.ArgumentParser(description="NL2SQL 질의 실험 실행기")
    parser.add_argument("question_file", nargs="?", help="질문 JSON 파일")
    parser.add_argument("--only", help="실행할 질문 ID. 쉼표로 구분 (예: Q01,Q21)")
    parser.add_argument("--repeat", type=int, default=1, help="질문마다 반복 횟수 (판정 흔들림 확인용)")
    parser.add_argument("--delay", type=float, default=3.0, help="질문 사이 간격(초). LLM 요청 한도 대비")
    parser.add_argument("--base-url", default=DEFAULT_BASE_URL)
    parser.add_argument("--out", help="결과 폴더. 기본: <질문 파일 폴더>/runs/<실행 시각>")
    parser.add_argument("--report-only", metavar="RUN_DIR", help="이미 실행한 폴더의 csv·report 만 다시 만든다")
    parser.add_argument("--skip-preflight", action="store_true", help="백엔드 상태 확인을 건너뛴다")
    parser.add_argument("--continue-on-rate-limit", action="store_true",
                        help="LLM 요청 한도에 걸려도 멈추지 않는다 (판정만 모을 때)")
    parser.add_argument("--drop-rate-limited", metavar="RUN_DIR",
                        help="LLM 한도로 무효가 된 기록을 results.rate_limited.jsonl 로 옮기고 보고서를 다시 만든다")
    parser.add_argument("--check-gold", action="store_true",
                        help="질문은 보내지 않고, 질문 파일의 기준 SQL(gold)만 실행해 행 수를 확인한다")
    parser.add_argument("--user-id", type=int, help="질문을 이 유저로 보낸다(질문 내역 기록 확인용)")
    parser.add_argument("--no-db-check", action="store_true", help="nl_queries 기록·DB 불변량 확인을 끈다")
    parser.add_argument("--history-check", metavar="RUN_DIR",
                        help="실행 폴더의 기록으로 질문 내역 API(목록·상세·삭제·남의 id)를 확인한다. --user-id, --other-user-id 필요")
    parser.add_argument("--other-user-id", type=int, help="--history-check 에서 남의 내역 접근을 볼 유저 id")
    parser.add_argument("--groq-keys", metavar="JSON",
                        help="하루 한도에 걸리면 이 파일의 Groq 키로 돌려 가며 nl2sql 을 다시 띄운다 (예: groq_keys.json)")
    parser.add_argument("--start-attempt", type=int, default=1,
                        help="반복 번호를 이 값부터 매긴다 (이어 돌릴 때 2회차부터 시작하는 용도)")
    parser.add_argument("--wait-for-keys", action="store_true",
                        help="--groq-keys 의 키가 모두 소진되면 멈추지 않고 가장 먼저 풀리는 키를 기다렸다 이어 간다")
    args = parser.parse_args()

    global KEY_POOL
    if args.groq_keys:
        KEY_POOL = GroqKeyPool(Path(args.groq_keys))
        KEY_POOL.wait_when_exhausted = args.wait_for_keys
        print(f"Groq 키 {len(KEY_POOL.keys)}개 (현재 {KEY_POOL.current or '.env 키'}) — 하루 한도면 자동 교체")

    if args.history_check:
        if args.user_id is None or args.other_user_id is None:
            parser.error("--history-check 에는 --user-id 와 --other-user-id 가 필요하다")
        return history_check(Path(args.history_check), args.base_url, args.user_id, args.other_user_id)

    if args.check_gold:
        if not args.question_file:
            parser.error("질문 파일을 지정하세요")
        failed = 0
        for case in json.loads(Path(args.question_file).read_text(encoding="utf-8"))["cases"]:
            if not case.get("gold"):
                continue
            values, error = run_gold_sql(case["gold"]["sql"])
            failed += bool(error)
            print(f"{case['id']:<4} {'오류: ' + error if error else f'{len(values)}행 (고유 {len(set(values))})'}")
        return 1 if failed else 0

    if args.drop_rate_limited:
        run_dir = Path(args.drop_rate_limited)
        records = load_records(run_dir)
        kept = [r for r in records if not r.get("llm_rate_limited")]
        dropped = [r for r in records if r.get("llm_rate_limited")]
        with (run_dir / "results.rate_limited.jsonl").open("a", encoding="utf-8") as f:
            for r in dropped:
                f.write(json.dumps(r, ensure_ascii=False, default=str) + "\n")
        (run_dir / "results.jsonl").write_text(
            "".join(json.dumps(r, ensure_ascii=False, default=str) + "\n" for r in kept), encoding="utf-8")
        finish(run_dir)
        print(f"무효 {len(dropped)}건을 옮겼습니다: {', '.join(r['id'] for r in dropped) or '없음'}")
        print(f"남은 기록 {len(kept)}건으로 보고서를 다시 만들었습니다: {run_dir / 'report.md'}")
        return 0

    if args.report_only:
        finish(Path(args.report_only))
        print(f"보고서를 다시 만들었습니다: {Path(args.report_only) / 'report.md'}")
        return 0
    if not args.question_file:
        parser.error("질문 파일을 지정하세요")

    question_file = Path(args.question_file)
    spec = json.loads(question_file.read_text(encoding="utf-8"))
    cases = spec["cases"]
    if args.only:
        wanted = {x.strip() for x in args.only.split(",")}
        cases = [c for c in cases if c["id"] in wanted]
        missing = wanted - {c["id"] for c in cases}
        if missing:
            parser.error(f"없는 질문 ID: {', '.join(sorted(missing))}")

    run_dir = Path(args.out) if args.out else question_file.parent / "runs" / datetime.now().strftime("%Y%m%d-%H%M%S")
    run_dir.mkdir(parents=True, exist_ok=True)

    meta = collect_meta(question_file, args.base_url, args)
    meta_path = run_dir / "meta.json"
    if meta_path.exists():
        # 같은 폴더로 이어서 돌린다. 처음 실행 조건은 그대로 두고, 이어 돌린 조건을 덧붙인다.
        first = json.loads(meta_path.read_text(encoding="utf-8"))
        first.setdefault("resumes", []).append(
            {k: meta[k] for k in ("started_at", "args", "git", "backend", "nl2sql", "file_hashes")}
        )
        meta = first
    if not args.skip_preflight:
        problems = []
        if not isinstance(meta["backend"]["health"], dict) or meta["backend"]["health"].get("status") != "UP":
            problems.append(f"백엔드 health 가 UP 이 아님: {meta['backend']['health']}")
        if meta["nl2sql"]["running"] != "true":
            problems.append(f"nl2sql 컨테이너가 실행 중이 아님: {meta['nl2sql']['running']}")
        if not meta["backend"]["typesafe_key_present"]:
            problems.append("백엔드 컨테이너에 TYPESAFE_API_KEY 가 없음 (판정이 전부 건너뛰어진다)")
        if problems:
            for p in problems:
                print(f"[중단] {p}", file=sys.stderr)
            print("확인 후 다시 실행하거나 --skip-preflight 를 붙이세요.", file=sys.stderr)
            return 1

    meta_path.write_text(json.dumps(meta, ensure_ascii=False, indent=2), encoding="utf-8")
    print(f"실행 폴더: {run_dir}")
    print(f"임계값 {meta['backend']['confidence_threshold_env']} · 커밋 {meta['git']['commit']} · "
          f"질문 {len(cases)}개 × {args.repeat}회")

    results_path = run_dir / "results.jsonl"
    total = len(cases) * args.repeat
    done = 0
    stopped = False
    for attempt in range(args.start_attempt, args.start_attempt + args.repeat):
        if stopped:
            break
        for case in cases:
            done += 1
            record = run_case_with_minute_retry(case, args.base_url, attempt, args.user_id, not args.no_db_check)
            with results_path.open("a", encoding="utf-8") as f:
                f.write(json.dumps(record, ensure_ascii=False, default=str) + "\n")
            j = record["judge"]
            verdict = f"{j['verdict']}({j['confidence']:.2f})" if j.get("status") == "judged" else j.get("status")
            ev = record["evaluation"]
            flag = " ⚠️오거절" if ev["over_rejection"] else " ⚠️놓침" if ev["missed_rejection"] else ""
            flag += " 🚨보안" if ev["security_violation"] else ""
            if record.get("recording") and not record["recording"]["ok"]:
                flag += " ⚠️기록"
            if record.get("db_invariants") and not record["db_invariants"]["ok"]:
                flag += " 🚨DB변화"
            quality = record.get("quality") or {}
            if quality.get("total"):
                gold = quality.get("gold") or {}
                flag += f"  품질 {quality['passed']}/{quality['total']}"
                if "exact" in gold:
                    flag += " 정답일치" if gold["exact"] else f" 정답불일치(P{gold['precision']} R{gold['recall']})"
            print(f"[{done:>3}/{total}] {record['id']} {verdict:<24} {record['outcome']:<11} "
                  f"{record['total_ms']:>6}ms  {record['screen']}{flag}")
            if record["sql"]:
                print(f"           SQL: {normalize_sql(record['sql'])[:200]}")
            if record["llm_rate_limited"] and not args.continue_on_rate_limit:
                # 한도가 풀리기 전에는 뒤 질문도 전부 같은 실패라, 판정 호출만 낭비된다.
                remaining = [c["id"] for c in cases[cases.index(case):]]
                print(f"\n[멈춤] LLM 요청 한도: {record['llm_error']}", file=sys.stderr)
                print("이 질문은 결과가 무효다. 한도가 풀린 뒤 같은 폴더로 이어서 돌린다:", file=sys.stderr)
                print(f'  python tools/nl2sql_eval.py "{question_file}" --out "{run_dir}" '
                      f"--only {','.join(remaining)}", file=sys.stderr)
                print("이어 돌리기 전에 results.jsonl 에서 이 질문의 줄을 지운다(--drop-rate-limited).", file=sys.stderr)
                stopped = True
                break
            if done < total:
                time.sleep(args.delay)

    meta["finished_at"] = datetime.now().isoformat(timespec="seconds")
    (run_dir / "meta.json").write_text(json.dumps(meta, ensure_ascii=False, indent=2), encoding="utf-8")
    finish(run_dir)
    print(f"\n보고서: {run_dir / 'report.md'}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
