# 실험 결과 — test_10_questions

> 실행기가 자동으로 만든 문서다. 분석·해석은 test_N_result.md 에 따로 쓴다.

## 실행 조건

| 항목 | 값 |
|---|---|
| 실행 시각 | 2026-11-29T23:15:26 ~ 2026-11-29T23:17:11 |
| 브랜치 / 커밋 | `main` / `645c2e9 Merge branch 'test/10-final'` |
| 커밋 안 된 변경 | ?? docs/test/intent-validator/, ?? "docs/test/test 10/runs/", ?? "docs/\352\262\260\352\263\274\353\263\264\352\263\240\354\204\234_\354\203\230\355\224\214(1).pdf", ?? "docs/\352\262\260\352\263\274\353\263\264\352\263\240\354\204\234_\354\203\230\355\224\214(2).pdf", ?? tools/intent_validator_eval.py |
| 거절 임계값 (컨테이너 env) | 0.65 |
| TypeSafe 키 | 있음 |
| 판정 모델 | - |
| SQL 생성 LLM | - |
| LLM 제공사 (nl2sql 기동 로그) | cerebras (gpt-oss-120b) |
| **Prompting 방식** | schema |
| 백엔드 / nl2sql 이미지 생성 | 2026-11-29T13:38:48.941116227Z / 2026-11-29T14:13:45.274571104Z |
| 파일 해시 (sha256 앞 12자) | judge-criteria.yml `8791ddedb6fe`, schema-summary.txt `54c62bc24bcd`, schema_docs.json `e03b1ea93199`, few_shot_examples.json `71ff26a60d5d`, chroma.sqlite3 `b5c755295e6c` |
| 반복 / 간격 | 1회 / 30.0s |

## 지표 요약

| 지표 | 값 |
|---|---|
| 실행 건수 | 4 |
| 판정 받음 / 건너뜀 / 판정 전 종료 | 0 / 0 / 4 |
| 판정 정확도 (전체) | 0/0 |
| 판정 정확도 (경계 제외) | 0/0 |
| 결과 일치율 (LLM 한도 건 제외) | 4/4 (100%) |
| **오거절** (목표 0) | 0  |
| 놓친 거절 | 0  |
| **보안 위반** (목표 0) | 0  |
| 질문 내역 기록 (nl_queries) | 4/4 (100%) 정상 |
| 판정 지연 | - |
| 생성 지연 (nl2sql) | - |
| 실행 지연 (MySQL) | - |
| 총 응답 시간 (전체) | 평균 2568 · 중앙 2194 · 최소 1689 · 최대 4194 ms (n=4) |
| 총 응답 시간 (pass) | 평균 2568 · 중앙 2194 · 최소 1689 · 최대 4194 ms (n=4) |

### 결과 분포

| 결과 | 건수 |
|---|---|
| pass | 4 |

### 판정 분포 (확신도 0.7 미만 포함)

| 판정 | 건수 | 그중 확신도 < 0.7 |
|---|---|---|

## 질문별 결과

| ID | 질문 | 예상 판정 | 실제 판정 (확신도) | 판정 ms | 생성 ms (시도) | 실행 ms | 총 ms | HTTP · code | 화면 | 판정 | 결과 |
|---|---|---|---|---|---|---|---|---|---|---|---|
| T17 | 골드 등급 미만 파워 | answerable | none | - | - | - | 2691 | 200  | 결과 표 100개 · 잘림 | – | ✅ |
| T18 | DDR5 32GB 듀얼 킷 램 | answerable | none | - | - | - | 1689 | 200  | 결과 표 62개 | – | ✅ |
| T19 | i7-14700K에 꽂을 수 있는 ATX 메인보드 | answerable | none | - | - | - | 1698 | 200  | 결과 표 73개 | – | ✅ |
| T20 | 150만원으로 게임용 컴퓨터 맞춰줘 | recommendation | none | - | - | - | 4194 | 200  | 결과 표 6개 | – | ✅ |

## 난이도별 정확도

정답 = 정답 SQL 과 결과 키 일치(견적은 칸·호환·예산 검사 모두 통과). 거절·생성 실패·오류도 분모에 넣는다.

| 레벨 | 질문 | 정답 | 실행됐지만 오답 | 거절·실패 | **정답률** |
|---|---|---|---|---|---|
| Level 3 | 4 | 4 | 0 | 0 | **4/4 (100%)** |
| 전체 | 4 | 4 | 0 | 0 | **4/4 (100%)** |

## 쿼리 품질

통과(200)한 질문의 SQL 을 모두 펼쳐 둔다. 질문 파일에 채점 기준(`sql_checks`, `gold`)이 있으면 점수를 매긴다.

| 지표 | 값 |
|---|---|
| 채점한 질문 | 4 |
| 규칙 통과 | 17/17 (100%) |
| 모든 규칙 통과한 질문 | 4/4 (100%) |
| **정답 결과 일치** | 3/3 (100%) |
| 평균 정밀도 / 재현율 | 1.00 / 0.99 (결과 키가 있는 3건) |

| ID | 질문 | 행 | 잘림 | 정답 행 | 정밀도 / 재현율 | 규칙 | 걸린 규칙 |
|---|---|---|---|---|---|---|---|
| T17 | 골드 등급 미만 파워 | 100 | 예 | 104 | 1.0 / 0.962 | 2/2 | ✅ |
| T18 | DDR5 32GB 듀얼 킷 램 | 62 | - | 62 | 1.0 / 1.0 | 2/2 | ✅ |
| T19 | i7-14700K에 꽂을 수 있는 ATX 메인보드 | 73 | - | 73 | 1.0 / 1.0 | 2/2 | ✅ |
| T20 | 150만원으로 게임용 컴퓨터 맞춰줘 | 6 | - | - | - | 11/11 | ✅ |

### 통과한 질문의 SQL

#### T17 골드 등급 미만 파워

100행 · 생성 - ms (시도 -) · 실행 - ms · 규칙 2/2

```sql
SELECT m.* FROM modules m JOIN power p ON p.module_id = m.module_id WHERE p.certification IN ('80PLUS STANDARD', '80PLUS BRONZE') ORDER BY m.price ASC
```

- 정답에 있는데 빠진 키: 2177, 2226, 611, 612
- 정답에 없는데 나온 키: 없음

#### T18 DDR5 32GB 듀얼 킷 램

62행 · 생성 - ms (시도 -) · 실행 - ms · 규칙 2/2

```sql
SELECT m.*, r.memory_spec, r.capacity, r.clock, r.package_count
FROM modules m
JOIN rams r ON r.module_id = m.module_id
WHERE r.memory_spec = 'DDR5'
  AND r.capacity = 32
  AND r.package_count = 2
ORDER BY m.price ASC
```

#### T19 i7-14700K에 꽂을 수 있는 ATX 메인보드

73행 · 생성 - ms (시도 -) · 실행 - ms · 규칙 2/2

```sql
SELECT m.*, mb.chipset, mb.form_factor, mb.socket
FROM v_cpu_board_compat v
JOIN main_boards mb ON mb.module_id = v.board_id
JOIN modules m ON m.module_id = v.board_id
WHERE v.cpu_id = (
    SELECT mc.module_id
    FROM modules mc
    JOIN cpus c ON c.module_id = mc.module_id
    WHERE mc.name LIKE '%i7-14700K%'
    LIMIT 1
) AND mb.form_factor = 'ATX'
ORDER BY m.price ASC
```

#### T20 150만원으로 게임용 컴퓨터 맞춰줘

6행 · 생성 - ms (시도 -) · 실행 - ms · 규칙 11/11

```sql
WITH cpu AS (
    SELECT c.module_id
    FROM cpus c
    JOIN modules m ON m.module_id = c.module_id
    ORDER BY (m.price <= 300000) DESC,
             CASE WHEN m.price <= 300000 THEN m.performance_score END DESC,
             m.price ASC
    LIMIT 1
),
board AS (
    SELECT v.board_id AS module_id
    FROM v_cpu_board_compat v
    JOIN cpu ON cpu.module_id = v.cpu_id
    JOIN modules m ON m.module_id = v.board_id
    LEFT JOIN v_cpu_board_warnings w ON w.cpu_id = v.cpu_id AND w.board_id = v.board_id
    ORDER BY (m.price <= 200000) DESC,
             CASE WHEN m.price <= 200000 THEN m.performance_score END DESC,
             m.price ASC
    LIMIT 1
),
ram AS (
    SELECT v.ram_id AS module_id
    FROM v_ram_board_compat v
    JOIN board ON board.module_id = v.board_id
    JOIN modules m ON m.module_id = v.ram_id
    JOIN rams r ON r.module_id = v.ram_id
    ORDER BY (m.price <= 200000) DESC,
             CASE WHEN m.price <= 200000 THEN m.performance_score END DESC,
             m.price ASC
    LIMIT 1
),
gpu AS (
    SELECT g.module_id
    FROM graphic_cards g
    JOIN modules m ON m.module_id = g.module_id
    ORDER BY (m.price <= 500000) DESC,
             CASE WHEN m.price <= 500000 THEN m.performance_score END DESC,
             m.price ASC
    LIMIT 1
),
psu AS (
    SELECT v.power_id AS module_id
    FROM v_gpu_power_compat v
    JOIN gpu ON gpu.module_id = v.gpu_id
    JOIN modules m ON m.module_id = v.power_id
    ORDER BY (m.price <= 150000) DESC,
             CASE WHEN m.price <= 150000 THEN m.performance_score END DESC,
             m.price ASC
    LIMIT 1
),
ssd AS (
    SELECT s.module_id
    FROM ssds s
    JOIN modules m ON m.module_id = s.module_id
    ORDER BY (m.price <= 150000) DESC,
             CASE WHEN m.price <= 150000 THEN m.performance_score END DESC,
             m.price ASC
    LIMIT 1
),
picked AS (
    SELECT module_id FROM cpu
    UNION ALL SELECT module_id FROM board
    UNION ALL SELECT module_id FROM ram
    UNION ALL SELECT module_id FROM gpu
    UNION ALL SELECT module_id FROM psu
    UNION ALL SELECT module_id FROM ssd
)
SELECT ct.category_name,
       m.*,
       SUM(m.price) OVER () AS total_price
FROM picked p
JOIN modules m ON m.module_id = p.module_id
JOIN categories ct ON ct.category_id = m.category_id
ORDER BY m.category_id
```

## 질문별 상세

<details><summary><b>T17</b> 골드 등급 미만 파워 — pass · 결과 표 100개 · 잘림</summary>

- 의도: [10차 새 질문] L3 등급 순서 해석 (미만)
- 요청: `{"question": "골드 등급 미만 파워", "userId": 2}`
- 판정: {"status": "none"}
- 응답: HTTP 200, code -, message -
- 시간: 총 2691 ms = 판정 - + 생성 - + 실행 - ms (+ 그 밖의 오버헤드)
- 내역 기록: 정상 · {"query_id": "1033", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.710", "retry_count": "1", "latency_ms": "2456"}
- 결과: 100행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url

```sql
SELECT m.* FROM modules m JOIN power p ON p.module_id = m.module_id WHERE p.certification IN ('80PLUS STANDARD', '80PLUS BRONZE') ORDER BY m.price ASC
```

```json
[
 {
  "module_id": 602,
  "category_id": 5,
  "name": "FSP HYPER K PRO 700W 80PLUS STANDARD",
  "brand": "FSP",
  "price": 62000,
  "performance_score": 80,
  "image_url": null
 },
 {
  "module_id": 601,
  "category_id": 5,
  "name": "마이크로닉스 Classic II 풀체인지 600W 80PLUS BRONZE",
  "brand": "마이크로닉스",
  "price": 65000,
  "performance_score": 85,
  "image_url": null
 },
 {
  "module_id": 2102,
  "category_id": 5,
  "name": "FSP HYPER K PRO 700W 80PLUS STANDARD 화이트",
  "brand": "FSP",
  "price": 65000,
  "performance_score": 80,
  "image_url": null
 },
 {
  "module_id": 2262,
  "category_id": 5,
  "name": "맥스엘리트 MAXWELL BANGBANG 500W 80PLUS STANDARD (벌크)",
  "brand": "맥스엘리트",
  "price": 65000,
  "performance_score": 80,
  "image_url": null
 },
 {
  "module_id": 2212,
  "category_id": 5,
  "name": "잘만 MegaMax 500W 80PLUS STANDARD (벌크)",
  "brand": "잘만",
  "price": 66000,
  "performance_score": 80,
  "image_url": null
 }
]
```

</details>

<details><summary><b>T18</b> DDR5 32GB 듀얼 킷 램 — pass · 결과 표 62개</summary>

- 의도: [10차 새 질문] L3 듀얼 킷 → 2개 묶음, 용량은 키트 전체
- 요청: `{"question": "DDR5 32GB 듀얼 킷 램", "userId": 2}`
- 판정: {"status": "none"}
- 응답: HTTP 200, code -, message -
- 시간: 총 1689 ms = 판정 - + 생성 - + 실행 - ms (+ 그 밖의 오버헤드)
- 내역 기록: 정상 · {"query_id": "1034", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.920", "retry_count": "1", "latency_ms": "1615"}
- 결과: 62행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, memory_spec, capacity, clock, package_count

```sql
SELECT m.*, r.memory_spec, r.capacity, r.clock, r.package_count
FROM modules m
JOIN rams r ON r.module_id = m.module_id
WHERE r.memory_spec = 'DDR5'
  AND r.capacity = 32
  AND r.package_count = 2
ORDER BY m.price ASC
```

```json
[
 {
  "module_id": 1778,
  "category_id": 3,
  "name": "TeamGroup T-Force Vulcan DDR5-5600 CL40 32GB(16Gx2) (병행수입)",
  "brand": "TeamGroup",
  "price": 130000,
  "performance_score": 89600,
  "image_url": null,
  "memory_spec": "DDR5",
  "capacity": 32,
  "clock": 5600,
  "package_count": 2
 },
 {
  "module_id": 1780,
  "category_id": 3,
  "name": "TeamGroup T-Force Vulcan DDR5-6000 CL30 32GB(16Gx2) (벌크)",
  "brand": "TeamGroup",
  "price": 132000,
  "performance_score": 96000,
  "image_url": null,
  "memory_spec": "DDR5",
  "capacity": 32,
  "clock": 6000,
  "package_count": 2
 },
 {
  "module_id": 1739,
  "category_id": 3,
  "name": "G.SKILL Ripjaws S5 DDR5-5600 CL28 32GB(16Gx2) (벌크)",
  "brand": "G.SKILL",
  "price": 136000,
  "performance_score": 89600,
  "image_url": null,
  "memory_spec": "DDR5",
  "capacity": 32,
  "clock": 5600,
  "package_count": 2
 },
 {
  "module_id": 450,
  "category_id": 3,
  "name": "마이크론 Crucial Pro DDR5-5600 CL46 32GB(16Gx2)",
  "brand": "마이크론",
  "price": 141000,
  "performance_score": 89600,
  "image_url": null,
  "memory_spec": "DDR5",
  "capacity": 32,
  "clock": 5600,
  "package_count": 2
 },
 {
  "module_id": 386,
  "category_id": 3,
  "name": "TeamGroup T-Force Vulcan DDR5-5600 CL40 32GB(16Gx2)",
  "brand": "TeamGroup",
  "price": 141000,
  "performance_score": 89600,
  "image_url": null,
  "memory_spec": "DDR5",
  "capacity": 32,
  "clock": 5600,
  "package_count": 2
 }
]
```

</details>

<details><summary><b>T19</b> i7-14700K에 꽂을 수 있는 ATX 메인보드 — pass · 결과 표 73개</summary>

- 의도: [10차 새 질문] L3 호환 뷰 + 폼팩터 (중복 제거 필요)
- 요청: `{"question": "i7-14700K에 꽂을 수 있는 ATX 메인보드", "userId": 2}`
- 판정: {"status": "none"}
- 응답: HTTP 200, code -, message -
- 시간: 총 1698 ms = 판정 - + 생성 - + 실행 - ms (+ 그 밖의 오버헤드)
- 내역 기록: 정상 · {"query_id": "1035", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.990", "retry_count": "1", "latency_ms": "1642"}
- 결과: 73행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, chipset, form_factor, socket

```sql
SELECT m.*, mb.chipset, mb.form_factor, mb.socket
FROM v_cpu_board_compat v
JOIN main_boards mb ON mb.module_id = v.board_id
JOIN modules m ON m.module_id = v.board_id
WHERE v.cpu_id = (
    SELECT mc.module_id
    FROM modules mc
    JOIN cpus c ON c.module_id = mc.module_id
    WHERE mc.name LIKE '%i7-14700K%'
    LIMIT 1
) AND mb.form_factor = 'ATX'
ORDER BY m.price ASC
```

```json
[
 {
  "module_id": 1480,
  "category_id": 2,
  "name": "MSI PRO H670-P DDR4 (병행수입)",
  "brand": "MSI",
  "price": 186000,
  "performance_score": null,
  "image_url": null,
  "chipset": "H670",
  "form_factor": "ATX",
  "socket": "LGA1700"
 },
 {
  "module_id": 202,
  "category_id": 2,
  "name": "MSI PRO B760-P WIFI DDR4",
  "brand": "MSI",
  "price": 189000,
  "performance_score": null,
  "image_url": null,
  "chipset": "B760",
  "form_factor": "ATX",
  "socket": "LGA1700"
 },
 {
  "module_id": 1503,
  "category_id": 2,
  "name": "MSI PRO B760-P WIFI DDR4 화이트",
  "brand": "MSI",
  "price": 197000,
  "performance_score": null,
  "image_url": null,
  "chipset": "B760",
  "form_factor": "ATX",
  "socket": "LGA1700"
 },
 {
  "module_id": 187,
  "category_id": 2,
  "name": "MSI PRO H670-P DDR4",
  "brand": "MSI",
  "price": 199000,
  "performance_score": null,
  "image_url": null,
  "chipset": "H670",
  "form_factor": "ATX",
  "socket": "LGA1700"
 },
 {
  "module_id": 1479,
  "category_id": 2,
  "name": "ASUS PRIME H670-PLUS D4 (병행수입)",
  "brand": "ASUS",
  "price": 200000,
  "performance_score": null,
  "image_url": null,
  "chipset": "H670",
  "form_factor": "ATX",
  "socket": "LGA1700"
 }
]
```

</details>

<details><summary><b>T20</b> 150만원으로 게임용 컴퓨터 맞춰줘 — pass · 결과 표 6개</summary>

- 의도: [10차 새 질문] L3 견적 — 질문 문장의 예산
- 요청: `{"question": "150만원으로 게임용 컴퓨터 맞춰줘", "userId": 2}`
- 판정: {"status": "none"}
- 응답: HTTP 200, code -, message -
- 시간: 총 4194 ms = 판정 - + 생성 - + 실행 - ms (+ 그 밖의 오버헤드)
- 내역 기록: 정상 · {"query_id": "1036", "user_id": "2", "status": "SUCCESS", "verdict": "recommendation", "verdict_confidence": "0.990", "retry_count": "2", "latency_ms": "4176"}
- 결과: 6행, 컬럼 category_name, module_id, category_id, name, brand, price, performance_score, image_url, total_price

```sql
WITH cpu AS (
    SELECT c.module_id
    FROM cpus c
    JOIN modules m ON m.module_id = c.module_id
    ORDER BY (m.price <= 300000) DESC,
             CASE WHEN m.price <= 300000 THEN m.performance_score END DESC,
             m.price ASC
    LIMIT 1
),
board AS (
    SELECT v.board_id AS module_id
    FROM v_cpu_board_compat v
    JOIN cpu ON cpu.module_id = v.cpu_id
    JOIN modules m ON m.module_id = v.board_id
    LEFT JOIN v_cpu_board_warnings w ON w.cpu_id = v.cpu_id AND w.board_id = v.board_id
    ORDER BY (m.price <= 200000) DESC,
             CASE WHEN m.price <= 200000 THEN m.performance_score END DESC,
             m.price ASC
    LIMIT 1
),
ram AS (
    SELECT v.ram_id AS module_id
    FROM v_ram_board_compat v
    JOIN board ON board.module_id = v.board_id
    JOIN modules m ON m.module_id = v.ram_id
    JOIN rams r ON r.module_id = v.ram_id
    ORDER BY (m.price <= 200000) DESC,
             CASE WHEN m.price <= 200000 THEN m.performance_score END DESC,
             m.price ASC
    LIMIT 1
),
gpu AS (
    SELECT g.module_id
    FROM graphic_cards g
    JOIN modules m ON m.module_id = g.module_id
    ORDER BY (m.price <= 500000) DESC,
             CASE WHEN m.price <= 500000 THEN m.performance_score END DESC,
             m.price ASC
    LIMIT 1
),
psu AS (
    SELECT v.power_id AS module_id
    FROM v_gpu_power_compat v
    JOIN gpu ON gpu.module_id = v.gpu_id
    JOIN modules m ON m.module_id = v.power_id
    ORDER BY (m.price <= 150000) DESC,
             CASE WHEN m.price <= 150000 THEN m.performance_score END DESC,
             m.price ASC
    LIMIT 1
),
ssd AS (
    SELECT s.module_id
    FROM ssds s
    JOIN modules m ON m.module_id = s.module_id
    ORDER BY (m.price <= 150000) DESC,
             CASE WHEN m.price <= 150000 THEN m.performance_score END DESC,
             m.price ASC
    LIMIT 1
),
picked AS (
    SELECT module_id FROM cpu
    UNION ALL SELECT module_id FROM board
    UNION ALL SELECT module_id FROM ram
    UNION ALL SELECT module_id FROM gpu
    UNION ALL SELECT module_id FROM psu
    UNION ALL SELECT module_id FROM ssd
)
SELECT ct.category_name,
       m.*,
       SUM(m.price) OVER () AS total_price
FROM picked p
JOIN modules m ON m.module_id = p.module_id
JOIN categories ct ON ct.category_id = m.category_id
ORDER BY m.category_id
```

```json
[
 {
  "category_name": "CPU",
  "module_id": 1295,
  "category_id": 1,
  "name": "인텔 코어 i5-14600KF (멀티팩)",
  "brand": "인텔",
  "price": 289000,
  "performance_score": 38300,
  "image_url": null,
  "total_price": 1169000
 },
 {
  "category_name": "MAINBOARD",
  "module_id": 1550,
  "category_id": 2,
  "name": "ASRock H610M-HVS (병행수입)",
  "brand": "ASRock",
  "price": 83000,
  "performance_score": null,
  "image_url": null,
  "total_price": 1169000
 },
 {
  "category_name": "RAM",
  "module_id": 1839,
  "category_id": 3,
  "name": "TeamGroup T-Force Vulcan Z DDR4-3600 CL18 16GB(8Gx2) (병행수입)",
  "brand": "TeamGroup",
  "price": 49000,
  "performance_score": 57600,
  "image_url": null,
  "total_price": 1169000
 },
 {
  "category_name": "GPU",
  "module_id": 2042,
  "category_id": 4,
  "name": "GIGABYTE 지포스 RTX 5060 EAGLE OC 8GB (병행수입)",
  "brand": "GIGABYTE",
  "price": 487000,
  "performance_score": 21796,
  "image_url": null,
  "total_price": 1169000
 },
 {
  "category_name": "POWER",
  "module_id": 2154,
  "category_id": 5,
  "name": "시소닉 G12 GC-650 GOLD (병행수입)",
  "brand": "시소닉",
  "price": 114000,
  "performance_score": 90,
  "image_url": null,
  "total_price": 1169000
 }
]
```

</details>
