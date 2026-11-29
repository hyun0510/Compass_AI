"""
시스템 구조도 생성기 — `docs/시스템 설계/system-architecture.png` 를 만든다.

ERD 생성기(tools/erd_gen.py)와 같은 방식(Pillow, 맑은 고딕, 2배 해상도)으로 그린다.

구성은 docker-compose.yml, frontend/nginx.conf, 백엔드 컨트롤러, nl2sql 그래프를 그대로 옮겼다.
구성이 바뀌면 BOXES / EDGES 를 고치고 다시 실행한다.

사용법:
    python tools/arch_gen.py
표준 라이브러리 + Pillow 만 쓴다.
"""

from __future__ import annotations

from pathlib import Path

from PIL import Image, ImageDraw, ImageFont

ROOT = Path(__file__).resolve().parent.parent
OUT_DIR = ROOT / "docs" / "시스템 설계"
PNG_PATH = OUT_DIR / "system-architecture.png"

# ---------------------------------------------------------------------------
# 1. 상자 정의 (논리 좌표, PNG 는 SCALE 배로 그린다)
#    kind: user / container / external — 테두리 모양이 다르다
# ---------------------------------------------------------------------------

W, H = 980, 700

COLORS = {  # (채움, 테두리)
    "user": ("#ffffff", "#555555"),
    "frontend": ("#e8f1fb", "#4a7ab8"),
    "backend": ("#eaf6ec", "#4f9a5c"),
    "nl2sql": ("#fff4e0", "#c8892a"),
    "mysql": ("#f1ecf8", "#7d63a8"),
    "external": ("#f5f5f5", "#888888"),
}

BOXES: dict[str, dict] = {
    "user": {
        "kind": "user", "color": "user", "x": 15, "y": 120, "w": 130, "h": 110,
        "title": "사용자", "sub": "웹 브라우저", "lines": [],
    },
    "frontend": {
        "kind": "container", "color": "frontend", "x": 185, "y": 60, "w": 255, "h": 230,
        "title": "프론트엔드", "sub": "Nginx · React 19 (:3000)",
        "lines": ["메인 · 로그인 · 마이페이지", "추천 견적 (자연어 질의)", "견적 검색 · 선택 목록", "장바구니 · 호환성 검사"],
    },
    "backend": {
        "kind": "container", "color": "backend", "x": 500, "y": 60, "w": 255, "h": 230,
        "title": "백엔드", "sub": "Spring Boot 4.1 (:8080)",
        "lines": ["인증 · 회원 API", "부품 조회 API (8종 · 검색)", "자연어 질의 · 질문 내역 API",
                  "생성 SQL 읽기 전용 실행", "(최대 100행 · 10초)"],
    },
    "mysql": {
        "kind": "container", "color": "mysql", "x": 185, "y": 370, "w": 255, "h": 220,
        "title": "데이터베이스", "sub": "MySQL 8.4 · Flyway V1~V7",
        "lines": ["부품 (modules + 상세 8종)", "조회 테이블 · 호환성 뷰", "회원 · 견적 (builds)", "질문 내역 (nl_queries)"],
    },
    "nl2sql": {
        "kind": "container", "color": "nl2sql", "x": 500, "y": 370, "w": 255, "h": 220,
        "title": "NL2SQL", "sub": "FastAPI · LangGraph (:8000)",
        "lines": ["권장 사양 검색 · 용도 판단", "스키마 · 예시 검색 (RAG)", "SQL 생성 → 검증 (최대 3회)", "ChromaDB + bge-m3"],
    },
    "judge": {
        "kind": "external", "color": "external", "x": 800, "y": 110, "w": 165, "h": 130,
        "title": "판정 API", "sub": "TypeSafe Jev", "lines": ["처리 가능 여부", "판정"],
    },
    "llm": {
        "kind": "external", "color": "external", "x": 800, "y": 415, "w": 165, "h": 130,
        "title": "LLM API", "sub": "gpt-oss-120b", "lines": ["Cerebras", "(또는 Groq)"],
    },
}

# Docker Compose 경계 (컨테이너 4개를 감싼다)
COMPOSE = {"x": 165, "y": 22, "w": 610, "h": 590, "label": "Docker Compose (컨테이너 4개)"}

# ---------------------------------------------------------------------------
# 2. 연결 정의
#    (출발, 도착, 꺾는 점들[출발점 포함, 도착점 포함], 라벨, 라벨 위치(x, y), 양방향 여부)
#    번호 ①~⑦ 은 자연어 질의 한 건이 처리되는 순서다.
# ---------------------------------------------------------------------------

EDGES = [
    ("user", "frontend", [(145, 175), (185, 175)], "① 질문\n⑦ 결과", (165, 150), True),
    ("frontend", "backend", [(440, 175), (500, 175)], "REST\n/api/*", (470, 150), True),
    ("backend", "judge", [(755, 175), (800, 175)], "② 판정", (778, 158), False),
    ("backend", "nl2sql", [(660, 290), (660, 370)], "③ SQL 생성 요청", (668, 330), False),
    ("nl2sql", "llm", [(755, 480), (800, 480)], "④ 생성", (778, 463), False),
    ("nl2sql", "mysql", [(500, 480), (440, 480)], "⑤ EXPLAIN\n검증", (470, 455), False),
    ("backend", "mysql", [(540, 290), (540, 330), (312, 330), (312, 370)], "⑥ SQL 실행 · 기록 (JDBC)", (426, 316), False),
]

LEGEND = [
    "①~⑦ 자연어 질의 한 건의 처리 순서 (판정에서 거절되면 ③ 이후를 건너뛴다)",
    "실선 상자: Docker Compose 컨테이너   |   점선 상자: 외부 API (HTTPS)   |   일반 조회(부품·회원)는 백엔드 → DB 만 거친다",
]
TITLE = "시스템 구조"

FONTS = {"title": 19, "sub": 14, "line": 15, "edge": 14, "legend": 13, "compose": 14, "fig": 18}

# ---------------------------------------------------------------------------
# 3. PNG 출력
# ---------------------------------------------------------------------------

SCALE = 2
FONT_DIR = Path("C:/Windows/Fonts")


def load_font(size: int, bold: bool = False) -> ImageFont.FreeTypeFont:
    for candidate in (("malgunbd.ttf" if bold else "malgun.ttf"), "arial.ttf"):
        p = FONT_DIR / candidate
        if p.exists():
            return ImageFont.truetype(str(p), size * SCALE)
    return ImageFont.load_default()


def sc(v: float) -> int:
    return int(round(v * SCALE))


def dashed_rect(d: ImageDraw.ImageDraw, box: tuple[float, float, float, float], color: str, dash: int = 7) -> None:
    x0, y0, x1, y1 = box
    for a, b, horizontal, fixed in ((x0, x1, True, y0), (x0, x1, True, y1), (y0, y1, False, x0), (y0, y1, False, x1)):
        pos = a
        while pos < b:
            end = min(pos + dash, b)
            if horizontal:
                d.line([(sc(pos), sc(fixed)), (sc(end), sc(fixed))], fill=color, width=SCALE)
            else:
                d.line([(sc(fixed), sc(pos)), (sc(fixed), sc(end))], fill=color, width=SCALE)
            pos += dash * 2


def arrow_head(d: ImageDraw.ImageDraw, tip: tuple[float, float], prev: tuple[float, float], color: str) -> None:
    (tx, ty), (px, py) = tip, prev
    dx, dy = tx - px, ty - py
    length = max((dx * dx + dy * dy) ** 0.5, 1e-6)
    ux, uy = dx / length, dy / length
    size, half = 10, 5
    base = (tx - ux * size, ty - uy * size)
    left = (base[0] - uy * half, base[1] + ux * half)
    right = (base[0] + uy * half, base[1] - ux * half)
    d.polygon([(sc(tx), sc(ty)), (sc(left[0]), sc(left[1])), (sc(right[0]), sc(right[1]))], fill=color)


def write_png(path: Path) -> list[str]:
    img = Image.new("RGB", (W * SCALE, H * SCALE), "white")
    d = ImageDraw.Draw(img)
    f_title, f_sub = load_font(FONTS["title"], True), load_font(FONTS["sub"])
    f_line, f_edge = load_font(FONTS["line"]), load_font(FONTS["edge"], True)
    f_legend, f_compose = load_font(FONTS["legend"]), load_font(FONTS["compose"])
    overflow = []

    c = COMPOSE
    dashed_rect(d, (c["x"], c["y"], c["x"] + c["w"], c["y"] + c["h"]), "#999999")
    d.text((sc(c["x"] + 10), sc(c["y"] + 8)), c["label"], font=f_compose, fill="#666666")

    for name, b in BOXES.items():
        fill, stroke = COLORS[b["color"]]
        x, y, w, h = b["x"], b["y"], b["w"], b["h"]
        if b["kind"] == "user":
            d.ellipse([sc(x), sc(y), sc(x + w), sc(y + h)], fill=fill, outline=stroke, width=SCALE)
            d.text((sc(x + w / 2), sc(y + h / 2 - 12)), b["title"], font=f_title, fill="#1a1a1a", anchor="mm")
            d.text((sc(x + w / 2), sc(y + h / 2 + 14)), b["sub"], font=f_sub, fill="#555555", anchor="mm")
            continue
        d.rounded_rectangle([sc(x), sc(y), sc(x + w), sc(y + h)], radius=sc(8), fill=fill,
                            outline=stroke if b["kind"] != "external" else None, width=SCALE)
        if b["kind"] == "external":
            dashed_rect(d, (x, y, x + w, y + h), stroke)
        cx = x + w / 2
        d.text((sc(cx), sc(y + 22)), b["title"], font=f_title, fill="#1a1a1a", anchor="mm")
        d.text((sc(cx), sc(y + 46)), b["sub"], font=f_sub, fill="#555555", anchor="mm")
        d.line([(sc(x + 14), sc(y + 62)), (sc(x + w - 14), sc(y + 62))], fill=stroke, width=1)
        for i, line in enumerate(b["lines"]):
            d.text((sc(cx), sc(y + 84 + i * 26)), line, font=f_line, fill="#333333", anchor="mm")
        # 글자가 상자를 넘지 않는지 확인한다
        for text, font in [(b["title"], f_title), (b["sub"], f_sub)] + [(t, f_line) for t in b["lines"]]:
            if d.textlength(text, font=font) / SCALE > w - 16:
                overflow.append(f"{name}: '{text}' ({d.textlength(text, font=font) / SCALE:.0f} > {w - 16})")
        if y + 84 + (len(b["lines"]) - 1) * 26 + 13 > y + h:
            overflow.append(f"{name}: 줄 수가 상자 높이를 넘는다")

    for src, dst, pts, label, (lx, ly), both in EDGES:
        d.line([(sc(x), sc(y)) for x, y in pts], fill="#555555", width=SCALE)
        arrow_head(d, pts[-1], pts[-2], "#555555")
        if both:
            arrow_head(d, pts[0], pts[1], "#555555")
        lines = label.split("\n")
        for i, text in enumerate(lines):
            ty = ly + (i - (len(lines) - 1) / 2) * 18
            tw = d.textlength(text, font=f_edge) / SCALE
            d.rectangle([sc(lx - tw / 2 - 3), sc(ty - 9), sc(lx + tw / 2 + 3), sc(ty + 9)], fill="white")
            d.text((sc(lx), sc(ty)), text, font=f_edge, fill="#1a1a1a", anchor="mm")

    for i, text in enumerate(LEGEND):
        d.text((sc(15), sc(640 + i * 24)), text, font=f_legend, fill="#555555", anchor="lm")
    img.save(path, "PNG", optimize=True)
    return overflow


def main() -> None:
    OUT_DIR.mkdir(parents=True, exist_ok=True)
    overflow = write_png(PNG_PATH)
    pt = FONTS["line"] / W * 6.69 * 72
    print(f"상자 {len(BOXES)}개 · 연결 {len(EDGES)}개 · {W}x{H} (PNG {W * SCALE}x{H * SCALE})")
    print(f"폭 6.69in 로 넣으면 본문 글자 {pt:.1f}pt, {PNG_PATH.stat().st_size // 1024} KB")
    print("글자 넘침:", "없음" if not overflow else "\n  " + "\n  ".join(overflow))
    print(f"png   : {PNG_PATH}")


if __name__ == "__main__":
    main()
