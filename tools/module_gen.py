"""
구현 모듈 구성도 생성기 — `docs/시스템 설계/module-structure.png` 를 만든다.

보고서 4.2 [그림 4] 용이다. 시스템 구조도(tools/arch_gen.py)가 서비스 사이의 관계를 보여 준다면,
이 그림은 서비스마다 실제 코드 모듈(폴더·파일)과 모듈 사이의 호출을 보여 준다.
ERD 생성기와 같은 방식(Pillow, 맑은 고딕, 2배 해상도)으로 그린다.

모듈은 frontend/src, backend/.../demo, nl2sql 의 실제 파일 구성을 옮겼다.
구성이 바뀌면 COLUMNS 를 고치고 다시 실행한다.

사용법:
    python tools/module_gen.py
"""

from __future__ import annotations

from pathlib import Path

from PIL import Image, ImageDraw, ImageFont

ROOT = Path(__file__).resolve().parent.parent
PNG_PATH = ROOT / "docs" / "시스템 설계" / "module-structure.png"

W = 1000
SCALE = 2
FONT_DIR = Path("C:/Windows/Fonts")
FONTS = {"col": 19, "col_sub": 13, "group": 15, "item": 14, "edge": 13, "legend": 13}
LINE_H = 21

COLORS = {  # (머리 채움, 테두리, 모듈 채움)
    "frontend": ("#d6e6f8", "#4a7ab8", "#f3f8fd"),
    "backend": ("#d8eedc", "#4f9a5c", "#f3faf4"),
    "nl2sql": ("#fbe6c2", "#c8892a", "#fffaf1"),
    "mysql": ("#e6ddf3", "#7d63a8", "#f7f4fb"),
}

# (열 키, 제목, 부제, [(모듈 이름, [항목])])
COLUMNS = [
    ("frontend", "프론트엔드", "React 19 · Vite · Nginx", [
        ("pages (화면)", ["Main · Login · SignUp · MyPage", "Recommendation (추천 견적)", "Search (견적 검색)",
                          "Cart (장바구니)", "components: Header · 오류 카드"]),
        ("store (상태 저장소)", ["authStore — 로그인 정보", "cartStore — 장바구니", "historyStore — 질문 내역"]),
        ("api (백엔드 호출)", ["authApi · productApi", "nl2sqlApi"]),
        ("utils", ["compatibility — 호환성 검사", "estimateMapper — 견적 표시", "productSpecs — 스펙 표시"]),
    ]),
    ("backend", "백엔드", "Spring Boot 4.1 · JPA · Flyway", [
        ("domain/user", ["AuthController · UserController", "AuthService · UserService", "User · UserRepository"]),
        ("domain/modules", ["부품 8종 (CPU · 보드 · 램 · GPU", "  파워 · SSD · HDD · 모니터)",
                            "  Controller → Service → Repository", "common — 통합 검색"]),
        ("domain/nl2sql", ["Nl2SqlController · 내역 Controller", "Nl2SqlService (판정→생성→실행)",
                           "AnswerabilityJudgeClient (Jev)", "Nl2SqlClient (nl2sql 호출)", "NlQueryRecorder (내역 기록)"]),
        ("global", ["config — CORS · TypeSafe · Nl2Sql", "error — ErrorCode · 예외 처리"]),
    ]),
    ("nl2sql", "NL2SQL", "FastAPI · LangGraph", [
        ("main.py (API)", ["POST /query · GET /health", "기동 시 vectordb 동기화"]),
        ("graph.py (LangGraph)", ["노드 연결 · 재시도 분기 (최대 3회)"]),
        ("nodes", ["program_spec_retriever", "usage_classifier", "schema · example_retriever",
                   "query_generator", "validator"]),
        ("prompts · chatmodel", ["생성 규칙 · Simple 모드", "LLM 선택 (Cerebras / Groq)"]),
        ("tools", ["retriever (ChromaDB · bge-m3)", "budget (부품별 예산 상한)", "db_executor (EXPLAIN)"]),
        ("data", ["schema_docs · few_shot_examples", "program_specs"]),
    ]),
]

COL_X = [20, 355, 690]
COL_W = 290
TOP = 20
HEAD_H = 58
GAP = 12


def load_font(size: int, bold: bool = False) -> ImageFont.FreeTypeFont:
    for candidate in (("malgunbd.ttf" if bold else "malgun.ttf"), "arial.ttf"):
        p = FONT_DIR / candidate
        if p.exists():
            return ImageFont.truetype(str(p), size * SCALE)
    return ImageFont.load_default()


def sc(v: float) -> int:
    return int(round(v * SCALE))


def layout():
    """열마다 모듈 상자의 위치를 계산한다. {(열, 모듈): (x, y, w, h)}"""
    pos, bottoms = {}, []
    for (key, _, _, groups), x in zip(COLUMNS, COL_X):
        y = TOP + HEAD_H + GAP
        for name, items in groups:
            h = 30 + LINE_H * len(items) + 8
            pos[(key, name)] = (x + 10, y, COL_W - 20, h)
            y += h + GAP
        bottoms.append(y)
    return pos, max(bottoms)


def arrow_head(d, tip, prev, color):
    (tx, ty), (px, py) = tip, prev
    dx, dy = tx - px, ty - py
    n = max((dx * dx + dy * dy) ** 0.5, 1e-6)
    ux, uy = dx / n, dy / n
    bx, by = tx - ux * 10, ty - uy * 10
    d.polygon([(sc(tx), sc(ty)), (sc(bx - uy * 5), sc(by + ux * 5)), (sc(bx + uy * 5), sc(by - ux * 5))], fill=color)


def main() -> None:
    pos, col_bottom = layout()
    db_y = col_bottom + 46
    db_h = 74
    legend_y = db_y + db_h + 26
    H = legend_y + 56

    img = Image.new("RGB", (W * SCALE, H * SCALE), "white")
    d = ImageDraw.Draw(img)
    f_col, f_col_sub = load_font(FONTS["col"], True), load_font(FONTS["col_sub"])
    f_group, f_item = load_font(FONTS["group"], True), load_font(FONTS["item"])
    f_edge, f_legend = load_font(FONTS["edge"], True), load_font(FONTS["legend"])
    overflow = []

    # 1) 열 (서비스)
    for (key, title, sub, groups), x in zip(COLUMNS, COL_X):
        head, stroke, fill = COLORS[key]
        d.rounded_rectangle([sc(x), sc(TOP), sc(x + COL_W), sc(col_bottom)], radius=sc(10),
                            fill="white", outline=stroke, width=SCALE)
        d.rounded_rectangle([sc(x), sc(TOP), sc(x + COL_W), sc(TOP + HEAD_H)], radius=sc(10), fill=head)
        d.rectangle([sc(x), sc(TOP + HEAD_H - 10), sc(x + COL_W), sc(TOP + HEAD_H)], fill=head)
        d.text((sc(x + COL_W / 2), sc(TOP + 20)), title, font=f_col, fill="#1a1a1a", anchor="mm")
        d.text((sc(x + COL_W / 2), sc(TOP + 43)), sub, font=f_col_sub, fill="#444444", anchor="mm")
        for name, items in groups:
            gx, gy, gw, gh = pos[(key, name)]
            d.rounded_rectangle([sc(gx), sc(gy), sc(gx + gw), sc(gy + gh)], radius=sc(6),
                                fill=fill, outline=stroke, width=1)
            d.text((sc(gx + 10), sc(gy + 15)), name, font=f_group, fill="#1a1a1a", anchor="lm")
            for i, item in enumerate(items):
                d.text((sc(gx + 14), sc(gy + 36 + i * LINE_H)), item, font=f_item, fill="#333333", anchor="lm")
            for text, font, indent in [(name, f_group, 10)] + [(t, f_item, 14) for t in items]:
                if d.textlength(text, font=font) / SCALE > gw - indent - 6:
                    overflow.append(f"{key}/{name}: '{text}'")

    # 2) DB (백엔드·NL2SQL 아래)
    head, stroke, fill = COLORS["mysql"]
    db_x0, db_x1 = COL_X[1], COL_X[2] + COL_W
    d.rounded_rectangle([sc(db_x0), sc(db_y), sc(db_x1), sc(db_y + db_h)], radius=sc(10), fill=head,
                        outline=stroke, width=SCALE)
    d.text((sc((db_x0 + db_x1) / 2), sc(db_y + 24)), "MySQL 8.4", font=f_col, fill="#1a1a1a", anchor="mm")
    d.text((sc((db_x0 + db_x1) / 2), sc(db_y + 52)),
           "부품·회원·견적·질문 내역 테이블 21개 · 뷰 7개 (Flyway V1~V7 마이그레이션)",
           font=f_item, fill="#333333", anchor="mm")

    # 3) 호출 관계
    def edge(points, label, label_xy, color="#555555"):
        d.line([(sc(x), sc(y)) for x, y in points], fill=color, width=SCALE)
        arrow_head(d, points[-1], points[-2], color)
        lines = label.split("\n")
        for i, text in enumerate(lines):
            lx, ly = label_xy
            ty = ly + (i - (len(lines) - 1) / 2) * 17
            tw = d.textlength(text, font=f_edge) / SCALE
            d.rectangle([sc(lx - tw / 2 - 3), sc(ty - 9), sc(lx + tw / 2 + 3), sc(ty + 9)], fill="white")
            d.text((sc(lx), sc(ty)), text, font=f_edge, fill="#1a1a1a", anchor="mm")

    fx, fy, fw, fh = pos[("frontend", "api (백엔드 호출)")]
    by = fy + fh / 2
    edge([(fx + fw, by), (COL_X[1] + 10, by)], "REST\n/api/*", ((fx + fw + COL_X[1] + 10) / 2, by - 24))

    bx, byy, bw, bh = pos[("backend", "domain/nl2sql")]
    nx, ny, nw, nh = pos[("nl2sql", "main.py (API)")]
    mid_x = (bx + bw + nx) / 2
    src_y = byy + bh - 30
    edge([(bx + bw, src_y), (mid_x, src_y), (mid_x, ny + nh / 2), (nx, ny + nh / 2)],
         "HTTP\nPOST /query", (mid_x, (src_y + ny + nh / 2) / 2))

    be_cx = COL_X[1] + COL_W / 2
    edge([(be_cx, col_bottom), (be_cx, db_y)], "JDBC (JPA · 생성 SQL 실행)", (be_cx, (col_bottom + db_y) / 2))
    nl_cx = COL_X[2] + COL_W / 2
    edge([(nl_cx, col_bottom), (nl_cx, db_y)], "pymysql (EXPLAIN 검증)", (nl_cx, (col_bottom + db_y) / 2))

    # 4) 범례
    for i, text in enumerate([
        "백엔드는 도메인(user · modules · nl2sql)마다 Controller → Service → Repository → Entity 계층으로 나눈다.",
        "외부 API 는 판정(Jev)을 domain/nl2sql 이, LLM 을 chatmodel 이 호출한다.",
    ]):
        d.text((sc(20), sc(legend_y + i * 22)), text, font=f_legend, fill="#555555", anchor="lm")
        if d.textlength(text, font=f_legend) / SCALE > W - 40:
            overflow.append(f"범례: '{text}'")

    PNG_PATH.parent.mkdir(parents=True, exist_ok=True)
    img.save(PNG_PATH, "PNG", optimize=True)
    pt = FONTS["item"] / W * 6.67 * 72
    print(f"{W}x{H} (PNG {W * SCALE}x{H * SCALE}), 폭 6.67in 로 넣으면 항목 글자 {pt:.1f}pt, "
          f"{PNG_PATH.stat().st_size // 1024} KB")
    print("글자 넘침:", "없음" if not overflow else "\n  " + "\n  ".join(overflow))
    print(f"png: {PNG_PATH}")


if __name__ == "__main__":
    main()
