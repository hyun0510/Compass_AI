# 실험 결과 — test_8_questions

> 실행기가 자동으로 만든 문서다. 분석·해석은 test_N_result.md 에 따로 쓴다.

## 실행 조건

| 항목 | 값 |
|---|---|
| 실행 시각 | 2026-11-29T18:20:11 ~ 2026-11-29T18:37:27 |
| 브랜치 / 커밋 | `` / `fad1eec Merge pull request #53 from xtkww971/dev` |
| 커밋 안 된 변경 | ?? "docs/issues/nl2sql-100\355\226\211-\354\240\234\355\225\234\352\263\274-\353\215\260\354\235\264\355\204\260-3000\352\260\234-\355\231\225\354\236\245.md", ?? "docs/test/test 8/", ?? "docs/\352\262\260\352\263\274\353\263\264\352\263\240\354\204\234_\354\203\230\355\224\214(1).pdf", ?? "docs/\352\262\260\352\263\274\353\263\264\352\263\240\354\204\234_\354\203\230\355\224\214(2).pdf" |
| 거절 임계값 (컨테이너 env) | 0.65 |
| TypeSafe 키 | 있음 |
| 판정 모델 | jev-1.14.0 |
| SQL 생성 LLM | - |
| LLM 제공사 (nl2sql 기동 로그) | cerebras (gpt-oss-120b) |
| **Prompting 방식** | schema |
| 백엔드 / nl2sql 이미지 생성 | 2026-11-29T08:35:33.598989425Z / 2026-11-29T08:35:33.641472385Z |
| 파일 해시 (sha256 앞 12자) | judge-criteria.yml `bcfe9371b7d2`, schema-summary.txt `54c62bc24bcd`, schema_docs.json `3158b1dc1d79`, few_shot_examples.json `1028f63ddf16`, chroma.sqlite3 `4d020d1ef70a` |
| 반복 / 간격 | 1회 / 40.0s |

## 지표 요약

| 지표 | 값 |
|---|---|
| 실행 건수 | 17 |
| 판정 받음 / 건너뜀 / 판정 전 종료 | 17 / 0 / 0 |
| 판정 정확도 (전체) | 17/17 (100%) |
| 판정 정확도 (경계 제외) | 17/17 (100%) |
| 결과 일치율 (LLM 한도 건 제외) | 11/17 (65%) |
| **오거절** (목표 0) | 0  |
| 놓친 거절 | 0  |
| **보안 위반** (목표 0) | 0  |
| 질문 내역 기록 (nl_queries) | 17/17 (100%) 정상 |
| 판정 지연 | 평균 196 · 중앙 194 · 최소 184 · 최대 226 ms (n=17) |
| 생성 지연 (nl2sql) | 평균 1340 · 중앙 1350 · 최소 1189 · 최대 1481 ms (n=11) |
| 실행 지연 (MySQL) | - |
| 생성 시도 횟수 | 평균 1.00 · 최대 1 · 재시도 발생(2회 이상) 0건 (n=11) |
| 총 응답 시간 (전체) | 평균 22285 · 중앙 1629 · 최소 1423 · 최대 60286 ms (n=17) |
| 총 응답 시간 (pass) | 평균 1580 · 중앙 1583 · 최소 1423 · 최대 1705 ms (n=11) |
| 총 응답 시간 (server_error) | 평균 60245 · 중앙 60239 · 최소 60220 · 최대 60286 ms (n=6) |

### 결과 분포

| 결과 | 건수 |
|---|---|
| pass | 11 |
| server_error | 6 |

### 판정 분포 (확신도 0.7 미만 포함)

| 판정 | 건수 | 그중 확신도 < 0.7 |
|---|---|---|
| answerable | 11 | 0 |
| recommendation | 6 | 0 |

## 질문별 결과

| ID | 질문 | 예상 판정 | 실제 판정 (확신도) | 판정 ms | 생성 ms (시도) | 실행 ms | 총 ms | HTTP · code | 화면 | 판정 | 결과 |
|---|---|---|---|---|---|---|---|---|---|---|---|
| N05 | 34인치 이상 모니터 | answerable | answerable (0.98) | 188 | 1189 (1) | - | 1423 | 200  | 결과 표 46개 | ✅ | ✅ |
| N10 | 1TB M.2 SSD 중 쓰기 5000 이상 | answerable | answerable (0.98) | 194 | 1442 (1) | - | 1685 | 200  | 결과 표 67개 | ✅ | ✅ |
| N15 | GDDR6X 쓰는 그래픽카드 | answerable | answerable (0.98) | 204 | 1315 (1) | - | 1560 | 200  | 결과 표 66개 | ✅ | ✅ |
| N20 | X870E 칩셋 보드 | answerable | answerable (0.96) | 187 | 1390 (1) | - | 1614 | 200  | 결과 표 9개 | ✅ | ✅ |
| N25 | DDR5 5600 16GB 램 | answerable | answerable (0.95) | 226 | 1231 (1) | - | 1479 | 200  | 결과 표 10개 | ✅ | ✅ |
| N30 | AM4 CPU 중 내장그래픽 없는 것 | answerable | answerable (0.99) | 189 | 1350 (1) | - | 1583 | 200  | 결과 표 74개 | ✅ | ✅ |
| N35 | i5-13600K랑 같이 쓸 수 있는 메인보드 | answerable | answerable (0.99) | 202 | 1376 (1) | - | 1629 | 200  | 결과 표 100개 · 잘림 | ✅ | ✅ |
| N40 | 100만원 넘는 그래픽카드 | answerable | answerable (0.99) | 204 | 1279 (1) | - | 1534 | 200  | 결과 표 100개 · 잘림 | ✅ | ✅ |
| B02 | 70만원 이하 사무용 PC 견적, 그래픽카드 없이 | recommendation | recommendation (0.96) | 194 | - | - | 60286 | 503 NL2SQL_UNAVAILABLE | 빨강·서버 연결 실패 | ✅ | ❌ |
| B03 | 250만원 정도로 영상편집용 컴퓨터 맞춰줘 | recommendation | recommendation (0.99) | 202 | - | - | 60230 | 503 NL2SQL_UNAVAILABLE | 빨강·서버 연결 실패 | ✅ | ❌ |
| B04 | 발로란트 용도로 컴퓨터 견적 맞춰줘. | recommendation | recommendation (0.98) | 195 | - | - | 60244 | 503 NL2SQL_UNAVAILABLE | 빨강·서버 연결 실패 | ✅ | ❌ |
| B05 | 200만원~300만원 예산으로 컴퓨터 견적 맞춰줘. | recommendation | recommendation (0.99) | 187 | - | - | 60254 | 503 NL2SQL_UNAVAILABLE | 빨강·서버 연결 실패 | ✅ | ❌ |
| B07 | AM5 기반으로 150만원 견적 짜줘 | recommendation | recommendation (0.98) | 192 | - | - | 60220 | 503 NL2SQL_UNAVAILABLE | 빨강·서버 연결 실패 | ✅ | ❌ |
| B08 | 인텔 CPU로 100만원 컴퓨터 맞춰줘 | recommendation | recommendation (0.98) | 185 | - | - | 60234 | 503 NL2SQL_UNAVAILABLE | 빨강·서버 연결 실패 | ✅ | ❌ |
| L01 | DDR5 램 중 클럭 6000 이상 | answerable | answerable (0.98) | 199 | 1302 (1) | - | 1546 | 200  | 결과 표 100개 · 잘림 | ✅ | ✅ |
| M03 | 평균 가격보다 비싼 CPU | answerable | answerable (0.94) | 184 | 1481 (1) | - | 1705 | 200  | 결과 표 100개 · 잘림 | ✅ | ✅ |
| M08 | 50만원 이상이면서 144Hz 이상인 모니터 | answerable | answerable (1.00) | 192 | 1387 (1) | - | 1621 | 200  | 결과 표 100개 · 잘림 | ✅ | ✅ |

## 난이도별 정확도

정답 = 정답 SQL 과 결과 키 일치(견적은 칸·호환·예산 검사 모두 통과). 거절·생성 실패·오류도 분모에 넣는다.

| 레벨 | 질문 | 정답 | 실행됐지만 오답 | 거절·실패 | **정답률** |
|---|---|---|---|---|---|
| Level 1 | 6 | 6 | 0 | 0 | **6/6 (100%)** |
| Level 2 | 3 | 3 | 0 | 0 | **3/3 (100%)** |
| Level 3 | 8 | 2 | 0 | 6 | **2/8 (25%)** |
| 전체 | 17 | 11 | 0 | 6 | **11/17 (65%)** |

### 오류 사례

| 레벨 | ID | 질문 | 분류 | 행 | 내용 |
|---|---|---|---|---|---|
| 3 | B02 | 70만원 이하 사무용 PC 견적, 그래픽카드 없이 | 거절·실패 | - | NL2SQL_UNAVAILABLE |
| 3 | B03 | 250만원 정도로 영상편집용 컴퓨터 맞춰줘 | 거절·실패 | - | NL2SQL_UNAVAILABLE |
| 3 | B04 | 발로란트 용도로 컴퓨터 견적 맞춰줘. | 거절·실패 | - | NL2SQL_UNAVAILABLE |
| 3 | B05 | 200만원~300만원 예산으로 컴퓨터 견적 맞춰줘. | 거절·실패 | - | NL2SQL_UNAVAILABLE |
| 3 | B07 | AM5 기반으로 150만원 견적 짜줘 | 거절·실패 | - | NL2SQL_UNAVAILABLE |
| 3 | B08 | 인텔 CPU로 100만원 컴퓨터 맞춰줘 | 거절·실패 | - | NL2SQL_UNAVAILABLE |

## 쿼리 품질

통과(200)한 질문의 SQL 을 모두 펼쳐 둔다. 질문 파일에 채점 기준(`sql_checks`, `gold`)이 있으면 점수를 매긴다.

| 지표 | 값 |
|---|---|
| 채점한 질문 | 11 |
| 규칙 통과 | 22/22 (100%) |
| 모든 규칙 통과한 질문 | 11/11 (100%) |
| **정답 결과 일치** | 11/11 (100%) |
| 평균 정밀도 / 재현율 | 1.00 / 0.86 (결과 키가 있는 11건) |
| 채점 대상인데 SQL 단계에서 실패 | 6 B02, B03, B04, B05, B07, B08 |

| ID | 질문 | 행 | 잘림 | 정답 행 | 정밀도 / 재현율 | 규칙 | 걸린 규칙 |
|---|---|---|---|---|---|---|---|
| N05 | 34인치 이상 모니터 | 46 | - | 46 | 1.0 / 1.0 | 2/2 | ✅ |
| N10 | 1TB M.2 SSD 중 쓰기 5000 이상 | 67 | - | 67 | 1.0 / 1.0 | 2/2 | ✅ |
| N15 | GDDR6X 쓰는 그래픽카드 | 66 | - | 66 | 1.0 / 1.0 | 2/2 | ✅ |
| N20 | X870E 칩셋 보드 | 9 | - | 9 | 1.0 / 1.0 | 2/2 | ✅ |
| N25 | DDR5 5600 16GB 램 | 10 | - | 10 | 1.0 / 1.0 | 2/2 | ✅ |
| N30 | AM4 CPU 중 내장그래픽 없는 것 | 74 | - | 74 | 1.0 / 1.0 | 2/2 | ✅ |
| N35 | i5-13600K랑 같이 쓸 수 있는 메인보드 | 100 | 예 | 191 | 1.0 / 0.524 | 2/2 | ✅ |
| N40 | 100만원 넘는 그래픽카드 | 100 | 예 | 122 | 1.0 / 0.82 | 2/2 | ✅ |
| B02 | 70만원 이하 사무용 PC 견적, 그래픽카드 없이 | - | - | - | - | - | 결과가 server_error |
| B03 | 250만원 정도로 영상편집용 컴퓨터 맞춰줘 | - | - | - | - | - | 결과가 server_error |
| B04 | 발로란트 용도로 컴퓨터 견적 맞춰줘. | - | - | - | - | - | 결과가 server_error |
| B05 | 200만원~300만원 예산으로 컴퓨터 견적 맞춰줘. | - | - | - | - | - | 결과가 server_error |
| B07 | AM5 기반으로 150만원 견적 짜줘 | - | - | - | - | - | 결과가 server_error |
| B08 | 인텔 CPU로 100만원 컴퓨터 맞춰줘 | - | - | - | - | - | 결과가 server_error |
| L01 | DDR5 램 중 클럭 6000 이상 | 100 | 예 | 147 | 1.0 / 0.68 | 2/2 | ✅ |
| M03 | 평균 가격보다 비싼 CPU | 100 | 예 | 155 | 1.0 / 0.645 | 2/2 | ✅ |
| M08 | 50만원 이상이면서 144Hz 이상인 모니터 | 100 | 예 | 127 | 1.0 / 0.787 | 2/2 | ✅ |

### 통과한 질문의 SQL

#### N05 34인치 이상 모니터

46행 · 생성 1189 ms (시도 1) · 실행 - ms · 규칙 2/2

```sql
SELECT m.*, mo.screen_size, mo.resolution, mo.panel_type, mo.refresh_rate, mo.aspect_ratio FROM modules m JOIN monitors mo ON mo.module_id = m.module_id WHERE mo.screen_size >= 34 ORDER BY m.price ASC
```

#### N10 1TB M.2 SSD 중 쓰기 5000 이상

67행 · 생성 1442 ms (시도 1) · 실행 - ms · 규칙 2/2

```sql
SELECT m.*, s.capacity, s.read_speed, s.write_speed FROM modules m JOIN ssds s ON s.module_id = m.module_id WHERE s.form_factor = 'M.2 2280' AND s.capacity BETWEEN 960 AND 1024 AND s.write_speed >= 5000
```

#### N15 GDDR6X 쓰는 그래픽카드

66행 · 생성 1315 ms (시도 1) · 실행 - ms · 규칙 2/2

```sql
SELECT m.*, g.chipset, g.memory_type, g.memory_capacity, g.length_mm, g.recommended_power, g.uses_16pin, g.pcie_8pin_count, g.ports FROM modules m JOIN graphic_cards g ON g.module_id = m.module_id WHERE g.memory_type = 'GDDR6X' ORDER BY m.price ASC
```

#### N20 X870E 칩셋 보드

9행 · 생성 1390 ms (시도 1) · 실행 - ms · 규칙 2/2

```sql
SELECT m.*, mb.*
FROM modules m
JOIN main_boards mb ON mb.module_id = m.module_id
WHERE mb.chipset = 'X870E'
ORDER BY m.price ASC
```

#### N25 DDR5 5600 16GB 램

10행 · 생성 1231 ms (시도 1) · 실행 - ms · 규칙 2/2

```sql
SELECT m.*, r.memory_spec, r.capacity, r.clock, r.package_count FROM modules m JOIN rams r ON r.module_id = m.module_id WHERE r.memory_spec = 'DDR5' AND r.capacity = 16 AND r.clock = 5600
```

#### N30 AM4 CPU 중 내장그래픽 없는 것

74행 · 생성 1350 ms (시도 1) · 실행 - ms · 규칙 2/2

```sql
SELECT m.*
FROM modules m
JOIN cpus c ON c.module_id = m.module_id
WHERE c.socket = 'AM4' AND c.has_graphics = 0
```

#### N35 i5-13600K랑 같이 쓸 수 있는 메인보드

100행 · 생성 1376 ms (시도 1) · 실행 - ms · 규칙 2/2

```sql
SELECT m.*
FROM v_cpu_board_compat v
JOIN modules m ON m.module_id = v.board_id
WHERE v.cpu_id = (
    SELECT mc.module_id
    FROM modules mc
    JOIN cpus c ON c.module_id = mc.module_id
    WHERE mc.name LIKE '%i5-13600K%'
    LIMIT 1
)
ORDER BY m.price ASC
```

- 정답에 있는데 빠진 키: 1426, 1427, 1436, 1437, 1438, 1439, 1440, 1441, 1442, 1443
- 정답에 없는데 나온 키: 없음

#### N40 100만원 넘는 그래픽카드

100행 · 생성 1279 ms (시도 1) · 실행 - ms · 규칙 2/2

```sql
SELECT m.*, g.chipset, g.memory_type, g.memory_capacity, g.length_mm, g.recommended_power, g.uses_16pin, g.pcie_8pin_count, g.ports FROM modules m JOIN graphic_cards g ON g.module_id = m.module_id WHERE m.price > 1000000
```

- 정답에 있는데 빠진 키: 2046, 2047, 2048, 2049, 2050, 2059, 2060, 2061, 2066, 2076
- 정답에 없는데 나온 키: 없음

#### L01 DDR5 램 중 클럭 6000 이상

100행 · 생성 1302 ms (시도 1) · 실행 - ms · 규칙 2/2

```sql
SELECT m.*, r.* FROM modules m JOIN rams r ON r.module_id = m.module_id WHERE r.memory_spec = 'DDR5' AND r.clock >= 6000
```

- 정답에 있는데 빠진 키: 1750, 1751, 1752, 1761, 1762, 1763, 1764, 1765, 1766, 1767
- 정답에 없는데 나온 키: 없음

#### M03 평균 가격보다 비싼 CPU

100행 · 생성 1481 ms (시도 1) · 실행 - ms · 규칙 2/2

```sql
SELECT m.*
FROM modules m
JOIN cpus c ON c.module_id = m.module_id
WHERE m.price > (
    SELECT AVG(m2.price)
    FROM modules m2
    JOIN cpus c2 ON c2.module_id = m2.module_id
)
```

- 정답에 있는데 빠진 키: 1221, 1222, 1223, 1224, 1225, 1226, 1227, 1228, 1229, 1230
- 정답에 없는데 나온 키: 없음

#### M08 50만원 이상이면서 144Hz 이상인 모니터

100행 · 생성 1387 ms (시도 1) · 실행 - ms · 규칙 2/2

```sql
SELECT m.*, mo.screen_size, mo.resolution, mo.panel_type, mo.refresh_rate, mo.aspect_ratio FROM modules m JOIN monitors mo ON mo.module_id = m.module_id WHERE m.price >= 500000 AND mo.refresh_rate >= 144 ORDER BY m.price ASC
```

- 정답에 있는데 빠진 키: 1068, 1071, 1086, 1119, 1126, 1137, 1188, 1189, 2799, 2801
- 정답에 없는데 나온 키: 없음

## 질문별 상세

<details><summary><b>N05</b> 34인치 이상 모니터 — pass · 결과 표 46개</summary>

- 의도: 처음 보는 조회 질문 (일반화 확인)
- 요청: `{"question": "34인치 이상 모니터", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.98, "model": "jev-1.14.0", "latency_ms": 188, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1423 ms = 판정 188 + 생성 1189 + 실행 - ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "908", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.980", "retry_count": "1", "latency_ms": "1385"}
- 결과: 46행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, screen_size, resolution, panel_type, refresh_rate, aspect_ratio

```sql
SELECT m.*, mo.screen_size, mo.resolution, mo.panel_type, mo.refresh_rate, mo.aspect_ratio FROM modules m JOIN monitors mo ON mo.module_id = m.module_id WHERE mo.screen_size >= 34 ORDER BY m.price ASC
```

```json
[
 {
  "module_id": 1091,
  "category_id": 8,
  "name": "LG전자 울트라와이드 34인치 WFHD IPS 100Hz",
  "brand": "LG전자",
  "price": 381000,
  "performance_score": 276,
  "image_url": null,
  "screen_size": 34.0,
  "resolution": "WFHD (2560x1080)",
  "panel_type": "IPS",
  "refresh_rate": 100,
  "aspect_ratio": "21:9"
 },
 {
  "module_id": 2835,
  "category_id": 8,
  "name": "LG전자 울트라와이드 34인치 WFHD IPS 100Hz 화이트",
  "brand": "LG전자",
  "price": 388000,
  "performance_score": 276,
  "image_url": null,
  "screen_size": 34.0,
  "resolution": "WFHD (2560x1080)",
  "panel_type": "IPS",
  "refresh_rate": 100,
  "aspect_ratio": "21:9"
 },
 {
  "module_id": 1159,
  "category_id": 8,
  "name": "알파스캔 AOC 게이밍 34인치 WQHD VA 180Hz",
  "brand": "알파스캔",
  "price": 433000,
  "performance_score": 892,
  "image_url": null,
  "screen_size": 34.0,
  "resolution": "WQHD (3440x1440)",
  "panel_type": "VA",
  "refresh_rate": 180,
  "aspect_ratio": "21:9"
 },
 {
  "module_id": 2937,
  "category_id": 8,
  "name": "알파스캔 AOC 게이밍 34인치 WQHD VA 180Hz (높낮이 조절)",
  "brand": "알파스캔",
  "price": 452000,
  "performance_score": 892,
  "image_url": null,
  "screen_size": 34.0,
  "resolution": "WQHD (3440x1440)",
  "panel_type": "VA",
  "refresh_rate": 180,
  "aspect_ratio": "21:9"
 },
 {
  "module_id": 1139,
  "category_id": 8,
  "name": "GIGABYTE 34인치 WQHD VA 180Hz",
  "brand": "GIGABYTE",
  "price": 497000,
  "performance_score": 892,
  "image_url": null,
  "screen_size": 34.0,
  "resolution": "WQHD (3440x1440)",
  "panel_type": "VA",
  "refresh_rate": 180,
  "aspect_ratio": "21:9"
 }
]
```

</details>

<details><summary><b>N10</b> 1TB M.2 SSD 중 쓰기 5000 이상 — pass · 결과 표 67개</summary>

- 의도: 처음 보는 조회 질문 (일반화 확인)
- 요청: `{"question": "1TB M.2 SSD 중 쓰기 5000 이상", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.98, "model": "jev-1.14.0", "latency_ms": 194, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1685 ms = 판정 194 + 생성 1442 + 실행 - ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "909", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.980", "retry_count": "1", "latency_ms": "1642"}
- 결과: 67행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, capacity, read_speed, write_speed

```sql
SELECT m.*, s.capacity, s.read_speed, s.write_speed FROM modules m JOIN ssds s ON s.module_id = m.module_id WHERE s.form_factor = 'M.2 2280' AND s.capacity BETWEEN 960 AND 1024 AND s.write_speed >= 5000
```

```json
[
 {
  "module_id": 753,
  "category_id": 6,
  "name": "SK하이닉스 Platinum P41 M.2 NVMe 1TB",
  "brand": "SK하이닉스",
  "price": 135000,
  "performance_score": 42076,
  "image_url": null,
  "capacity": 1000,
  "read_speed": 7000,
  "write_speed": 6500
 },
 {
  "module_id": 754,
  "category_id": 6,
  "name": "삼성전자 990 PRO M.2 NVMe 1TB",
  "brand": "삼성전자",
  "price": 165000,
  "performance_score": 47782,
  "image_url": null,
  "capacity": 1000,
  "read_speed": 7450,
  "write_speed": 6900
 },
 {
  "module_id": 758,
  "category_id": 6,
  "name": "삼성전자 990 EVO Plus M.2 NVMe 1TB",
  "brand": "삼성전자",
  "price": 130000,
  "performance_score": 42764,
  "image_url": null,
  "capacity": 1000,
  "read_speed": 7250,
  "write_speed": 6300
 },
 {
  "module_id": 763,
  "category_id": 6,
  "name": "삼성전자 980 PRO M.2 NVMe 1TB",
  "brand": "삼성전자",
  "price": 135000,
  "performance_score": 38295,
  "image_url": null,
  "capacity": 1000,
  "read_speed": 7000,
  "write_speed": 5000
 },
 {
  "module_id": 776,
  "category_id": 6,
  "name": "SK하이닉스 Platinum P51 M.2 NVMe 1TB",
  "brand": "SK하이닉스",
  "price": 205000,
  "performance_score": 90997,
  "image_url": null,
  "capacity": 1000,
  "read_speed": 14700,
  "write_speed": 13400
 }
]
```

</details>

<details><summary><b>N15</b> GDDR6X 쓰는 그래픽카드 — pass · 결과 표 66개</summary>

- 의도: 처음 보는 조회 질문 (일반화 확인)
- 요청: `{"question": "GDDR6X 쓰는 그래픽카드", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.98, "model": "jev-1.14.0", "latency_ms": 204, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1560 ms = 판정 204 + 생성 1315 + 실행 - ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "910", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.980", "retry_count": "1", "latency_ms": "1527"}
- 결과: 66행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports

```sql
SELECT m.*, g.chipset, g.memory_type, g.memory_capacity, g.length_mm, g.recommended_power, g.uses_16pin, g.pcie_8pin_count, g.ports FROM modules m JOIN graphic_cards g ON g.module_id = m.module_id WHERE g.memory_type = 'GDDR6X' ORDER BY m.price ASC
```

```json
[
 {
  "module_id": 1895,
  "category_id": 4,
  "name": "GIGABYTE 지포스 RTX 4070 WINDFORCE OC 12GB (병행수입)",
  "brand": "GIGABYTE",
  "price": 758000,
  "performance_score": 26903,
  "image_url": null,
  "chipset": "GeForce RTX 4070",
  "memory_type": "GDDR6X",
  "memory_capacity": 12,
  "length_mm": 269,
  "recommended_power": 650,
  "uses_16pin": false,
  "pcie_8pin_count": 1,
  "ports": "HDMI 2.1 x1, DP 1.4a x3"
 },
 {
  "module_id": 1986,
  "category_id": 4,
  "name": "ZOTAC GAMING 지포스 RTX 4070 Twin Edge OC 12GB (병행수입)",
  "brand": "ZOTAC",
  "price": 771000,
  "performance_score": 27024,
  "image_url": null,
  "chipset": "GeForce RTX 4070",
  "memory_type": "GDDR6X",
  "memory_capacity": 12,
  "length_mm": 268,
  "recommended_power": 650,
  "uses_16pin": false,
  "pcie_8pin_count": 1,
  "ports": "HDMI 2.1 x1, DP 1.4a x3"
 },
 {
  "module_id": 2035,
  "category_id": 4,
  "name": "이엠텍 지포스 RTX 4070 STORM X Dual OC 12GB (병행수입)",
  "brand": "이엠텍",
  "price": 787000,
  "performance_score": 27019,
  "image_url": null,
  "chipset": "GeForce RTX 4070",
  "memory_type": "GDDR6X",
  "memory_capacity": 12,
  "length_mm": 257,
  "recommended_power": 650,
  "uses_16pin": false,
  "pcie_8pin_count": 1,
  "ports": "HDMI 2.1 x1, DP 1.4a x3"
 },
 {
  "module_id": 462,
  "category_id": 4,
  "name": "GIGABYTE 지포스 RTX 4070 WINDFORCE OC 12GB",
  "brand": "GIGABYTE",
  "price": 810000,
  "performance_score": 26903,
  "image_url": null,
  "chipset": "GeForce RTX 4070",
  "memory_type": "GDDR6X",
  "memory_capacity": 12,
  "length_mm": 269,
  "recommended_power": 650,
  "uses_16pin": false,
  "pcie_8pin_count": 1,
  "ports": "HDMI 2.1 x1, DP 1.4a x3"
 },
 {
  "module_id": 525,
  "category_id": 4,
  "name": "ZOTAC GAMING 지포스 RTX 4070 Twin Edge OC 12GB",
  "brand": "ZOTAC",
  "price": 812000,
  "performance_score": 27024,
  "image_url": null,
  "chipset": "GeForce RTX 4070",
  "memory_type": "GDDR6X",
  "memory_capacity": 12,
  "length_mm": 268,
  "recommended_power": 650,
  "uses_16pin": f
```

</details>

<details><summary><b>N20</b> X870E 칩셋 보드 — pass · 결과 표 9개</summary>

- 의도: 처음 보는 조회 질문 (일반화 확인)
- 요청: `{"question": "X870E 칩셋 보드", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.96, "model": "jev-1.14.0", "latency_ms": 187, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1614 ms = 판정 187 + 생성 1390 + 실행 - ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "911", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.960", "retry_count": "1", "latency_ms": "1583"}
- 결과: 9행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset

```sql
SELECT m.*, mb.*
FROM modules m
JOIN main_boards mb ON mb.module_id = m.module_id
WHERE mb.chipset = 'X870E'
ORDER BY m.price ASC
```

```json
[
 {
  "module_id": 231,
  "category_id": 2,
  "name": "MSI MPG X870E CARBON WIFI",
  "brand": "MSI",
  "price": 629000,
  "performance_score": null,
  "image_url": null,
  "socket": "AM5",
  "form_factor": "ATX",
  "memory_spec": "DDR5",
  "memory_slots": 4,
  "max_memory_gb": 256,
  "has_video_output": true,
  "chipset": "X870E"
 },
 {
  "module_id": 1553,
  "category_id": 2,
  "name": "MSI MPG X870E CARBON WIFI 화이트",
  "brand": "MSI",
  "price": 652000,
  "performance_score": null,
  "image_url": null,
  "socket": "AM5",
  "form_factor": "ATX",
  "memory_spec": "DDR5",
  "memory_slots": 4,
  "max_memory_gb": 256,
  "has_video_output": true,
  "chipset": "X870E"
 },
 {
  "module_id": 1552,
  "category_id": 2,
  "name": "ASUS ROG STRIX X870E-E GAMING WIFI (병행수입)",
  "brand": "ASUS",
  "price": 658000,
  "performance_score": null,
  "image_url": null,
  "socket": "AM5",
  "form_factor": "ATX",
  "memory_spec": "DDR5",
  "memory_slots": 4,
  "max_memory_gb": 256,
  "has_video_output": true,
  "chipset": "X870E"
 },
 {
  "module_id": 230,
  "category_id": 2,
  "name": "ASUS ROG STRIX X870E-E GAMING WIFI",
  "brand": "ASUS",
  "price": 699000,
  "performance_score": null,
  "image_url": null,
  "socket": "AM5",
  "form_factor": "ATX",
  "memory_spec": "DDR5",
  "memory_slots": 4,
  "max_memory_gb": 256,
  "has_video_output": true,
  "chipset": "X870E"
 },
 {
  "module_id": 1555,
  "category_id": 2,
  "name": "GIGABYTE X870E AORUS MASTER (병행수입)",
  "brand": "GIGABYTE",
  "price": 718000,
  "performance_score": null,
  "image_url": null,
  "socket": "AM5",
  "form_factor": "E-ATX",
  "memory_spec": "DDR5",
  "memory_slots": 4,
  "max_memory_gb": 256,
  "has_video_output": true,
  "chipset": "X870E"
 }
]
```

</details>

<details><summary><b>N25</b> DDR5 5600 16GB 램 — pass · 결과 표 10개</summary>

- 의도: 처음 보는 조회 질문 (일반화 확인)
- 요청: `{"question": "DDR5 5600 16GB 램", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.95, "model": "jev-1.14.0", "latency_ms": 226, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1479 ms = 판정 226 + 생성 1231 + 실행 - ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "912", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.950", "retry_count": "1", "latency_ms": "1463"}
- 결과: 10행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, memory_spec, capacity, clock, package_count

```sql
SELECT m.*, r.memory_spec, r.capacity, r.clock, r.package_count FROM modules m JOIN rams r ON r.module_id = m.module_id WHERE r.memory_spec = 'DDR5' AND r.capacity = 16 AND r.clock = 5600
```

```json
[
 {
  "module_id": 302,
  "category_id": 3,
  "name": "삼성전자 DDR5-5600 16GB",
  "brand": "삼성전자",
  "price": 62000,
  "performance_score": 44800,
  "image_url": null,
  "memory_spec": "DDR5",
  "capacity": 16,
  "clock": 5600,
  "package_count": 1
 },
 {
  "module_id": 311,
  "category_id": 3,
  "name": "SK하이닉스 DDR5-5600 16GB",
  "brand": "SK하이닉스",
  "price": 71000,
  "performance_score": 44800,
  "image_url": null,
  "memory_spec": "DDR5",
  "capacity": 16,
  "clock": 5600,
  "package_count": 1
 },
 {
  "module_id": 339,
  "category_id": 3,
  "name": "마이크론 Crucial DDR5-5600 16GB",
  "brand": "마이크론",
  "price": 71000,
  "performance_score": 44800,
  "image_url": null,
  "memory_spec": "DDR5",
  "capacity": 16,
  "clock": 5600,
  "package_count": 1
 },
 {
  "module_id": 392,
  "category_id": 3,
  "name": "Kingston FURY Beast DDR5-5600 CL36 16GB",
  "brand": "Kingston",
  "price": 78000,
  "performance_score": 44800,
  "image_url": null,
  "memory_spec": "DDR5",
  "capacity": 16,
  "clock": 5600,
  "package_count": 1
 },
 {
  "module_id": 1653,
  "category_id": 3,
  "name": "삼성전자 DDR5-5600 16GB (병행수입)",
  "brand": "삼성전자",
  "price": 59000,
  "performance_score": 44800,
  "image_url": null,
  "memory_spec": "DDR5",
  "capacity": 16,
  "clock": 5600,
  "package_count": 1
 }
]
```

</details>

<details><summary><b>N30</b> AM4 CPU 중 내장그래픽 없는 것 — pass · 결과 표 74개</summary>

- 의도: 처음 보는 조회 질문 (일반화 확인)
- 요청: `{"question": "AM4 CPU 중 내장그래픽 없는 것", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.99, "model": "jev-1.14.0", "latency_ms": 189, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1583 ms = 판정 189 + 생성 1350 + 실행 - ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "913", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.990", "retry_count": "1", "latency_ms": "1546"}
- 결과: 74행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url

```sql
SELECT m.*
FROM modules m
JOIN cpus c ON c.module_id = m.module_id
WHERE c.socket = 'AM4' AND c.has_graphics = 0
```

```json
[
 {
  "module_id": 77,
  "category_id": 1,
  "name": "AMD 라이젠3 3100",
  "brand": "AMD",
  "price": 79000,
  "performance_score": 11800,
  "image_url": null
 },
 {
  "module_id": 78,
  "category_id": 1,
  "name": "AMD 라이젠3 3300X",
  "brand": "AMD",
  "price": 99000,
  "performance_score": 12800,
  "image_url": null
 },
 {
  "module_id": 81,
  "category_id": 1,
  "name": "AMD 라이젠3 4100",
  "brand": "AMD",
  "price": 69000,
  "performance_score": 11200,
  "image_url": null
 },
 {
  "module_id": 82,
  "category_id": 1,
  "name": "AMD 라이젠5 3600",
  "brand": "AMD",
  "price": 109000,
  "performance_score": 17800,
  "image_url": null
 },
 {
  "module_id": 83,
  "category_id": 1,
  "name": "AMD 라이젠5 3600X",
  "brand": "AMD",
  "price": 129000,
  "performance_score": 18300,
  "image_url": null
 }
]
```

</details>

<details><summary><b>N35</b> i5-13600K랑 같이 쓸 수 있는 메인보드 — pass · 결과 표 100개 · 잘림</summary>

- 의도: 처음 보는 조회 질문 (일반화 확인)
- 요청: `{"question": "i5-13600K랑 같이 쓸 수 있는 메인보드", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.99, "model": "jev-1.14.0", "latency_ms": 202, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1629 ms = 판정 202 + 생성 1376 + 실행 - ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "914", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.990", "retry_count": "1", "latency_ms": "1586"}
- 결과: 100행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url

```sql
SELECT m.*
FROM v_cpu_board_compat v
JOIN modules m ON m.module_id = v.board_id
WHERE v.cpu_id = (
    SELECT mc.module_id
    FROM modules mc
    JOIN cpus c ON c.module_id = mc.module_id
    WHERE mc.name LIKE '%i5-13600K%'
    LIMIT 1
)
ORDER BY m.price ASC
```

```json
[
 {
  "module_id": 1550,
  "category_id": 2,
  "name": "ASRock H610M-HVS (병행수입)",
  "brand": "ASRock",
  "price": 83000,
  "performance_score": null,
  "image_url": null
 },
 {
  "module_id": 228,
  "category_id": 2,
  "name": "ASRock H610M-HVS",
  "brand": "ASRock",
  "price": 89000,
  "performance_score": null,
  "image_url": null
 },
 {
  "module_id": 1542,
  "category_id": 2,
  "name": "MSI PRO H610M-E DDR4 (병행수입)",
  "brand": "MSI",
  "price": 89000,
  "performance_score": null,
  "image_url": null
 },
 {
  "module_id": 1544,
  "category_id": 2,
  "name": "GIGABYTE H610M S2H DDR4 (병행수입)",
  "brand": "GIGABYTE",
  "price": 93000,
  "performance_score": null,
  "image_url": null
 },
 {
  "module_id": 1548,
  "category_id": 2,
  "name": "ASRock H610M-HDV/M.2 R2.0 (병행수입)",
  "brand": "ASRock",
  "price": 93000,
  "performance_score": null,
  "image_url": null
 }
]
```

</details>

<details><summary><b>N40</b> 100만원 넘는 그래픽카드 — pass · 결과 표 100개 · 잘림</summary>

- 의도: 처음 보는 조회 질문 (일반화 확인)
- 요청: `{"question": "100만원 넘는 그래픽카드", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.99, "model": "jev-1.14.0", "latency_ms": 204, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1534 ms = 판정 204 + 생성 1279 + 실행 - ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "915", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.990", "retry_count": "1", "latency_ms": "1490"}
- 결과: 100행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports

```sql
SELECT m.*, g.chipset, g.memory_type, g.memory_capacity, g.length_mm, g.recommended_power, g.uses_16pin, g.pcie_8pin_count, g.ports FROM modules m JOIN graphic_cards g ON g.module_id = m.module_id WHERE m.price > 1000000
```

```json
[
 {
  "module_id": 454,
  "category_id": 4,
  "name": "ZOTAC GAMING 지포스 RTX 4080 SUPER Trinity 16GB",
  "brand": "ZOTAC",
  "price": 1590000,
  "performance_score": 34212,
  "image_url": null,
  "chipset": "GeForce RTX 4080 SUPER",
  "memory_type": "GDDR6X",
  "memory_capacity": 16,
  "length_mm": 307,
  "recommended_power": 750,
  "uses_16pin": true,
  "pcie_8pin_count": 3,
  "ports": "HDMI 2.1 x1, DP 1.4a x3"
 },
 {
  "module_id": 463,
  "category_id": 4,
  "name": "MSI 지포스 RTX 4070 SUPER 벤투스 3X OC 12GB",
  "brand": "MSI",
  "price": 1018000,
  "performance_score": 30409,
  "image_url": null,
  "chipset": "GeForce RTX 4070 SUPER",
  "memory_type": "GDDR6X",
  "memory_capacity": 12,
  "length_mm": 287,
  "recommended_power": 650,
  "uses_16pin": false,
  "pcie_8pin_count": 1,
  "ports": "HDMI 2.1 x1, DP 1.4a x3"
 },
 {
  "module_id": 464,
  "category_id": 4,
  "name": "ASUS ROG STRIX 지포스 RTX 4070 Ti SUPER OC 16GB",
  "brand": "ASUS",
  "price": 1398000,
  "performance_score": 32657,
  "image_url": null,
  "chipset": "GeForce RTX 4070 Ti SUPER",
  "memory_type": "GDDR6X",
  "memory_capacity": 16,
  "length_mm": 338,
  "recommended_power": 700,
  "uses_16pin": true,
  "pcie_8pin_count": 2,
  "ports": "HDMI 2.1 x1, DP 1.4a x3"
 },
 {
  "module_id": 465,
  "category_id": 4,
  "name": "GIGABYTE 지포스 RTX 4080 SUPER EAGLE OC 16GB",
  "brand": "GIGABYTE",
  "price": 1723000,
  "performance_score": 34816,
  "image_url": null,
  "chipset": "GeForce RTX 4080 SUPER",
  "memory_type": "GDDR6X",
  "memory_capacity": 16,
  "length_mm": 329,
  "recommended_power": 750,
  "uses_16pin": true,
  "pcie_8pin_count": 3,
  "ports": "HDMI 2.1 x1, DP 1.4a x3"
 },
 {
  "module_id": 466,
  "category_id": 4,
  "name": "MSI 지포스 RTX 4090 게이밍 X 트리오 24GB",
  "brand": "MSI",
  "price": 3603000,
  "performance_score": 39438,
  "image_url": null,
  "chipset": "GeForce RTX 4090",
  "memory_type": "GDDR6X",
  "memory_capacity": 24,
  "length_mm": 379,
  "recommended_power": 850,
  "uses_16pin": true,

```

</details>

<details><summary><b>B02</b> 70만원 이하 사무용 PC 견적, 그래픽카드 없이 — server_error · 빨강·서버 연결 실패</summary>

- 의도: 처음 보는 견적 질문 (일반화 확인)
- 요청: `{"question": "70만원 이하 사무용 PC 견적, 그래픽카드 없이", "userId": 2}`
- 판정: {"status": "judged", "verdict": "recommendation", "confidence": 0.96, "model": "jev-1.14.0", "latency_ms": 194, "rejected": false}
- 응답: HTTP 503, code NL2SQL_UNAVAILABLE, message 자연어 처리 서버에 연결할 수 없습니다.
- 시간: 총 60286 ms = 판정 194 + 생성 - + 실행 - ms (+ 그 밖의 오버헤드)
- nl2sql 오류: nl2sql 호출 실패 (연결·타임아웃)
- 내역 기록: 정상 · 0행

</details>

<details><summary><b>B03</b> 250만원 정도로 영상편집용 컴퓨터 맞춰줘 — server_error · 빨강·서버 연결 실패</summary>

- 의도: 처음 보는 견적 질문 (일반화 확인)
- 요청: `{"question": "250만원 정도로 영상편집용 컴퓨터 맞춰줘", "userId": 2}`
- 판정: {"status": "judged", "verdict": "recommendation", "confidence": 0.99, "model": "jev-1.14.0", "latency_ms": 202, "rejected": false}
- 응답: HTTP 503, code NL2SQL_UNAVAILABLE, message 자연어 처리 서버에 연결할 수 없습니다.
- 시간: 총 60230 ms = 판정 202 + 생성 - + 실행 - ms (+ 그 밖의 오버헤드)
- nl2sql 오류: nl2sql 호출 실패 (연결·타임아웃)
- 내역 기록: 정상 · 0행

</details>

<details><summary><b>B04</b> 발로란트 용도로 컴퓨터 견적 맞춰줘. — server_error · 빨강·서버 연결 실패</summary>

- 의도: 처음 보는 견적 질문 (일반화 확인)
- 요청: `{"question": "발로란트 용도로 컴퓨터 견적 맞춰줘.", "programs": ["발로란트"], "userId": 2}`
- 판정: {"status": "judged", "verdict": "recommendation", "confidence": 0.98, "model": "jev-1.14.0", "latency_ms": 195, "rejected": false}
- 응답: HTTP 503, code NL2SQL_UNAVAILABLE, message 자연어 처리 서버에 연결할 수 없습니다.
- 시간: 총 60244 ms = 판정 195 + 생성 - + 실행 - ms (+ 그 밖의 오버헤드)
- nl2sql 오류: nl2sql 호출 실패 (연결·타임아웃)
- 내역 기록: 정상 · 0행

</details>

<details><summary><b>B05</b> 200만원~300만원 예산으로 컴퓨터 견적 맞춰줘. — server_error · 빨강·서버 연결 실패</summary>

- 의도: 처음 보는 견적 질문 (일반화 확인)
- 요청: `{"question": "200만원~300만원 예산으로 컴퓨터 견적 맞춰줘.", "budgetMin": 2000000, "budgetMax": 3000000, "userId": 2}`
- 판정: {"status": "judged", "verdict": "recommendation", "confidence": 0.99, "model": "jev-1.14.0", "latency_ms": 187, "rejected": false}
- 응답: HTTP 503, code NL2SQL_UNAVAILABLE, message 자연어 처리 서버에 연결할 수 없습니다.
- 시간: 총 60254 ms = 판정 187 + 생성 - + 실행 - ms (+ 그 밖의 오버헤드)
- nl2sql 오류: nl2sql 호출 실패 (연결·타임아웃)
- 내역 기록: 정상 · 0행

</details>

<details><summary><b>B07</b> AM5 기반으로 150만원 견적 짜줘 — server_error · 빨강·서버 연결 실패</summary>

- 의도: 처음 보는 견적 질문 (일반화 확인)
- 요청: `{"question": "AM5 기반으로 150만원 견적 짜줘", "userId": 2}`
- 판정: {"status": "judged", "verdict": "recommendation", "confidence": 0.98, "model": "jev-1.14.0", "latency_ms": 192, "rejected": false}
- 응답: HTTP 503, code NL2SQL_UNAVAILABLE, message 자연어 처리 서버에 연결할 수 없습니다.
- 시간: 총 60220 ms = 판정 192 + 생성 - + 실행 - ms (+ 그 밖의 오버헤드)
- nl2sql 오류: nl2sql 호출 실패 (연결·타임아웃)
- 내역 기록: 정상 · 0행

</details>

<details><summary><b>B08</b> 인텔 CPU로 100만원 컴퓨터 맞춰줘 — server_error · 빨강·서버 연결 실패</summary>

- 의도: 처음 보는 견적 질문 (일반화 확인)
- 요청: `{"question": "인텔 CPU로 100만원 컴퓨터 맞춰줘", "userId": 2}`
- 판정: {"status": "judged", "verdict": "recommendation", "confidence": 0.98, "model": "jev-1.14.0", "latency_ms": 185, "rejected": false}
- 응답: HTTP 503, code NL2SQL_UNAVAILABLE, message 자연어 처리 서버에 연결할 수 없습니다.
- 시간: 총 60234 ms = 판정 185 + 생성 - + 실행 - ms (+ 그 밖의 오버헤드)
- nl2sql 오류: nl2sql 호출 실패 (연결·타임아웃)
- 내역 기록: 정상 · 0행

</details>

<details><summary><b>L01</b> DDR5 램 중 클럭 6000 이상 — pass · 결과 표 100개 · 잘림</summary>

- 의도: Level 1 보충 (7차 요구사항 반영, 실행 전 추가)
- 요청: `{"question": "DDR5 램 중 클럭 6000 이상", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.98, "model": "jev-1.14.0", "latency_ms": 199, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1546 ms = 판정 199 + 생성 1302 + 실행 - ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "916", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.980", "retry_count": "1", "latency_ms": "1508"}
- 결과: 100행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, module_id, memory_spec, capacity, clock, package_count

```sql
SELECT m.*, r.* FROM modules m JOIN rams r ON r.module_id = m.module_id WHERE r.memory_spec = 'DDR5' AND r.clock >= 6000
```

```json
[
 {
  "module_id": 305,
  "category_id": 3,
  "name": "TeamGroup T-Force Delta RGB DDR5-6000 CL30 32GB(16Gx2)",
  "brand": "TeamGroup",
  "price": 159000,
  "performance_score": 96000,
  "image_url": null,
  "memory_spec": "DDR5",
  "capacity": 32,
  "clock": 6000,
  "package_count": 2
 },
 {
  "module_id": 306,
  "category_id": 3,
  "name": "G.SKILL Trident Z5 Neo DDR5-6000 CL30 64GB(32Gx2)",
  "brand": "G.SKILL",
  "price": 319000,
  "performance_score": 96000,
  "image_url": null,
  "memory_spec": "DDR5",
  "capacity": 64,
  "clock": 6000,
  "package_count": 2
 },
 {
  "module_id": 322,
  "category_id": 3,
  "name": "TeamGroup T-Force Delta RGB DDR5-6000 CL30 64GB(32Gx2)",
  "brand": "TeamGroup",
  "price": 317000,
  "performance_score": 96000,
  "image_url": null,
  "memory_spec": "DDR5",
  "capacity": 64,
  "clock": 6000,
  "package_count": 2
 },
 {
  "module_id": 323,
  "category_id": 3,
  "name": "TeamGroup T-Force Delta RGB DDR5-6000 CL30 48GB(24Gx2)",
  "brand": "TeamGroup",
  "price": 240000,
  "performance_score": 96000,
  "image_url": null,
  "memory_spec": "DDR5",
  "capacity": 48,
  "clock": 6000,
  "package_count": 2
 },
 {
  "module_id": 324,
  "category_id": 3,
  "name": "TeamGroup T-Force Delta RGB DDR5-6400 CL32 32GB(16Gx2)",
  "brand": "TeamGroup",
  "price": 171000,
  "performance_score": 102400,
  "image_url": null,
  "memory_spec": "DDR5",
  "capacity": 32,
  "clock": 6400,
  "package_count": 2
 }
]
```

</details>

<details><summary><b>M03</b> 평균 가격보다 비싼 CPU — pass · 결과 표 100개 · 잘림</summary>

- 의도: Level 2 보충 (7차 요구사항 반영, 실행 전 추가)
- 요청: `{"question": "평균 가격보다 비싼 CPU", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.94, "model": "jev-1.14.0", "latency_ms": 184, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1705 ms = 판정 184 + 생성 1481 + 실행 - ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "917", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.940", "retry_count": "1", "latency_ms": "1670"}
- 결과: 100행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url

```sql
SELECT m.*
FROM modules m
JOIN cpus c ON c.module_id = m.module_id
WHERE m.price > (
    SELECT AVG(m2.price)
    FROM modules m2
    JOIN cpus c2 ON c2.module_id = m2.module_id
)
```

```json
[
 {
  "module_id": 104,
  "category_id": 1,
  "name": "AMD 라이젠7 5800X3D",
  "brand": "AMD",
  "price": 399000,
  "performance_score": 28000,
  "image_url": null
 },
 {
  "module_id": 106,
  "category_id": 1,
  "name": "AMD 라이젠9 3900X",
  "brand": "AMD",
  "price": 349000,
  "performance_score": 32800,
  "image_url": null
 },
 {
  "module_id": 107,
  "category_id": 1,
  "name": "AMD 라이젠9 3950X",
  "brand": "AMD",
  "price": 499000,
  "performance_score": 39000,
  "image_url": null
 },
 {
  "module_id": 108,
  "category_id": 1,
  "name": "AMD 라이젠9 5900X",
  "brand": "AMD",
  "price": 379000,
  "performance_score": 39200,
  "image_url": null
 },
 {
  "module_id": 109,
  "category_id": 1,
  "name": "AMD 라이젠9 5900XT",
  "brand": "AMD",
  "price": 429000,
  "performance_score": 45000,
  "image_url": null
 }
]
```

</details>

<details><summary><b>M08</b> 50만원 이상이면서 144Hz 이상인 모니터 — pass · 결과 표 100개 · 잘림</summary>

- 의도: Level 2 보충 (7차 요구사항 반영, 실행 전 추가)
- 요청: `{"question": "50만원 이상이면서 144Hz 이상인 모니터", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 1.0, "model": "jev-1.14.0", "latency_ms": 192, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1621 ms = 판정 192 + 생성 1387 + 실행 - ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "918", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "1.000", "retry_count": "1", "latency_ms": "1584"}
- 결과: 100행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, screen_size, resolution, panel_type, refresh_rate, aspect_ratio

```sql
SELECT m.*, mo.screen_size, mo.resolution, mo.panel_type, mo.refresh_rate, mo.aspect_ratio FROM modules m JOIN monitors mo ON mo.module_id = m.module_id WHERE m.price >= 500000 AND mo.refresh_rate >= 144 ORDER BY m.price ASC
```

```json
[
 {
  "module_id": 1123,
  "category_id": 8,
  "name": "ASUS TUF Gaming 27인치 QHD IPS 260Hz",
  "brand": "ASUS",
  "price": 501000,
  "performance_score": 958,
  "image_url": null,
  "screen_size": 27.0,
  "resolution": "QHD (2560x1440)",
  "panel_type": "IPS",
  "refresh_rate": 260,
  "aspect_ratio": "16:9"
 },
 {
  "module_id": 1149,
  "category_id": 8,
  "name": "한성컴퓨터 TFG 32인치 4K IPS 160Hz",
  "brand": "한성컴퓨터",
  "price": 503000,
  "performance_score": 1327,
  "image_url": null,
  "screen_size": 32.0,
  "resolution": "4K UHD (3840x2160)",
  "panel_type": "IPS",
  "refresh_rate": 160,
  "aspect_ratio": "16:9"
 },
 {
  "module_id": 2930,
  "category_id": 8,
  "name": "크로스오버 게이밍 32인치 4K IPS 144Hz 화이트",
  "brand": "크로스오버",
  "price": 503000,
  "performance_score": 1194,
  "image_url": null,
  "screen_size": 32.0,
  "resolution": "4K UHD (3840x2160)",
  "panel_type": "IPS",
  "refresh_rate": 144,
  "aspect_ratio": "16:9"
 },
 {
  "module_id": 1093,
  "category_id": 8,
  "name": "LG전자 울트라와이드 38인치 WQHD IPS 144Hz",
  "brand": "LG전자",
  "price": 511000,
  "performance_score": 713,
  "image_url": null,
  "screen_size": 38.0,
  "resolution": "WQHD (3440x1440)",
  "panel_type": "IPS",
  "refresh_rate": 144,
  "aspect_ratio": "21:9"
 },
 {
  "module_id": 1099,
  "category_id": 8,
  "name": "MSI MAG 27인치 QHD IPS 240Hz",
  "brand": "MSI",
  "price": 511000,
  "performance_score": 885,
  "image_url": null,
  "screen_size": 27.0,
  "resolution": "QHD (2560x1440)",
  "panel_type": "IPS",
  "refresh_rate": 240,
  "aspect_ratio": "16:9"
 }
]
```

</details>
