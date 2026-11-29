"""
ERD 생성기 — `docs/스키마 설계/erd-v7.drawio` 와 `erd-v7.png` 를 함께 만든다.

두 파일을 한 좌표 정의에서 내보내므로 그림이 서로 어긋나지 않는다.
draw.io 에서 .drawio 를 열어 고칠 수 있고, 보고서에는 PNG 를 넣는다.

스키마는 Flyway 마이그레이션 V1~V7 을 그대로 반영한다. 마이그레이션을 고치면
이 파일의 TABLES / EDGES 도 고치고 다시 실행한다.

사용법:
    python tools/erd_gen.py
표준 라이브러리 + Pillow 만 쓴다.
"""

from __future__ import annotations

import html
from pathlib import Path

from PIL import Image, ImageDraw, ImageFont

ROOT = Path(__file__).resolve().parent.parent
OUT_DIR = ROOT / "docs" / "스키마 설계"
DRAWIO_PATH = OUT_DIR / "erd-v7.drawio"
PNG_PATH = OUT_DIR / "erd-v7.png"
REPORT_PNG_PATH = OUT_DIR / "erd-v7-report.png"

# ---------------------------------------------------------------------------
# 1. 테이블 정의 (V1~V7 적용 후 최종 상태)
#    flag: PK / FK / PF(PK 겸 FK) / UK / "" (일반 컬럼)
# ---------------------------------------------------------------------------

TABLES: dict[str, dict] = {
    # --- 조회 테이블 (A: 단일 부품 정합성) ---
    "sockets": {
        "group": "lookup",
        "cols": [("PK", "socket", "VARCHAR(20)")],
    },
    "memory_specs": {
        "group": "lookup",
        "cols": [("PK", "memory_spec", "VARCHAR(10)")],
    },
    "socket_memory_specs": {
        "group": "lookup",
        "cols": [
            ("PF", "socket", "VARCHAR(20)"),
            ("PF", "memory_spec", "VARCHAR(10)"),
        ],
    },
    "chipsets": {
        "group": "lookup",
        "cols": [
            ("PK", "chipset", "VARCHAR(30)"),
            ("FK", "socket", "VARCHAR(20)"),
            ("", "supports_cpu_oc", "BIT(1)"),
            ("", "rated_cpu_tdp_watt", "INT NULL"),
        ],
    },
    "cpu_memory_clocks": {
        "group": "lookup",
        "cols": [
            ("PF", "cpu_id", "BIGINT"),
            ("PF", "memory_spec", "VARCHAR(10)"),
            ("", "max_clock_2dimm", "INT"),
            ("", "max_clock_4dimm", "INT NULL"),
        ],
    },
    "warning_rules": {
        "group": "warn",
        "cols": [
            ("PK", "warning_code", "VARCHAR(5)"),
            ("", "penalty", "INT"),
            ("", "message", "VARCHAR(200)"),
            ("", "how_to_avoid", "VARCHAR(200)"),
        ],
    },
    # --- 부품 상세 (서브타입) ---
    "cpus": {
        "group": "detail",
        "cols": [
            ("PF", "module_id", "BIGINT"),
            ("FK", "socket", "VARCHAR(20)"),
            ("", "cores", "INT"),
            ("", "threads", "INT"),
            ("", "has_graphics", "BIT(1)"),
            ("", "clock_speed", "VARCHAR(20)"),
            ("", "tdp_watt", "INT NULL"),
            ("", "overclockable", "BIT(1) NULL"),
        ],
    },
    "main_boards": {
        "group": "detail",
        "cols": [
            ("PF", "module_id", "BIGINT"),
            ("FK", "socket", "VARCHAR(20)"),
            ("FK", "memory_spec", "VARCHAR(10)"),
            ("", "memory_slots", "INT"),
            ("", "max_memory_gb", "INT NULL"),
            ("", "has_video_output", "BIT(1) NULL"),
            ("FK", "chipset", "VARCHAR(30)"),
            ("", "form_factor", "VARCHAR(20)"),
        ],
    },
    "rams": {
        "group": "detail",
        "cols": [
            ("PF", "module_id", "BIGINT"),
            ("FK", "memory_spec", "VARCHAR(10)"),
            ("", "capacity", "INT"),
            ("", "clock", "INT"),
            ("", "package_count", "INT"),
        ],
    },
    "graphic_cards": {
        "group": "detail",
        "cols": [
            ("PF", "module_id", "BIGINT"),
            ("", "chipset", "VARCHAR(50)"),
            ("", "memory_type", "VARCHAR(20)"),
            ("", "memory_capacity", "INT"),
            ("", "length_mm", "INT"),
            ("", "recommended_power", "INT"),
            ("", "uses_16pin", "BIT(1)"),
            ("", "pcie_8pin_count", "INT"),
            ("", "ports", "VARCHAR(100)"),
        ],
    },
    "power": {
        "group": "detail",
        "cols": [
            ("PF", "module_id", "BIGINT"),
            ("", "rated_power", "INT"),
            ("", "has_16pin", "BIT(1)"),
            ("", "pcie_8pin_count", "INT"),
            ("", "certification", "VARCHAR(20)"),
            ("", "form_factor", "VARCHAR(20)"),
        ],
    },
    "ssds": {
        "group": "detail",
        "cols": [
            ("PF", "module_id", "BIGINT"),
            ("", "form_factor", "VARCHAR(20)"),
            ("", "capacity", "INT"),
            ("", "read_speed", "INT"),
            ("", "write_speed", "INT"),
        ],
    },
    "hdds": {
        "group": "detail",
        "cols": [
            ("PF", "module_id", "BIGINT"),
            ("", "interface_type", "VARCHAR(20)"),
            ("", "capacity", "INT"),
            ("", "rpm", "INT"),
            ("", "buffer_memory", "INT"),
        ],
    },
    "monitors": {
        "group": "detail",
        "cols": [
            ("PF", "module_id", "BIGINT"),
            ("", "screen_size", "DECIMAL(4,1)"),
            ("", "resolution", "VARCHAR(30)"),
            ("", "panel_type", "VARCHAR(20)"),
            ("", "refresh_rate", "INT"),
            ("", "aspect_ratio", "VARCHAR(10)"),
        ],
    },
    # --- 공통 (슈퍼타입) ---
    "categories": {
        "group": "core",
        "cols": [
            ("PK", "category_id", "BIGINT"),
            ("UK", "category_name", "VARCHAR(20)"),
        ],
    },
    "modules": {
        "group": "core",
        "cols": [
            ("PK", "module_id", "BIGINT"),
            ("FK", "category_id", "BIGINT"),
            ("", "name", "VARCHAR(100)"),
            ("", "brand", "VARCHAR(50)"),
            ("", "price", "INT"),
            ("", "performance_score", "INT NULL"),
            ("", "image_url", "VARCHAR(500) NULL"),
        ],
    },
    # --- 견적 (B) ---
    "build_storages": {
        "group": "build",
        "cols": [
            ("PF", "build_id", "BIGINT"),
            ("PF", "module_id", "BIGINT"),
            ("", "quantity", "INT"),
        ],
    },
    "builds": {
        "group": "build",
        "cols": [
            ("PK", "build_id", "BIGINT"),
            ("FK", "user_id", "BIGINT"),
            ("", "title", "VARCHAR(100)"),
            ("", "status", "VARCHAR(10)"),
            ("FK", "cpu_id", "BIGINT NULL"),
            ("", "cpu_socket", "VARCHAR(20) NULL"),
            ("", "cpu_has_graphics", "BIT(1) NULL"),
            ("FK", "board_id", "BIGINT NULL"),
            ("", "board_socket", "VARCHAR(20) NULL"),
            ("", "board_memory_spec", "VARCHAR(10) NULL"),
            ("", "board_memory_slots", "INT NULL"),
            ("", "board_max_memory_gb", "INT NULL"),
            ("", "board_has_video_output", "BIT(1) NULL"),
            ("FK", "ram_id", "BIGINT NULL"),
            ("", "ram_memory_spec", "VARCHAR(10) NULL"),
            ("", "ram_package_count", "INT NULL"),
            ("", "ram_capacity", "INT NULL"),
            ("", "ram_quantity", "INT NULL"),
            ("FK", "gpu_id", "BIGINT NULL"),
            ("", "gpu_recommended_power", "INT NULL"),
            ("", "gpu_uses_16pin", "BIT(1) NULL"),
            ("", "gpu_pcie_8pin_count", "INT NULL"),
            ("FK", "power_id", "BIGINT NULL"),
            ("", "power_rated_power", "INT NULL"),
            ("", "power_has_16pin", "BIT(1) NULL"),
            ("", "power_pcie_8pin_count", "INT NULL"),
            ("", "created_at", "DATETIME(6)"),
        ],
    },
    # --- 사용자 · 자연어 질의 ---
    "users": {
        "group": "user",
        "cols": [
            ("PK", "user_id", "BIGINT"),
            ("UK", "login_id", "VARCHAR(30)"),
            ("", "password", "VARCHAR(100)"),
            ("", "nickname", "VARCHAR(20)"),
            ("", "created_at", "DATETIME(6)"),
        ],
    },
    "nl_queries": {
        "group": "query",
        "cols": [
            ("PK", "query_id", "BIGINT"),
            ("FK", "user_id", "BIGINT NULL"),
            ("", "question", "VARCHAR(500)"),
            ("", "status", "VARCHAR(20)"),
            ("", "verdict", "VARCHAR(20) NULL"),
            ("", "verdict_confidence", "DECIMAL(4,3) NULL"),
            ("", "generated_sql", "TEXT NULL"),
            ("", "retry_count", "TINYINT"),
            ("", "result_snapshot", "JSON NULL"),
            ("", "error_message", "VARCHAR(500) NULL"),
            ("", "latency_ms", "INT NULL"),
            ("", "created_at", "DATETIME(6)"),
            ("", "deleted_at", "DATETIME(6) NULL"),
        ],
    },
    "nl_query_modules": {
        "group": "query",
        "cols": [
            ("PF", "query_id", "BIGINT"),
            ("PF", "module_id", "BIGINT"),
            ("", "row_no", "INT"),
        ],
    },
}

# ---------------------------------------------------------------------------
# 2. 배치 — 판본마다 열 구성과 박스 크기가 다르다
#
#   full   : 모든 컬럼의 타입까지 넣은 전체 ERD. .drawio 와 짝이고 저장소 보관용이다.
#   report : 보고서 지면(A4 2단에서 단을 합친 폭)에서 읽히도록 타입을 빼고
#            열을 4개로 줄여 글자가 상대적으로 커지게 한 판본
#
# 지면 글자 크기 = 글자 크기(px) / 캔버스 폭(px) x 그림 폭(inch) x 72
# ---------------------------------------------------------------------------

STYLES = {
    "full": {
        "columns": [
            ["sockets", "memory_specs", "socket_memory_specs", "chipsets", "cpu_memory_clocks", "warning_rules"],
            ["cpus", "main_boards", "rams", "graphic_cards", "power"],
            ["categories", "modules"],
            ["users", "ssds", "hdds", "monitors", "nl_query_modules", "build_storages"],
            ["nl_queries", "builds"],
        ],
        "box_w": 300, "row_h": 18, "header_h": 28, "gap": 34, "col_gap": 80,
        "types": True,
        "fonts": {"head": 11, "row": 8, "label": 7, "legend": 9, "title": 13},
    },
    "report": {
        "columns": [
            ["sockets", "memory_specs", "socket_memory_specs", "chipsets", "cpu_memory_clocks", "warning_rules"],
            ["cpus", "main_boards", "rams", "graphic_cards", "power"],
            ["categories", "modules", "ssds", "hdds", "monitors", "nl_query_modules", "build_storages"],
            ["users", "nl_queries", "builds"],
        ],
        "box_w": 190, "row_h": 15, "header_h": 22, "gap": 26, "col_gap": 40,
        "types": False,
        "fonts": {"head": 14, "row": 13, "label": 10, "legend": 12, "title": 17},
    },
}

GROUP_COLORS = {
    "core": ("#dae8fc", "#6c8ebf"),       # 공통 (슈퍼타입)
    "detail": ("#d5e8d4", "#82b366"),     # 부품 상세 (서브타입)
    "lookup": ("#ffe6cc", "#d79b00"),     # 조회 테이블 (A)
    "build": ("#e1d5e7", "#9673a6"),      # 견적 (B)
    "warn": ("#fff2cc", "#d6b656"),       # 경고 (W)
    "user": ("#f8cecc", "#b85450"),       # 사용자
    "query": ("#f5f5f5", "#999999"),      # 자연어 질의 기록
}

# ---------------------------------------------------------------------------
# 3. 관계 — (자식 테이블, 자식 컬럼, 부모 테이블, 부모 컬럼, 라벨)
#    경로는 두 테이블이 놓인 열 사이의 거리를 보고 자동으로 정한다.
# ---------------------------------------------------------------------------

EDGES = [
    # 공통 · 서브타입 (1:1 식별 관계)
    ("modules", "category_id", "categories", "category_id", "분류"),
    ("cpus", "module_id", "modules", "module_id", ""),
    ("main_boards", "module_id", "modules", "module_id", ""),
    ("rams", "module_id", "modules", "module_id", ""),
    ("graphic_cards", "module_id", "modules", "module_id", ""),
    ("power", "module_id", "modules", "module_id", ""),
    ("ssds", "module_id", "modules", "module_id", ""),
    ("hdds", "module_id", "modules", "module_id", ""),
    ("monitors", "module_id", "modules", "module_id", ""),
    # 조회 테이블 (A: 단일 부품 정합성)
    ("socket_memory_specs", "socket", "sockets", "socket", ""),
    ("socket_memory_specs", "memory_spec", "memory_specs", "memory_spec", ""),
    ("chipsets", "socket", "sockets", "socket", ""),
    ("cpu_memory_clocks", "memory_spec", "memory_specs", "memory_spec", ""),
    ("cpus", "socket", "sockets", "socket", "A3"),
    ("rams", "memory_spec", "memory_specs", "memory_spec", "A3"),
    ("main_boards", "socket", "socket_memory_specs", "socket", "A1"),
    ("main_boards", "chipset", "chipsets", "chipset", "A2"),
    ("cpu_memory_clocks", "cpu_id", "cpus", "module_id", "W1·W2"),
    # 사용자 · 자연어 질의
    ("nl_queries", "user_id", "users", "user_id", ""),
    ("nl_query_modules", "query_id", "nl_queries", "query_id", ""),
    ("nl_query_modules", "module_id", "modules", "module_id", ""),
    # 견적 (B)
    ("builds", "user_id", "users", "user_id", ""),
    ("build_storages", "build_id", "builds", "build_id", ""),
    ("build_storages", "module_id", "modules", "module_id", ""),
    # 견적의 복합 FK — 열이 멀어 아래 레인으로 돌아간다
    ("builds", "cpu_id", "cpus", "module_id", "B1·B4"),
    ("builds", "board_id", "main_boards", "module_id", "B1·B9"),
    ("builds", "ram_id", "rams", "module_id", "B2·B3·B8"),
    ("builds", "gpu_id", "graphic_cards", "module_id", "B5·B7"),
    ("builds", "power_id", "power", "module_id", "B5·B7"),
]

# 자식 쪽이 1 인 관계(식별 1:1). 나머지는 모두 N:1 이라 자식 끝에 까마귀발을 붙인다.
ONE_TO_ONE = {(name, "modules") for name, t in TABLES.items() if t["group"] == "detail"}

LEGEND = [
    ("core", "공통 (슈퍼타입)"),
    ("detail", "부품 상세 (서브타입, 1:1)"),
    ("lookup", "조회 테이블 (A 정합성)"),
    ("build", "견적 (B 하드 규칙)"),
    ("warn", "경고 규칙 (W)"),
    ("user", "사용자"),
    ("query", "자연어 질의 기록"),
]


def is_one_to_one(edge) -> bool:
    return (edge[0], edge[2]) in ONE_TO_ONE


class Diagram:
    """한 판본의 배치와 관계선 경로를 담는다."""

    def __init__(self, style_name: str):
        self.name = style_name
        self.s = STYLES[style_name]
        self.pos = self._layout()
        self.routes = self._route_all()
        self.w, self.h = self._canvas()

    def _box_h(self, name: str) -> int:
        return self.s["header_h"] + self.s["row_h"] * len(TABLES[name]["cols"])

    def _layout(self) -> dict:
        s = self.s
        placed = {}
        for ci, names in enumerate(s["columns"]):
            x = ORIGIN_X + ci * (s["box_w"] + s["col_gap"])
            y = 40
            for name in names:
                h = self._box_h(name)
                rows = {
                    col: y + s["header_h"] + s["row_h"] * ri + s["row_h"] // 2
                    for ri, (_f, col, _t) in enumerate(TABLES[name]["cols"])
                }
                placed[name] = {"x": x, "y": y, "w": s["box_w"], "h": h, "rows": rows, "col": ci}
                y += h + s["gap"]
        return placed

    def _content_bottom(self) -> int:
        return max(t["y"] + t["h"] for t in self.pos.values())

    def _route_all(self) -> dict:
        """열 간 거리로 경로 방식을 정하고, 채널이 겹치지 않게 번호를 매긴다."""
        jog_n: dict[int, int] = {}
        lane_n: dict[int, int] = {}
        lane_i = 0
        lane_base = self._content_bottom() + 22
        routes = {}
        for edge in EDGES:
            child, ccol, parent, pcol, _label = edge
            c, p = self.pos[child], self.pos[parent]
            cy, py = c["rows"][ccol], p["rows"][pcol]
            dist = p["col"] - c["col"]

            if dist == 0:  # 같은 열 — 왼쪽으로 빠져 돌아 들어간다
                k = jog_n.get(c["col"], 0)
                jog_n[c["col"]] = k + 1
                ch = c["x"] - 18 - 11 * k
                routes[edge] = ("jog", [(c["x"], cy), (ch, cy), (ch, py), (p["x"], py)])
            elif abs(dist) == 1:  # 옆 열 — 사이 채널로 바로 간다
                left, right = (c, p) if dist > 0 else (p, c)
                ch = (left["x"] + left["w"] + right["x"]) // 2
                cx = c["x"] + c["w"] if dist > 0 else c["x"]
                px = p["x"] if dist > 0 else p["x"] + p["w"]
                routes[edge] = ("side", [(cx, cy), (ch, cy), (ch, py), (px, py)])
            else:  # 멀리 떨어진 열 — 아래 레인을 타고 돌아간다
                k = lane_n.get(p["col"], 0)
                lane_n[p["col"]] = k + 1
                ch = p["x"] - 16 - 13 * k
                lane_y = lane_base + 22 * lane_i
                lane_i += 1
                out_x = c["x"] - 16
                routes[edge] = ("lane", [(c["x"], cy), (out_x, cy), (out_x, lane_y),
                                         (ch, lane_y), (ch, py), (p["x"], py)])
        return routes

    def _canvas(self) -> tuple[int, int]:
        right = max(t["x"] + t["w"] for t in self.pos.values())
        bottom = self._content_bottom()
        for _kind, pts in self.routes.values():
            bottom = max(bottom, max(y for _x, y in pts))
        return right + 40, bottom + 150

    def row_label(self, flag: str, col: str, typ: str) -> str:
        prefix = f"{flag} " if flag else ""
        return f"{prefix}{col} : {typ}" if self.s["types"] else f"{prefix}{col}"


# ---------------------------------------------------------------------------
# 4. draw.io 출력
# ---------------------------------------------------------------------------

SWIMLANE = (
    "swimlane;fontStyle=1;childLayout=stackLayout;horizontal=1;startSize={h};"
    "horizontalStack=0;resizeParent=0;resizeParentMax=0;html=1;whiteSpace=wrap;"
    "fillColor={fill};strokeColor={stroke};fontSize=12;align=center;collapsible=0;marginBottom=0;"
)
ROW_STYLE = (
    "text;strokeColor=none;fillColor=none;align=left;verticalAlign=middle;"
    "spacingLeft=6;spacingRight=6;overflow=hidden;rotatable=0;points=[[0,0.5],[1,0.5]];"
    "portConstraint=eastwest;whiteSpace=nowrap;html=1;fontSize=10;{extra}"
)
EDGE_STYLE = (
    "edgeStyle=orthogonalEdgeStyle;rounded=0;html=1;exitX={ex};exitY=0.5;exitDx=0;exitDy=0;"
    "entryX={nx};entryY=0.5;entryDx=0;entryDy=0;strokeColor={color};strokeWidth=1.4;"
    "endArrow=ERone;endFill=0;startArrow={start};startFill=0;fontSize=10;labelBackgroundColor=#ffffff;"
)


def write_drawio(dg: Diagram, path: Path) -> None:
    s = dg.s
    cells: list[str] = []
    for name, t in dg.pos.items():
        fill, stroke = GROUP_COLORS[TABLES[name]["group"]]
        style = SWIMLANE.format(h=s["header_h"], fill=fill, stroke=stroke)
        cells.append(
            f'        <mxCell id="{name}" value="{name}" style="{html.escape(style, quote=True)}" '
            f'vertex="1" parent="1">\n'
            f'          <mxGeometry x="{t["x"]}" y="{t["y"]}" width="{t["w"]}" height="{t["h"]}" as="geometry"/>\n'
            f"        </mxCell>"
        )
        for ri, (flag, col, typ) in enumerate(TABLES[name]["cols"]):
            extra = "fontStyle=1;" if flag in ("PK", "PF") else ""
            cells.append(
                f'        <mxCell id="{name}.{col}" value="{html.escape(dg.row_label(flag, col, typ))}" '
                f'style="{html.escape(ROW_STYLE.format(extra=extra), quote=True)}" vertex="1" parent="{name}">\n'
                f'          <mxGeometry y="{s["header_h"] + s["row_h"] * ri}" width="{t["w"]}" '
                f'height="{s["row_h"]}" as="geometry"/>\n'
                f"        </mxCell>"
            )

    for i, edge in enumerate(EDGES):
        child, ccol, parent, pcol, label = edge
        kind, points = dg.routes[edge]
        c, p = dg.pos[child], dg.pos[parent]
        style = EDGE_STYLE.format(
            ex=1 if points[0][0] > c["x"] else 0,
            nx=0 if points[-1][0] == p["x"] else 1,
            color="#9673a6" if kind == "lane" else "#4d4d4d",
            start="ERone" if is_one_to_one(edge) else "ERmany",
        )
        waypoints = "".join(f'            <mxPoint x="{x}" y="{y}"/>\n' for x, y in points[1:-1])
        cells.append(
            f'        <mxCell id="e{i}" value="{html.escape(label)}" '
            f'style="{html.escape(style, quote=True)}" edge="1" parent="1" '
            f'source="{child}.{ccol}" target="{parent}.{pcol}">\n'
            f'          <mxGeometry relative="1" as="geometry">\n'
            f'            <Array as="points">\n{waypoints}            </Array>\n'
            f"          </mxGeometry>\n"
            f"        </mxCell>"
        )

    legend_y = dg.h - 125
    cells.append(
        f'        <mxCell id="legend" value="범례" style="rounded=0;whiteSpace=wrap;html=1;'
        f'verticalAlign=top;align=left;spacingLeft=8;spacingTop=4;fillColor=none;strokeColor=#b3b3b3;'
        f'dashed=1;fontSize=11;fontStyle=1" vertex="1" parent="1">\n'
        f'          <mxGeometry x="{ORIGIN_X}" y="{legend_y}" width="{len(LEGEND) * 215 + 20}" height="66" as="geometry"/>\n'
        f"        </mxCell>"
    )
    for i, (group, text) in enumerate(LEGEND):
        fill, stroke = GROUP_COLORS[group]
        cells.append(
            f'        <mxCell id="lg{i}" value="{html.escape(text)}" style="rounded=0;whiteSpace=wrap;'
            f'html=1;fillColor={fill};strokeColor={stroke};fontSize=10;" vertex="1" parent="1">\n'
            f'          <mxGeometry x="{ORIGIN_X + 18 + i * 215}" y="{legend_y + 26}" width="195" height="26" as="geometry"/>\n'
            f"        </mxCell>"
        )

    body = "\n".join(cells)
    path.write_text(
        '<mxfile host="erd_gen.py" type="device">\n'
        '  <diagram name="ERD V7" id="erd-v7">\n'
        f'    <mxGraphModel dx="{dg.w}" dy="{dg.h}" grid="1" gridSize="10" guides="1" tooltips="1" '
        'connect="1" arrows="1" fold="1" page="1" pageScale="1" pageWidth="1169" pageHeight="826" '
        'math="0" shadow="0">\n'
        "      <root>\n"
        '        <mxCell id="0"/>\n'
        '        <mxCell id="1" parent="0"/>\n'
        f"{body}\n"
        "      </root>\n"
        "    </mxGraphModel>\n"
        "  </diagram>\n"
        "</mxfile>\n",
        encoding="utf-8",
    )


# ---------------------------------------------------------------------------
# 5. PNG 출력
# ---------------------------------------------------------------------------

SCALE = 2
ORIGIN_X = 80  # 왼쪽 여백. 같은 열 안의 관계선이 돌아 나가는 채널로 쓴다
FONT_DIR = Path("C:/Windows/Fonts")


def load_font(size: int, bold: bool = False) -> ImageFont.FreeTypeFont:
    for candidate in (("malgunbd.ttf" if bold else "malgun.ttf"), "arial.ttf"):
        p = FONT_DIR / candidate
        if p.exists():
            return ImageFont.truetype(str(p), size * SCALE)
    return ImageFont.load_default()


def write_png(dg: Diagram, path: Path, title: str) -> None:
    s, fs = dg.s, dg.s["fonts"]
    img = Image.new("RGB", (dg.w * SCALE, dg.h * SCALE), "white")
    d = ImageDraw.Draw(img)
    f_head, f_row = load_font(fs["head"], True), load_font(fs["row"])
    f_row_b, f_label = load_font(fs["row"], True), load_font(fs["label"])
    f_legend, f_title = load_font(fs["legend"]), load_font(fs["title"], True)

    def sc(v: float) -> int:
        return int(round(v * SCALE))

    for edge in EDGES:  # 관계선을 먼저 그려 박스가 위에 오게 한다
        kind, pts = dg.routes[edge]
        color = "#8a6fa8" if kind == "lane" else "#666666"
        points = [(sc(x), sc(y)) for x, y in pts]
        d.line(points, fill=color, width=max(1, SCALE))
        x0, y0 = points[0]
        dx = 1 if points[1][0] > x0 else -1
        if is_one_to_one(edge):  # 1:1 은 까마귀발 대신 세로줄 하나
            d.line([(x0, y0), (x0 + dx * 8 * SCALE, y0)], fill=color, width=max(1, SCALE))
            d.line([(x0 + dx * 6 * SCALE, y0 - 4 * SCALE), (x0 + dx * 6 * SCALE, y0 + 4 * SCALE)],
                   fill=color, width=max(1, SCALE))
        else:
            for off in (-4 * SCALE, 0, 4 * SCALE):
                d.line([(x0, y0), (x0 + dx * 7 * SCALE, y0 + off)], fill=color, width=max(1, SCALE))
        if edge[4]:
            d.text((points[1][0] + dx * 8 * SCALE, points[1][1] - 10 * SCALE), edge[4],
                   font=f_label, fill="#8a6fa8")

    for name, t in dg.pos.items():
        fill, stroke = GROUP_COLORS[TABLES[name]["group"]]
        x, y, bw, bh = t["x"], t["y"], t["w"], t["h"]
        d.rectangle([sc(x), sc(y), sc(x + bw), sc(y + bh)], fill="white", outline=stroke, width=max(1, SCALE))
        d.rectangle([sc(x), sc(y), sc(x + bw), sc(y + s["header_h"])], fill=fill, outline=stroke,
                    width=max(1, SCALE))
        d.text((sc(x + bw / 2), sc(y + s["header_h"] / 2)), name, font=f_head, fill="#1a1a1a", anchor="mm")
        for ri, (flag, col, typ) in enumerate(TABLES[name]["cols"]):
            ry = y + s["header_h"] + s["row_h"] * ri
            font = f_row_b if flag in ("PK", "PF") else f_row
            d.text((sc(x + 5), sc(ry + s["row_h"] / 2)), dg.row_label(flag, col, typ),
                   font=font, fill="#333333", anchor="lm")
            if ri:
                d.line([(sc(x), sc(ry)), (sc(x + bw), sc(ry))], fill="#e0e0e0", width=1)

    d.text((sc(ORIGIN_X), sc(dg.h - 142)), title, font=f_title, fill="#1a1a1a")
    step = int(dg.w / 4.2)
    lx, ly = ORIGIN_X, dg.h - 112
    for group, text in LEGEND:
        fill, stroke = GROUP_COLORS[group]
        d.rectangle([sc(lx), sc(ly), sc(lx + 16), sc(ly + 13)], fill=fill, outline=stroke, width=max(1, SCALE))
        d.text((sc(lx + 22), sc(ly + 6)), text, font=f_legend, fill="#333333", anchor="lm")
        lx += step
        if lx > dg.w - step:
            lx, ly = ORIGIN_X, ly + 24
    d.text((sc(ORIGIN_X), sc(ly + 32)),
           "PK 기본키 · FK 외래키 · PF 기본키 겸 외래키 · UK 고유키   |   까마귀발 = N 쪽, 세로줄 = 1 쪽   |   "
           "보라색 선 = builds 의 복합 외래키 (스펙 복사 + CHECK)",
           font=f_legend, fill="#666666")
    img.save(path, "PNG", optimize=True)


def main() -> None:
    OUT_DIR.mkdir(parents=True, exist_ok=True)
    title = "V7 물리 ERD (MySQL 8.4 / InnoDB / utf8mb4)"

    full = Diagram("full")
    write_drawio(full, DRAWIO_PATH)
    write_png(full, PNG_PATH, title)

    report = Diagram("report")
    write_png(report, REPORT_PNG_PATH, title)

    print(f"테이블 {len(TABLES)}개 · 관계 {len(EDGES)}개")
    for label, dg, p in (("full  ", full, PNG_PATH), ("report", report, REPORT_PNG_PATH)):
        pt = dg.s["fonts"]["row"] / dg.w * 6.69 * 72
        print(f"{label}: {dg.w}x{dg.h}, 폭 6.69in 로 넣으면 본문 글자 {pt:.1f}pt, {p.stat().st_size // 1024} KB")
    print(f"drawio: {DRAWIO_PATH}")


if __name__ == "__main__":
    main()
