"""
부품 더미 데이터 확장 생성기 — `backend/src/main/resources/db/seed/dummy_modules_extra.sql` 을 만든다.

기존 시드(dummy_modules.sql, 카테고리별 150개)를 읽어, 카테고리마다 225개씩 판매 변형 상품을 더한다.
두 파일을 차례로 넣으면 카테고리별 375개, 총 3,000개가 된다.

변형 상품은 실제 쇼핑몰 목록처럼 같은 제품의 다른 판매 형태다.
기존 시드에도 이미 이런 상품이 있다. 예: "인텔 코어 i5-14600K (벌크)", "AMD 라이젠5 5600X (멀티팩)".
 - 이름에 태그를 붙이고 가격만 바꾼다. 태그 예: (벌크), (병행수입), 화이트, 히트싱크, 무결점, WIFI
 - 스펙(소켓·규격·용량·클럭·커넥터 등)과 성능 점수는 원본 그대로다
   - 그래서 V7 제약조건을 그대로 통과한다
   - 스키마 설명(schema_docs.json)에 적힌 값 범위도 바뀌지 않는다
 - 예외는 메인보드 WIFI 변형이다. 무선랜 유무 컬럼이 없어 이름과 가격만 다르다

같은 시드 값으로 돌리면 늘 같은 파일이 나온다. 기존 시드는 건드리지 않으므로 기존 module_id(1~1200)도 그대로다.

사용법:
    python tools/seed_gen.py            # dummy_modules_extra.sql 을 만든다
그 다음 dummy_modules.sql 을 넣은 DB 에 이어서 넣는다 (파일 머리말 참고).
"""

from __future__ import annotations

import random
import re
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
SEED_DIR = ROOT / "backend" / "src" / "main" / "resources" / "db" / "seed"
BASE_PATH = SEED_DIR / "dummy_modules.sql"
OUT_PATH = SEED_DIR / "dummy_modules_extra.sql"

EXTRA_PER_CATEGORY = 225
RANDOM_SEED = 20261129

MODULE_RE = re.compile(
    r"^INSERT INTO modules \(category_id, name, brand, price, performance_score, image_url\) "
    r"VALUES \((@\w+), '((?:[^']|'')*)', '((?:[^']|'')*)', (\d+), (\w+), (NULL|'(?:[^']|'')*')\);$"
)
PAREN_TAG_RE = re.compile(r"\((벌크|멀티팩|병행수입)\)")
WIFI_RE = re.compile(r"WIFI|WiFi|\bAX\b", re.IGNORECASE)

# 카테고리 변수 → (태그 이름, 가격 배율 범위)
# 배율은 원본 가격에 곱한다. 벌크·병행수입은 싸고, 화이트·히트싱크·무결점은 조금 비싸다.
TAGS = {
    "@cpu": [("(벌크)", (0.90, 0.95)), ("(멀티팩)", (0.93, 0.97)), ("(병행수입)", (0.88, 0.93))],
    "@mainboard": [("WIFI", None), ("화이트", (1.03, 1.06)), ("(병행수입)", (0.92, 0.96))],
    "@ram": [("화이트", (1.02, 1.05)), ("(병행수입)", (0.90, 0.95)), ("(벌크)", (0.88, 0.93))],
    "@gpu": [("화이트", (1.03, 1.06)), ("(병행수입)", (0.92, 0.96))],
    "@power": [("화이트", (1.04, 1.08)), ("(병행수입)", (0.90, 0.95)), ("(벌크)", (0.88, 0.93))],
    "@ssd": [("히트싱크", (1.06, 1.10)), ("(병행수입)", (0.88, 0.94)), ("(벌크)", (0.88, 0.93))],
    "@hdd": [("(병행수입)", (0.88, 0.94)), ("(벌크)", (0.86, 0.92))],
    "@monitor": [("무결점", (1.02, 1.04)), ("화이트", (1.01, 1.03)), ("(높낮이 조절)", (1.03, 1.06))],
}

# 방열판이 없는 일반 램은 색상 변형이 없다
PLAIN_RAM_PREFIXES = ("삼성전자 DDR", "SK하이닉스 DDR", "마이크론 Crucial DDR", "ESSENCORE")


def sql_str(text: str) -> str:
    return "'" + text.replace("'", "''") + "'"


def round_price(value: float) -> int:
    return int(round(value / 1000.0)) * 1000


def parse_products(text: str) -> list[dict]:
    """시드 파일을 상품 단위로 나눈다. 상품 = modules 한 줄 + 뒤따르는 상세 테이블 줄들."""
    products, current, section = [], None, None
    for line in text.splitlines():
        if line.startswith("INSERT INTO modules"):
            m = MODULE_RE.match(line)
            if not m:
                raise ValueError(f"modules 줄을 읽지 못했다: {line[:120]}")
            current = {
                "cat": m.group(1), "name": m.group(2).replace("''", "'"), "brand": m.group(3).replace("''", "'"),
                "price": int(m.group(4)), "score": m.group(5), "image": m.group(6), "details": [],
            }
            products.append(current)
        elif line.startswith("INSERT INTO") and current is not None:
            current["details"].append(line)
        elif not line.strip():
            current = None
    return products


def applicable(product: dict, tag: str) -> bool:
    name, cat = product["name"], product["cat"]
    if tag.startswith("(") and PAREN_TAG_RE.search(name):
        return False  # 이미 판매 형태 태그가 있다
    if tag in name:
        return False
    if cat == "@mainboard" and tag == "WIFI":
        return not WIFI_RE.search(name)
    if cat == "@ram" and tag == "화이트":
        return not name.startswith(PLAIN_RAM_PREFIXES)
    if cat == "@ssd" and tag == "히트싱크":
        return "M.2" in name
    if cat == "@ssd" and tag == "(벌크)":
        return "M.2" in name  # 벌크 SSD 는 주로 M.2 OEM 제품이다
    return True


def apply_tag(product: dict, tag: str) -> str:
    """태그를 이름의 자연스러운 자리에 넣는다."""
    name, cat = product["name"], product["cat"]
    if tag.startswith("("):
        return f"{name} {tag}"
    if cat == "@mainboard" and tag == "WIFI":
        word = {"ASRock": "WiFi", "GIGABYTE": "AX"}.get(product["brand"], "WIFI")
        m = re.search(r"(\s+(?:D4|DDR4)|/D4)$", name)
        if m:  # 메모리 규격 표기는 맨 뒤에 둔다: "... WIFI D4", "... WiFi/D4"
            return f"{name[:m.start()]} {word}{m.group(1)}"
        return f"{name} {word}"
    if cat == "@gpu":
        m = re.search(r"\s\d+GB$", name)  # 용량 앞에 넣는다: "... OC 화이트 12GB"
        return f"{name[:m.start()]} {tag}{m.group(0)}" if m else f"{name} {tag}"
    if cat == "@ssd" and tag == "히트싱크":
        idx = name.find(" M.2")
        return f"{name[:idx]} 히트싱크{name[idx:]}"
    return f"{name} {tag}"


def new_price(product: dict, tag: str, factor_range, rng: random.Random) -> int:
    if factor_range is None:  # 메인보드 WIFI: 무선랜 모듈 값만큼 더한다
        return product["price"] + rng.choice((20000, 25000, 30000, 35000, 40000))
    lo, hi = factor_range
    return max(1000, round_price(product["price"] * rng.uniform(lo, hi)))


def build_variants(products: list[dict], cat: str, rng: random.Random, used_names: set[str]) -> list[dict]:
    """한 카테고리의 변형 상품을 EXTRA_PER_CATEGORY 개 만든다.

    상품마다 하나씩 먼저 붙이고(고르게 퍼지도록), 모자라면 남은 조합에서 무작위로 더 뽑는다.
    """
    bases = [p for p in products if p["cat"] == cat]
    candidates = [(p, tag, fr) for p in bases for tag, fr in TAGS[cat] if applicable(p, tag)]
    rng.shuffle(candidates)

    chosen, taken = [], set()
    first_round = {}
    for cand in candidates:
        first_round.setdefault(id(cand[0]), cand)
    ordered = list(first_round.values()) + [c for c in candidates if c not in first_round.values()]

    for base, tag, fr in ordered:
        if len(chosen) >= EXTRA_PER_CATEGORY:
            break
        name = apply_tag(base, tag)
        if name in used_names or (id(base), tag) in taken:
            continue
        used_names.add(name)
        taken.add((id(base), tag))
        chosen.append({**base, "name": name, "price": new_price(base, tag, fr, rng), "base_id": id(base), "tag": tag})

    if len(chosen) < EXTRA_PER_CATEGORY:
        raise RuntimeError(f"{cat}: 변형 후보가 모자란다 ({len(chosen)}/{EXTRA_PER_CATEGORY})")
    # 원본 시드처럼 같은 제품끼리 모이게, 원본 순서대로 정렬한다
    order = {id(p): i for i, p in enumerate(bases)}
    tag_order = {tag: i for i, (tag, _) in enumerate(TAGS[cat])}
    return sorted(chosen, key=lambda v: (order[v["base_id"]], tag_order[v["tag"]]))


def main() -> None:
    text = BASE_PATH.read_text(encoding="utf-8")
    products = parse_products(text)
    rng = random.Random(RANDOM_SEED)
    used = {p["name"] for p in products}

    header_vars = [line for line in text.splitlines() if line.startswith("SET @")]
    section_titles = {m.group(1): m.group(0) for m in re.finditer(r"^-- (CPU|MAINBOARD|RAM|GPU|POWER|SSD|HDD|MONITOR)\b.*$",
                                                                    text, re.MULTILINE)}
    cat_names = {"@cpu": "CPU", "@mainboard": "MAINBOARD", "@ram": "RAM", "@gpu": "GPU", "@power": "POWER",
                 "@ssd": "SSD", "@hdd": "HDD", "@monitor": "MONITOR"}

    out = [
        "-- 개발용 더미 부품 데이터 확장분. 카테고리별 225개씩 총 1800개. V7 스키마 기준.",
        "-- dummy_modules.sql(1200개)을 넣은 DB 에 이어서 넣는다. 합치면 카테고리별 375개, 총 3000개다.",
        "-- 다시 실행하면 같은 제품이 중복으로 들어간다. 한 번만 넣는다.",
        "-- 생성기: tools/seed_gen.py (손으로 고치지 말고 생성기를 고쳐 다시 만든다)",
        "--",
        "-- 데이터 구성",
        "-- - 모두 dummy_modules.sql 에 있는 상품의 판매 변형이다. 기존 시드의 '(벌크)', '(멀티팩)' 상품과 같은 방식이다.",
        "-- - 이름에 태그를 붙이고 가격만 바꿨다. 태그: (벌크) (멀티팩) (병행수입) 화이트 히트싱크 무결점 (높낮이 조절) WIFI",
        "-- - 스펙과 성능 점수는 원본 그대로다. 그래서 V7 제약조건과 스키마 설명의 값 범위가 그대로 맞는다.",
        "-- - 메인보드 WIFI 변형은 무선랜 유무 컬럼이 없어 이름과 가격만 다르다.",
        "-- - 하나라도 실패하면 전부 되돌리도록 한 트랜잭션으로 넣는다.",
        "",
        "START TRANSACTION;",
        "",
        *header_vars,
    ]
    counts = {}
    for cat in TAGS:
        variants = build_variants(products, cat, rng, used)
        counts[cat] = len(variants)
        out += ["", section_titles.get(cat_names[cat], f"-- {cat_names[cat]}") + " — 판매 변형"]
        for v in variants:
            out.append(
                "INSERT INTO modules (category_id, name, brand, price, performance_score, image_url) "
                f"VALUES ({cat}, {sql_str(v['name'])}, {sql_str(v['brand'])}, {v['price']}, {v['score']}, {v['image']});"
            )
            out.extend(v["details"])
            out.append("")
    out += ["COMMIT;", ""]

    OUT_PATH.write_text("\n".join(out), encoding="utf-8", newline="\n")
    print("원본 상품:", len(products), "· 추가:", sum(counts.values()), {cat_names[c]: n for c, n in counts.items()})
    print("out:", OUT_PATH)


if __name__ == "__main__":
    main()
