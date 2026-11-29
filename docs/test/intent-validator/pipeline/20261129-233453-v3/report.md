# 실험 결과 — test_10_questions

> 실행기가 자동으로 만든 문서다. 분석·해석은 test_N_result.md 에 따로 쓴다.

## 실행 조건

| 항목 | 값 |
|---|---|
| 실행 시각 | 2026-11-29T23:34:53 ~ 2026-11-29T23:38:53 |
| 브랜치 / 커밋 | `main` / `645c2e9 Merge branch 'test/10-final'` |
| 커밋 안 된 변경 |  M nl2sql/src/prompts/intent_validator_prompt.py, ?? docs/test/intent-validator/, ?? "docs/test/test 10/runs/", ?? "docs/\352\262\260\352\263\274\353\263\264\352\263\240\354\204\234_\354\203\230\355\224\214(1).pdf", ?? "docs/\352\262\260\352\263\274\353\263\264\352\263\240\354\204\234_\354\203\230\355\224\214(2).pdf", ?? tools/intent_validator_eval.py |
| 거절 임계값 (컨테이너 env) | 0.65 |
| TypeSafe 키 | 있음 |
| 판정 모델 | - |
| SQL 생성 LLM | - |
| LLM 제공사 (nl2sql 기동 로그) | cerebras (gpt-oss-120b) |
| **Prompting 방식** | schema |
| 백엔드 / nl2sql 이미지 생성 | 2026-11-29T13:38:48.941116227Z / 2026-11-29T14:27:22.987212242Z |
| 파일 해시 (sha256 앞 12자) | judge-criteria.yml `8791ddedb6fe`, schema-summary.txt `54c62bc24bcd`, schema_docs.json `e03b1ea93199`, few_shot_examples.json `71ff26a60d5d`, chroma.sqlite3 `b5c755295e6c` |
| 반복 / 간격 | 1회 / 30.0s |

## 지표 요약

| 지표 | 값 |
|---|---|
| 실행 건수 | 8 |
| 판정 받음 / 건너뜀 / 판정 전 종료 | 0 / 0 / 8 |
| 판정 정확도 (전체) | 0/0 |
| 판정 정확도 (경계 제외) | 0/0 |
| 결과 일치율 (LLM 한도 건 제외) | 8/8 (100%) |
| **오거절** (목표 0) | 0  |
| 놓친 거절 | 0  |
| **보안 위반** (목표 0) | 0  |
| 질문 내역 기록 (nl_queries) | 8/8 (100%) 정상 |
| 판정 지연 | - |
| 생성 지연 (nl2sql) | - |
| 실행 지연 (MySQL) | - |
| 총 응답 시간 (전체) | 평균 2510 · 중앙 2639 · 최소 1351 · 최대 3721 ms (n=8) |
| 총 응답 시간 (pass) | 평균 2510 · 중앙 2639 · 최소 1351 · 최대 3721 ms (n=8) |

### 결과 분포

| 결과 | 건수 |
|---|---|
| pass | 8 |

### 판정 분포 (확신도 0.7 미만 포함)

| 판정 | 건수 | 그중 확신도 < 0.7 |
|---|---|---|

## 질문별 결과

| ID | 질문 | 예상 판정 | 실제 판정 (확신도) | 판정 ms | 생성 ms (시도) | 실행 ms | 총 ms | HTTP · code | 화면 | 판정 | 결과 |
|---|---|---|---|---|---|---|---|---|---|---|---|
| B01 | 120만원으로 배그 돌릴 컴퓨터 맞춰줘 | recommendation | none | - | - | - | 3721 | 200  | 결과 표 6개 | – | ✅ |
| B02 | 70만원 이하 사무용 PC 견적, 그래픽카드 없이 | recommendation | none | - | - | - | 2613 | 200  | 결과 표 5개 | – | ✅ |
| B03 | 250만원 정도로 영상편집용 컴퓨터 맞춰줘 | recommendation | none | - | - | - | 2998 | 200  | 결과 표 6개 | – | ✅ |
| B04 | 발로란트 용도로 컴퓨터 견적 맞춰줘. | recommendation | none | - | - | - | 2344 | 200  | 결과 표 6개 | – | ✅ |
| B05 | 200만원~300만원 예산으로 컴퓨터 견적 맞춰줘. | recommendation | none | - | - | - | 2896 | 200  | 결과 표 6개 | – | ✅ |
| T01 | 주사율 240Hz 이상 OLED 모니터 | answerable | none | - | - | - | 1351 | 200  | 결과 표 62개 | – | ✅ |
| T14 | 32인치 4K 모니터 중 144Hz 이상 | answerable | none | - | - | - | 1493 | 200  | 결과 표 35개 | – | ✅ |
| T20 | 150만원으로 게임용 컴퓨터 맞춰줘 | recommendation | none | - | - | - | 2665 | 200  | 결과 표 6개 | – | ✅ |

## 난이도별 정확도

정답 = 정답 SQL 과 결과 키 일치(견적은 칸·호환·예산 검사 모두 통과). 거절·생성 실패·오류도 분모에 넣는다.

| 레벨 | 질문 | 정답 | 실행됐지만 오답 | 거절·실패 | **정답률** |
|---|---|---|---|---|---|
| Level 1 | 1 | 1 | 0 | 0 | **1/1 (100%)** |
| Level 3 | 7 | 5 | 2 | 0 | **5/7 (71%)** |
| 전체 | 8 | 6 | 2 | 0 | **6/8 (75%)** |

### 오류 사례

| 레벨 | ID | 질문 | 분류 | 행 | 내용 |
|---|---|---|---|---|---|
| 3 | B03 | 250만원 정도로 영상편집용 컴퓨터 맞춰줘 | 실행됐지만 오답 | 6 | 견적: 합계 1,656,000 ≥ 2,250,000 |
| 3 | B05 | 200만원~300만원 예산으로 컴퓨터 견적 맞춰줘. | 실행됐지만 오답 | 6 | 견적: 합계 1,719,000 ≥ 2,000,000 |

## 쿼리 품질

통과(200)한 질문의 SQL 을 모두 펼쳐 둔다. 질문 파일에 채점 기준(`sql_checks`, `gold`)이 있으면 점수를 매긴다.

| 지표 | 값 |
|---|---|
| 채점한 질문 | 8 |
| 규칙 통과 | 67/69 (97%) |
| 모든 규칙 통과한 질문 | 6/8 (75%) |
| **정답 결과 일치** | 2/2 (100%) |
| 평균 정밀도 / 재현율 | 1.00 / 1.00 (결과 키가 있는 2건) |

| ID | 질문 | 행 | 잘림 | 정답 행 | 정밀도 / 재현율 | 규칙 | 걸린 규칙 |
|---|---|---|---|---|---|---|---|
| B01 | 120만원으로 배그 돌릴 컴퓨터 맞춰줘 | 6 | - | - | - | 11/11 | ✅ |
| B02 | 70만원 이하 사무용 PC 견적, 그래픽카드 없이 | 5 | - | - | - | 9/9 | ✅ |
| B03 | 250만원 정도로 영상편집용 컴퓨터 맞춰줘 | 6 | - | - | - | 11/12 | 견적: 합계 1,656,000 ≥ 2,250,000 |
| B04 | 발로란트 용도로 컴퓨터 견적 맞춰줘. | 6 | - | - | - | 10/10 | ✅ |
| B05 | 200만원~300만원 예산으로 컴퓨터 견적 맞춰줘. | 6 | - | - | - | 11/12 | 견적: 합계 1,719,000 ≥ 2,000,000 |
| T01 | 주사율 240Hz 이상 OLED 모니터 | 62 | - | 62 | 1.0 / 1.0 | 2/2 | ✅ |
| T14 | 32인치 4K 모니터 중 144Hz 이상 | 35 | - | 35 | 1.0 / 1.0 | 2/2 | ✅ |
| T20 | 150만원으로 게임용 컴퓨터 맞춰줘 | 6 | - | - | - | 11/11 | ✅ |

### 통과한 질문의 SQL

#### B01 120만원으로 배그 돌릴 컴퓨터 맞춰줘

6행 · 생성 - ms (시도 -) · 실행 - ms · 규칙 11/11

```sql
WITH cpu AS (
    SELECT c.module_id
    FROM cpus c
    JOIN modules m ON m.module_id = c.module_id
    WHERE c.cores >= 4
    ORDER BY (m.price <= 200000) DESC,
             CASE WHEN m.price <= 200000 THEN m.performance_score END DESC,
             m.price ASC
    LIMIT 1
),
board AS (
    SELECT v.board_id AS module_id
    FROM v_cpu_board_compat v
    JOIN cpu ON cpu.module_id = v.cpu_id
    JOIN modules m ON m.module_id = v.board_id
    ORDER BY (m.price <= 120000) DESC,
             CASE WHEN m.price <= 120000 THEN m.performance_score END DESC,
             m.price ASC
    LIMIT 1
),
ram AS (
    SELECT v.ram_id AS module_id
    FROM v_ram_board_compat v
    JOIN board ON board.module_id = v.board_id
    JOIN rams r ON r.module_id = v.ram_id
    JOIN modules m ON m.module_id = v.ram_id
    WHERE r.capacity >= 16 AND r.package_count >= 2
    ORDER BY (m.price <= 120000) DESC,
             CASE WHEN m.price <= 120000 THEN m.performance_score END DESC,
             m.price ASC
    LIMIT 1
),
gpu AS (
    SELECT g.module_id
    FROM graphic_cards g
    JOIN modules m ON m.module_id = g.module_id
    WHERE g.memory_capacity >= 3
    ORDER BY (m.price <= 400000) DESC,
             CASE WHEN m.price <= 400000 THEN m.performance_score END DESC,
             m.price ASC
    LIMIT 1
),
psu AS (
    SELECT v.power_id AS module_id
    FROM v_gpu_power_compat v
    JOIN gpu ON gpu.module_id = v.gpu_id
    JOIN modules m ON m.module_id = v.power_id
    ORDER BY (m.price <= 80000) DESC,
             CASE WHEN m.price <= 80000 THEN m.performance_score END DESC,
             m.price ASC
    LIMIT 1
),
ssd AS (
    SELECT s.module_id
    FROM ssds s
    JOIN modules m ON m.module_id = s.module_id
    WHERE s.capacity >= 30
    ORDER BY (m.price <= 80000) DESC,
             CASE WHEN m.price <= 80000 THEN m.performance_score END DESC,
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
       m.module_id,
       m.category_id,
       m.name,
       m.brand,
       m.price,
       m.performance_score,
       m.image_url,
       SUM(m.price) OVER () AS total_price
FROM picked p
JOIN modules m ON m.module_id = p.module_id
JOIN categories ct ON ct.category_id = m.category_id
ORDER BY m.category_id
```

#### B02 70만원 이하 사무용 PC 견적, 그래픽카드 없이

5행 · 생성 - ms (시도 -) · 실행 - ms · 규칙 9/9

```sql
WITH cpu AS (
  SELECT c.module_id
  FROM cpus c
  JOIN modules m ON m.module_id = c.module_id
  WHERE c.has_graphics = 1
    AND m.price <= 210000
  ORDER BY (m.price <= 210000) DESC,
           CASE WHEN m.price <= 210000 THEN m.performance_score END DESC,
           m.price ASC
  LIMIT 1
),
board AS (
  SELECT v.board_id AS module_id
  FROM v_cpu_board_compat v
  JOIN cpu ON cpu.module_id = v.cpu_id
  JOIN main_boards mb ON mb.module_id = v.board_id
  JOIN modules m ON m.module_id = v.board_id
  WHERE mb.has_video_output = 1
    AND m.price <= 175000
  ORDER BY (m.price <= 175000) DESC,
           CASE WHEN m.price <= 175000 THEN m.performance_score END DESC,
           m.price ASC
  LIMIT 1
),
ram AS (
  SELECT v.ram_id AS module_id
  FROM v_ram_board_compat v
  JOIN board ON board.module_id = v.board_id
  JOIN rams r ON r.module_id = v.ram_id
  JOIN modules m ON m.module_id = v.ram_id
  WHERE m.price <= 140000
  ORDER BY (m.price <= 140000) DESC,
           CASE WHEN m.price <= 140000 THEN m.performance_score END DESC,
           m.price ASC
  LIMIT 1
),
psu AS (
  SELECT p.module_id
  FROM power p
  JOIN modules m ON m.module_id = p.module_id
  WHERE m.price <= 70000
  ORDER BY (m.price <= 70000) DESC,
           CASE WHEN m.price <= 70000 THEN m.performance_score END DESC,
           m.price ASC
  LIMIT 1
),
ssd AS (
  SELECT s.module_id
  FROM ssds s
  JOIN modules m ON m.module_id = s.module_id
  WHERE s.capacity >= 256
    AND m.price <= 105000
  ORDER BY (m.price <= 105000) DESC,
           CASE WHEN m.price <= 105000 THEN m.performance_score END DESC,
           m.price ASC
  LIMIT 1
),
picked AS (
  SELECT module_id FROM cpu
  UNION ALL SELECT module_id FROM board
  UNION ALL SELECT module_id FROM ram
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

#### B03 250만원 정도로 영상편집용 컴퓨터 맞춰줘

6행 · 생성 - ms (시도 -) · 실행 - ms · 규칙 11/12

```sql
WITH cpu AS (
  SELECT c.module_id
  FROM cpus c
  JOIN modules m ON m.module_id = c.module_id
  WHERE c.cores >= 8
  ORDER BY (m.price <= 550000) DESC,
           CASE WHEN m.price <= 550000 THEN m.performance_score END DESC,
           m.price ASC
  LIMIT 1
),
board AS (
  SELECT v.board_id AS module_id
  FROM v_cpu_board_compat v
  JOIN cpu ON cpu.module_id = v.cpu_id
  JOIN modules m ON m.module_id = v.board_id
  ORDER BY (m.price <= 200000) DESC,
           CASE WHEN m.price <= 200000 THEN m.performance_score END DESC,
           m.price ASC
  LIMIT 1
),
ram AS (
  SELECT v.ram_id AS module_id
  FROM v_ram_board_compat v
  JOIN board ON board.module_id = v.board_id
  JOIN rams r ON r.module_id = v.ram_id
  JOIN modules m ON m.module_id = v.ram_id
  WHERE r.capacity >= 32 AND r.package_count >= 2
  ORDER BY (m.price <= 250000) DESC,
           CASE WHEN m.price <= 250000 THEN m.performance_score END DESC,
           m.price ASC
  LIMIT 1
),
gpu AS (
  SELECT g.module_id
  FROM graphic_cards g
  JOIN modules m ON m.module_id = g.module_id
  WHERE g.memory_capacity >= 8
  ORDER BY (m.price <= 750000) DESC,
           CASE WHEN m.price <= 750000 THEN m.performance_score END DESC,
           m.price ASC
  LIMIT 1
),
psu AS (
  SELECT v.power_id AS module_id
  FROM v_gpu_power_compat v
  JOIN gpu ON gpu.module_id = v.gpu_id
  JOIN modules m ON m.module_id = v.power_id
  ORDER BY (m.price <= 200000) DESC,
           CASE WHEN m.price <= 200000 THEN m.performance_score END DESC,
           m.price ASC
  LIMIT 1
),
ssd AS (
  SELECT s.module_id
  FROM ssds s
  JOIN modules m ON m.module_id = s.module_id
  WHERE s.capacity >= 500
  ORDER BY (m.price <= 250000) DESC,
           CASE WHEN m.price <= 250000 THEN m.performance_score END DESC,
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

- 걸린 규칙: 견적: 합계 1,656,000 ≥ 2,250,000

#### B04 발로란트 용도로 컴퓨터 견적 맞춰줘.

6행 · 생성 - ms (시도 -) · 실행 - ms · 규칙 10/10

```sql
WITH cpu AS (
    SELECT c.module_id
    FROM cpus c
    JOIN modules m ON m.module_id = c.module_id
    WHERE c.cores >= 2
    ORDER BY m.price ASC
    LIMIT 1
),
board AS (
    SELECT v.board_id AS module_id
    FROM v_cpu_board_compat v
    JOIN cpu ON cpu.module_id = v.cpu_id
    JOIN modules m ON m.module_id = v.board_id
    ORDER BY m.price ASC
    LIMIT 1
),
ram AS (
    SELECT v.ram_id AS module_id
    FROM v_ram_board_compat v
    JOIN board ON board.module_id = v.board_id
    JOIN rams r ON r.module_id = v.ram_id
    JOIN modules m ON m.module_id = v.ram_id
    WHERE r.capacity >= 4
    ORDER BY m.price ASC
    LIMIT 1
),
gpu AS (
    SELECT g.module_id
    FROM graphic_cards g
    JOIN modules m ON m.module_id = g.module_id
    WHERE g.memory_capacity >= 1
    ORDER BY m.price ASC
    LIMIT 1
),
psu AS (
    SELECT v.power_id AS module_id
    FROM v_gpu_power_compat v
    JOIN gpu ON gpu.module_id = v.gpu_id
    JOIN modules m ON m.module_id = v.power_id
    ORDER BY m.price ASC
    LIMIT 1
),
ssd AS (
    SELECT s.module_id
    FROM ssds s
    JOIN modules m ON m.module_id = s.module_id
    ORDER BY m.price ASC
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
       m.module_id,
       m.category_id,
       m.name,
       m.brand,
       m.price,
       m.performance_score,
       m.image_url,
       SUM(m.price) OVER () AS total_price
FROM picked p
JOIN modules m ON m.module_id = p.module_id
JOIN categories ct ON ct.category_id = m.category_id
ORDER BY m.category_id
```

#### B05 200만원~300만원 예산으로 컴퓨터 견적 맞춰줘.

6행 · 생성 - ms (시도 -) · 실행 - ms · 규칙 11/12

```sql
WITH
cpu AS (
    SELECT c.module_id
    FROM cpus c
    JOIN modules m ON m.module_id = c.module_id
    ORDER BY (m.price <= 500000) DESC,
             CASE WHEN m.price <= 500000 THEN m.performance_score END DESC,
             m.price ASC
    LIMIT 1
),
board AS (
    SELECT v.board_id AS module_id
    FROM v_cpu_board_compat v
    JOIN cpu ON cpu.module_id = v.cpu_id
    JOIN modules m ON m.module_id = v.board_id
    ORDER BY (m.price <= 500000) DESC,
             CASE WHEN m.price <= 500000 THEN m.performance_score END DESC,
             m.price ASC
    LIMIT 1
),
ram AS (
    SELECT v.ram_id AS module_id
    FROM v_ram_board_compat v
    JOIN board ON board.module_id = v.board_id
    JOIN modules m ON m.module_id = v.ram_id
    ORDER BY (m.price <= 500000) DESC,
             CASE WHEN m.price <= 500000 THEN m.performance_score END DESC,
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
    ORDER BY (m.price <= 500000) DESC,
             CASE WHEN m.price <= 500000 THEN m.performance_score END DESC,
             m.price ASC
    LIMIT 1
),
ssd AS (
    SELECT s.module_id
    FROM ssds s
    JOIN modules m ON m.module_id = s.module_id
    ORDER BY (m.price <= 500000) DESC,
             CASE WHEN m.price <= 500000 THEN m.performance_score END DESC,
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

- 걸린 규칙: 견적: 합계 1,719,000 ≥ 2,000,000

#### T01 주사율 240Hz 이상 OLED 모니터

62행 · 생성 - ms (시도 -) · 실행 - ms · 규칙 2/2

```sql
SELECT m.*, mo.screen_size, mo.resolution, mo.panel_type, mo.refresh_rate, mo.aspect_ratio FROM modules m JOIN monitors mo ON mo.module_id = m.module_id WHERE mo.refresh_rate >= 240 AND mo.panel_type = 'OLED' ORDER BY m.price ASC
```

#### T14 32인치 4K 모니터 중 144Hz 이상

35행 · 생성 - ms (시도 -) · 실행 - ms · 규칙 2/2

```sql
SELECT m.*, mo.screen_size, mo.resolution, mo.refresh_rate, mo.panel_type, mo.aspect_ratio FROM modules m JOIN monitors mo ON mo.module_id = m.module_id WHERE mo.screen_size >= 31.8 AND mo.screen_size < 33 AND mo.resolution LIKE '%3840x2160%' AND mo.refresh_rate >= 144 ORDER BY m.price ASC
```

#### T20 150만원으로 게임용 컴퓨터 맞춰줘

6행 · 생성 - ms (시도 -) · 실행 - ms · 규칙 11/11

```sql
WITH cpu AS (
    SELECT c.module_id
    FROM cpus c
    JOIN modules m ON m.module_id = c.module_id
    WHERE m.price <= 300000
    ORDER BY (m.price <= 300000) DESC, m.performance_score DESC, m.price ASC
    LIMIT 1
),
board AS (
    SELECT v.board_id AS module_id
    FROM v_cpu_board_compat v
    JOIN cpu ON cpu.module_id = v.cpu_id
    JOIN modules m ON m.module_id = v.board_id
    LEFT JOIN v_cpu_board_warnings w ON w.cpu_id = v.cpu_id AND w.board_id = v.board_id
    WHERE m.price <= 150000
    ORDER BY (m.price <= 150000) DESC, w.warning_code IS NOT NULL, m.performance_score DESC, m.price ASC
    LIMIT 1
),
ram AS (
    SELECT v.ram_id AS module_id
    FROM v_ram_board_compat v
    JOIN board ON board.module_id = v.board_id
    JOIN modules m ON m.module_id = v.ram_id
    JOIN rams r ON r.module_id = v.ram_id
    WHERE r.capacity >= 16
      AND m.price <= 150000
    ORDER BY (m.price <= 150000) DESC, m.performance_score DESC, m.price ASC
    LIMIT 1
),
gpu AS (
    SELECT g.module_id
    FROM graphic_cards g
    JOIN modules m ON m.module_id = g.module_id
    WHERE m.price <= 600000
    ORDER BY (m.price <= 600000) DESC, m.performance_score DESC, m.price ASC
    LIMIT 1
),
psu AS (
    SELECT v.power_id AS module_id
    FROM v_gpu_power_compat v
    JOIN gpu ON gpu.module_id = v.gpu_id
    JOIN modules m ON m.module_id = v.power_id
    WHERE m.price <= 100000
    ORDER BY (m.price <= 100000) DESC, m.performance_score DESC, m.price ASC
    LIMIT 1
),
ssd AS (
    SELECT s.module_id
    FROM ssds s
    JOIN modules m ON m.module_id = s.module_id
    WHERE m.price <= 200000
    ORDER BY (m.price <= 200000) DESC, m.performance_score DESC, m.price ASC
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
       m.module_id,
       m.category_id,
       m.name,
       m.brand,
       m.price,
       m.performance_score,
       m.image_url,
       SUM(m.price) OVER () AS total_price
FROM picked p
JOIN modules m ON m.module_id = p.module_id
JOIN categories ct ON ct.category_id = m.category_id
ORDER BY m.category_id
```

## 질문별 상세

<details><summary><b>B01</b> 120만원으로 배그 돌릴 컴퓨터 맞춰줘 — pass · 결과 표 6개</summary>

- 의도: [10차 재확인 · 홀드아웃 아님] 9차 60초 타임아웃 (8차 유일한 통과 견적)
- 요청: `{"question": "120만원으로 배그 돌릴 컴퓨터 맞춰줘", "userId": 2}`
- 판정: {"status": "none"}
- 응답: HTTP 200, code -, message -
- 시간: 총 3721 ms = 판정 - + 생성 - + 실행 - ms (+ 그 밖의 오버헤드)
- 내역 기록: 정상 · {"query_id": "1063", "user_id": "2", "status": "SUCCESS", "verdict": "recommendation", "verdict_confidence": "0.950", "retry_count": "1", "latency_ms": "3707"}
- 결과: 6행, 컬럼 category_name, module_id, category_id, name, brand, price, performance_score, image_url, total_price

```sql
WITH cpu AS (
    SELECT c.module_id
    FROM cpus c
    JOIN modules m ON m.module_id = c.module_id
    WHERE c.cores >= 4
    ORDER BY (m.price <= 200000) DESC,
             CASE WHEN m.price <= 200000 THEN m.performance_score END DESC,
             m.price ASC
    LIMIT 1
),
board AS (
    SELECT v.board_id AS module_id
    FROM v_cpu_board_compat v
    JOIN cpu ON cpu.module_id = v.cpu_id
    JOIN modules m ON m.module_id = v.board_id
    ORDER BY (m.price <= 120000) DESC,
             CASE WHEN m.price <= 120000 THEN m.performance_score END DESC,
             m.price ASC
    LIMIT 1
),
ram AS (
    SELECT v.ram_id AS module_id
    FROM v_ram_board_compat v
    JOIN board ON board.module_id = v.board_id
    JOIN rams r ON r.module_id = v.ram_id
    JOIN modules m ON m.module_id = v.ram_id
    WHERE r.capacity >= 16 AND r.package_count >= 2
    ORDER BY (m.price <= 120000) DESC,
             CASE WHEN m.price <= 120000 THEN m.performance_score END DESC,
             m.price ASC
    LIMIT 1
),
gpu AS (
    SELECT g.module_id
    FROM graphic_cards g
    JOIN modules m ON m.module_id = g.module_id
    WHERE g.memory_capacity >= 3
    ORDER BY (m.price <= 400000) DESC,
             CASE WHEN m.price <= 400000 THEN m.performance_score END DESC,
             m.price ASC
    LIMIT 1
),
psu AS (
    SELECT v.power_id AS module_id
    FROM v_gpu_power_compat v
    JOIN gpu ON gpu.module_id = v.gpu_id
    JOIN modules m ON m.module_id = v.power_id
    ORDER BY (m.price <= 80000) DESC,
             CASE WHEN m.price <= 80000 THEN m.performance_score END DESC,
             m.price ASC
    LIMIT 1
),
ssd AS (
    SELECT s.module_id
    FROM ssds s
    JOIN modules m ON m.module_id = s.module_id
    WHERE s.capacity >= 30
    ORDER BY (m.price <= 80000) DESC,
             CASE WHEN m.price <= 80000 THEN m.performance_score END DESC,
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
       m.module_id,
       m.category_id,
       m.name,
       m.brand,
       m.price,
       m.performance_score,
       m.image_url,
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
  "module_id": 1366,
  "category_id": 1,
  "name": "AMD 라이젠7 5700X (벌크)",
  "brand": "AMD",
  "price": 185000,
  "performance_score": 26700,
  "image_url": null,
  "total_price": 833000
 },
 {
  "category_name": "MAINBOARD",
  "module_id": 1650,
  "category_id": 2,
  "name": "ASUS PRIME A520M-E (병행수입)",
  "brand": "ASUS",
  "price": 73000,
  "performance_score": null,
  "image_url": null,
  "total_price": 833000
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
  "total_price": 833000
 },
 {
  "category_name": "GPU",
  "module_id": 1983,
  "category_id": 4,
  "name": "MSI 지포스 RTX 4060 벤투스 2X OC 8GB (병행수입)",
  "brand": "MSI",
  "price": 383000,
  "performance_score": 19572,
  "image_url": null,
  "total_price": 833000
 },
 {
  "category_name": "POWER",
  "module_id": 601,
  "category_id": 5,
  "name": "마이크로닉스 Classic II 풀체인지 600W 80PLUS BRONZE",
  "brand": "마이크로닉스",
  "price": 65000,
  "performance_score": 85,
  "image_url": null,
  "total_price": 833000
 }
]
```

</details>

<details><summary><b>B02</b> 70만원 이하 사무용 PC 견적, 그래픽카드 없이 — pass · 결과 표 5개</summary>

- 의도: [10차 재확인 · 홀드아웃 아님] 9차 생성 실패 (CAST AS INTEGER)
- 요청: `{"question": "70만원 이하 사무용 PC 견적, 그래픽카드 없이", "userId": 2}`
- 판정: {"status": "none"}
- 응답: HTTP 200, code -, message -
- 시간: 총 2613 ms = 판정 - + 생성 - + 실행 - ms (+ 그 밖의 오버헤드)
- 내역 기록: 정상 · {"query_id": "1064", "user_id": "2", "status": "SUCCESS", "verdict": "recommendation", "verdict_confidence": "0.960", "retry_count": "1", "latency_ms": "2599"}
- 결과: 5행, 컬럼 category_name, module_id, category_id, name, brand, price, performance_score, image_url, total_price

```sql
WITH cpu AS (
  SELECT c.module_id
  FROM cpus c
  JOIN modules m ON m.module_id = c.module_id
  WHERE c.has_graphics = 1
    AND m.price <= 210000
  ORDER BY (m.price <= 210000) DESC,
           CASE WHEN m.price <= 210000 THEN m.performance_score END DESC,
           m.price ASC
  LIMIT 1
),
board AS (
  SELECT v.board_id AS module_id
  FROM v_cpu_board_compat v
  JOIN cpu ON cpu.module_id = v.cpu_id
  JOIN main_boards mb ON mb.module_id = v.board_id
  JOIN modules m ON m.module_id = v.board_id
  WHERE mb.has_video_output = 1
    AND m.price <= 175000
  ORDER BY (m.price <= 175000) DESC,
           CASE WHEN m.price <= 175000 THEN m.performance_score END DESC,
           m.price ASC
  LIMIT 1
),
ram AS (
  SELECT v.ram_id AS module_id
  FROM v_ram_board_compat v
  JOIN board ON board.module_id = v.board_id
  JOIN rams r ON r.module_id = v.ram_id
  JOIN modules m ON m.module_id = v.ram_id
  WHERE m.price <= 140000
  ORDER BY (m.price <= 140000) DESC,
           CASE WHEN m.price <= 140000 THEN m.performance_score END DESC,
           m.price ASC
  LIMIT 1
),
psu AS (
  SELECT p.module_id
  FROM power p
  JOIN modules m ON m.module_id = p.module_id
  WHERE m.price <= 70000
  ORDER BY (m.price <= 70000) DESC,
           CASE WHEN m.price <= 70000 THEN m.performance_score END DESC,
           m.price ASC
  LIMIT 1
),
ssd AS (
  SELECT s.module_id
  FROM ssds s
  JOIN modules m ON m.module_id = s.module_id
  WHERE s.capacity >= 256
    AND m.price <= 105000
  ORDER BY (m.price <= 105000) DESC,
           CASE WHEN m.price <= 105000 THEN m.performance_score END DESC,
           m.price ASC
  LIMIT 1
),
picked AS (
  SELECT module_id FROM cpu
  UNION ALL SELECT module_id FROM board
  UNION ALL SELECT module_id FROM ram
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
  "module_id": 1369,
  "category_id": 1,
  "name": "AMD 라이젠7 5700G (병행수입)",
  "brand": "AMD",
  "price": 199000,
  "performance_score": 24500,
  "image_url": null,
  "total_price": 483000
 },
 {
  "category_name": "MAINBOARD",
  "module_id": 1650,
  "category_id": 2,
  "name": "ASUS PRIME A520M-E (병행수입)",
  "brand": "ASUS",
  "price": 73000,
  "performance_score": null,
  "image_url": null,
  "total_price": 483000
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
  "total_price": 483000
 },
 {
  "category_name": "POWER",
  "module_id": 601,
  "category_id": 5,
  "name": "마이크로닉스 Classic II 풀체인지 600W 80PLUS BRONZE",
  "brand": "마이크로닉스",
  "price": 65000,
  "performance_score": 85,
  "image_url": null,
  "total_price": 483000
 },
 {
  "category_name": "SSD",
  "module_id": 2465,
  "category_id": 6,
  "name": "TeamGroup MP44 M.2 NVMe 1TB (벌크)",
  "brand": "TeamGroup",
  "price": 97000,
  "performance_score": 44460,
  "image_url": null,
  "total_price": 483000
 }
]
```

</details>

<details><summary><b>B03</b> 250만원 정도로 영상편집용 컴퓨터 맞춰줘 — pass · 결과 표 6개</summary>

- 의도: [10차 재확인 · 홀드아웃 아님] 9차 60초 타임아웃
- 요청: `{"question": "250만원 정도로 영상편집용 컴퓨터 맞춰줘", "userId": 2}`
- 판정: {"status": "none"}
- 응답: HTTP 200, code -, message -
- 시간: 총 2998 ms = 판정 - + 생성 - + 실행 - ms (+ 그 밖의 오버헤드)
- 내역 기록: 정상 · {"query_id": "1065", "user_id": "2", "status": "SUCCESS", "verdict": "recommendation", "verdict_confidence": "0.980", "retry_count": "1", "latency_ms": "2985"}
- 결과: 6행, 컬럼 category_name, module_id, category_id, name, brand, price, performance_score, image_url, total_price

```sql
WITH cpu AS (
  SELECT c.module_id
  FROM cpus c
  JOIN modules m ON m.module_id = c.module_id
  WHERE c.cores >= 8
  ORDER BY (m.price <= 550000) DESC,
           CASE WHEN m.price <= 550000 THEN m.performance_score END DESC,
           m.price ASC
  LIMIT 1
),
board AS (
  SELECT v.board_id AS module_id
  FROM v_cpu_board_compat v
  JOIN cpu ON cpu.module_id = v.cpu_id
  JOIN modules m ON m.module_id = v.board_id
  ORDER BY (m.price <= 200000) DESC,
           CASE WHEN m.price <= 200000 THEN m.performance_score END DESC,
           m.price ASC
  LIMIT 1
),
ram AS (
  SELECT v.ram_id AS module_id
  FROM v_ram_board_compat v
  JOIN board ON board.module_id = v.board_id
  JOIN rams r ON r.module_id = v.ram_id
  JOIN modules m ON m.module_id = v.ram_id
  WHERE r.capacity >= 32 AND r.package_count >= 2
  ORDER BY (m.price <= 250000) DESC,
           CASE WHEN m.price <= 250000 THEN m.performance_score END DESC,
           m.price ASC
  LIMIT 1
),
gpu AS (
  SELECT g.module_id
  FROM graphic_cards g
  JOIN modules m ON m.module_id = g.module_id
  WHERE g.memory_capacity >= 8
  ORDER BY (m.price <= 750000) DESC,
           CASE WHEN m.price <= 750000 THEN m.performance_score END DESC,
           m.price ASC
  LIMIT 1
),
psu AS (
  SELECT v.power_id AS module_id
  FROM v_gpu_power_compat v
  JOIN gpu ON gpu.module_id = v.gpu_id
  JOIN modules m ON m.module_id = v.power_id
  ORDER BY (m.price <= 200000) DESC,
           CASE WHEN m.price <= 200000 THEN m.performance_score END DESC,
           m.price ASC
  LIMIT 1
),
ssd AS (
  SELECT s.module_id
  FROM ssds s
  JOIN modules m ON m.module_id = s.module_id
  WHERE s.capacity >= 500
  ORDER BY (m.price <= 250000) DESC,
           CASE WHEN m.price <= 250000 THEN m.performance_score END DESC,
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
  "module_id": 1301,
  "category_id": 1,
  "name": "인텔 코어 i7-14700K (병행수입)",
  "brand": "인텔",
  "price": 482000,
  "performance_score": 51906,
  "image_url": null,
  "total_price": 1656000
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
  "total_price": 1656000
 },
 {
  "category_name": "RAM",
  "module_id": 1869,
  "category_id": 3,
  "name": "TeamGroup T-Force Delta RGB DDR4-3600 CL18 32GB(16Gx2) (벌크)",
  "brand": "TeamGroup",
  "price": 92000,
  "performance_score": 57600,
  "image_url": null,
  "total_price": 1656000
 },
 {
  "category_name": "GPU",
  "module_id": 2085,
  "category_id": 4,
  "name": "ASUS ROG STRIX 지포스 RTX 5060 Ti OC 8GB (병행수입)",
  "brand": "ASUS",
  "price": 624000,
  "performance_score": 24904,
  "image_url": null,
  "total_price": 1656000
 },
 {
  "category_name": "POWER",
  "module_id": 2178,
  "category_id": 5,
  "name": "Corsair SF600 (벌크)",
  "brand": "Corsair",
  "price": 185000,
  "performance_score": 92,
  "image_url": null,
  "total_price": 1656000
 }
]
```

</details>

<details><summary><b>B04</b> 발로란트 용도로 컴퓨터 견적 맞춰줘. — pass · 결과 표 6개</summary>

- 의도: [10차 재확인 · 홀드아웃 아님] 9차 60초 타임아웃 (간편 입력: 프로그램)
- 요청: `{"question": "발로란트 용도로 컴퓨터 견적 맞춰줘.", "programs": ["발로란트"], "userId": 2}`
- 판정: {"status": "none"}
- 응답: HTTP 200, code -, message -
- 시간: 총 2344 ms = 판정 - + 생성 - + 실행 - ms (+ 그 밖의 오버헤드)
- 내역 기록: 정상 · {"query_id": "1066", "user_id": "2", "status": "SUCCESS", "verdict": "recommendation", "verdict_confidence": "0.980", "retry_count": "1", "latency_ms": "2330"}
- 결과: 6행, 컬럼 category_name, module_id, category_id, name, brand, price, performance_score, image_url, total_price

```sql
WITH cpu AS (
    SELECT c.module_id
    FROM cpus c
    JOIN modules m ON m.module_id = c.module_id
    WHERE c.cores >= 2
    ORDER BY m.price ASC
    LIMIT 1
),
board AS (
    SELECT v.board_id AS module_id
    FROM v_cpu_board_compat v
    JOIN cpu ON cpu.module_id = v.cpu_id
    JOIN modules m ON m.module_id = v.board_id
    ORDER BY m.price ASC
    LIMIT 1
),
ram AS (
    SELECT v.ram_id AS module_id
    FROM v_ram_board_compat v
    JOIN board ON board.module_id = v.board_id
    JOIN rams r ON r.module_id = v.ram_id
    JOIN modules m ON m.module_id = v.ram_id
    WHERE r.capacity >= 4
    ORDER BY m.price ASC
    LIMIT 1
),
gpu AS (
    SELECT g.module_id
    FROM graphic_cards g
    JOIN modules m ON m.module_id = g.module_id
    WHERE g.memory_capacity >= 1
    ORDER BY m.price ASC
    LIMIT 1
),
psu AS (
    SELECT v.power_id AS module_id
    FROM v_gpu_power_compat v
    JOIN gpu ON gpu.module_id = v.gpu_id
    JOIN modules m ON m.module_id = v.power_id
    ORDER BY m.price ASC
    LIMIT 1
),
ssd AS (
    SELECT s.module_id
    FROM ssds s
    JOIN modules m ON m.module_id = s.module_id
    ORDER BY m.price ASC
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
       m.module_id,
       m.category_id,
       m.name,
       m.brand,
       m.price,
       m.performance_score,
       m.image_url,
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
  "module_id": 1328,
  "category_id": 1,
  "name": "인텔 셀러론 G6900 (병행수입)",
  "brand": "인텔",
  "price": 63000,
  "performance_score": 3800,
  "image_url": null,
  "total_price": 519000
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
  "total_price": 519000
 },
 {
  "category_name": "RAM",
  "module_id": 1702,
  "category_id": 3,
  "name": "삼성전자 DDR4-2666 8GB (벌크)",
  "brand": "삼성전자",
  "price": 25000,
  "performance_score": 21328,
  "image_url": null,
  "total_price": 519000
 },
 {
  "category_name": "GPU",
  "module_id": 1975,
  "category_id": 4,
  "name": "ASRock 인텔 Arc A750 Challenger OC 8GB (병행수입)",
  "brand": "ASRock",
  "price": 255000,
  "performance_score": 12515,
  "image_url": null,
  "total_price": 519000
 },
 {
  "category_name": "POWER",
  "module_id": 602,
  "category_id": 5,
  "name": "FSP HYPER K PRO 700W 80PLUS STANDARD",
  "brand": "FSP",
  "price": 62000,
  "performance_score": 80,
  "image_url": null,
  "total_price": 519000
 }
]
```

</details>

<details><summary><b>B05</b> 200만원~300만원 예산으로 컴퓨터 견적 맞춰줘. — pass · 결과 표 6개</summary>

- 의도: [10차 재확인 · 홀드아웃 아님] 9차 60초 타임아웃 (간편 입력: 예산 입력란)
- 요청: `{"question": "200만원~300만원 예산으로 컴퓨터 견적 맞춰줘.", "budgetMin": 2000000, "budgetMax": 3000000, "userId": 2}`
- 판정: {"status": "none"}
- 응답: HTTP 200, code -, message -
- 시간: 총 2896 ms = 판정 - + 생성 - + 실행 - ms (+ 그 밖의 오버헤드)
- 내역 기록: 정상 · {"query_id": "1067", "user_id": "2", "status": "SUCCESS", "verdict": "recommendation", "verdict_confidence": "0.980", "retry_count": "1", "latency_ms": "2862"}
- 결과: 6행, 컬럼 category_name, module_id, category_id, name, brand, price, performance_score, image_url, total_price

```sql
WITH
cpu AS (
    SELECT c.module_id
    FROM cpus c
    JOIN modules m ON m.module_id = c.module_id
    ORDER BY (m.price <= 500000) DESC,
             CASE WHEN m.price <= 500000 THEN m.performance_score END DESC,
             m.price ASC
    LIMIT 1
),
board AS (
    SELECT v.board_id AS module_id
    FROM v_cpu_board_compat v
    JOIN cpu ON cpu.module_id = v.cpu_id
    JOIN modules m ON m.module_id = v.board_id
    ORDER BY (m.price <= 500000) DESC,
             CASE WHEN m.price <= 500000 THEN m.performance_score END DESC,
             m.price ASC
    LIMIT 1
),
ram AS (
    SELECT v.ram_id AS module_id
    FROM v_ram_board_compat v
    JOIN board ON board.module_id = v.board_id
    JOIN modules m ON m.module_id = v.ram_id
    ORDER BY (m.price <= 500000) DESC,
             CASE WHEN m.price <= 500000 THEN m.performance_score END DESC,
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
    ORDER BY (m.price <= 500000) DESC,
             CASE WHEN m.price <= 500000 THEN m.performance_score END DESC,
             m.price ASC
    LIMIT 1
),
ssd AS (
    SELECT s.module_id
    FROM ssds s
    JOIN modules m ON m.module_id = s.module_id
    ORDER BY (m.price <= 500000) DESC,
             CASE WHEN m.price <= 500000 THEN m.performance_score END DESC,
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
  "module_id": 1301,
  "category_id": 1,
  "name": "인텔 코어 i7-14700K (병행수입)",
  "brand": "인텔",
  "price": 482000,
  "performance_score": 51906,
  "image_url": null,
  "total_price": 1719000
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
  "total_price": 1719000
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
  "total_price": 1719000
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
  "total_price": 1719000
 },
 {
  "category_name": "POWER",
  "module_id": 2252,
  "category_id": 5,
  "name": "be quiet! DARK POWER 13 850W TITANIUM (벌크)",
  "brand": "be quiet!",
  "price": 258000,
  "performance_score": 94,
  "image_url": null,
  "total_price": 1719000
 }
]
```

</details>

<details><summary><b>T01</b> 주사율 240Hz 이상 OLED 모니터 — pass · 결과 표 62개</summary>

- 의도: [10차 새 질문] L1 두 조건
- 요청: `{"question": "주사율 240Hz 이상 OLED 모니터", "userId": 2}`
- 판정: {"status": "none"}
- 응답: HTTP 200, code -, message -
- 시간: 총 1351 ms = 판정 - + 생성 - + 실행 - ms (+ 그 밖의 오버헤드)
- 내역 기록: 정상 · {"query_id": "1068", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.990", "retry_count": "1", "latency_ms": "1324"}
- 결과: 62행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, screen_size, resolution, panel_type, refresh_rate, aspect_ratio

```sql
SELECT m.*, mo.screen_size, mo.resolution, mo.panel_type, mo.refresh_rate, mo.aspect_ratio FROM modules m JOIN monitors mo ON mo.module_id = m.module_id WHERE mo.refresh_rate >= 240 AND mo.panel_type = 'OLED' ORDER BY m.price ASC
```

```json
[
 {
  "module_id": 1196,
  "category_id": 8,
  "name": "필립스 Evnia 27인치 QHD OLED 240Hz",
  "brand": "필립스",
  "price": 1126000,
  "performance_score": 885,
  "image_url": null,
  "screen_size": 27.0,
  "resolution": "QHD (2560x1440)",
  "panel_type": "OLED",
  "refresh_rate": 240,
  "aspect_ratio": "16:9"
 },
 {
  "module_id": 2994,
  "category_id": 8,
  "name": "필립스 Evnia 27인치 QHD OLED 240Hz 무결점",
  "brand": "필립스",
  "price": 1160000,
  "performance_score": 885,
  "image_url": null,
  "screen_size": 27.0,
  "resolution": "QHD (2560x1440)",
  "panel_type": "OLED",
  "refresh_rate": 240,
  "aspect_ratio": "16:9"
 },
 {
  "module_id": 1178,
  "category_id": 8,
  "name": "MSI MAG OLED 27인치 QHD OLED 240Hz",
  "brand": "MSI",
  "price": 1232000,
  "performance_score": 885,
  "image_url": null,
  "screen_size": 27.0,
  "resolution": "QHD (2560x1440)",
  "panel_type": "OLED",
  "refresh_rate": 240,
  "aspect_ratio": "16:9"
 },
 {
  "module_id": 2969,
  "category_id": 8,
  "name": "MSI MAG OLED 27인치 QHD OLED 240Hz 무결점",
  "brand": "MSI",
  "price": 1274000,
  "performance_score": 885,
  "image_url": null,
  "screen_size": 27.0,
  "resolution": "QHD (2560x1440)",
  "panel_type": "OLED",
  "refresh_rate": 240,
  "aspect_ratio": "16:9"
 },
 {
  "module_id": 2970,
  "category_id": 8,
  "name": "MSI MAG OLED 27인치 QHD OLED 240Hz (높낮이 조절)",
  "brand": "MSI",
  "price": 1281000,
  "performance_score": 885,
  "image_url": null,
  "screen_size": 27.0,
  "resolution": "QHD (2560x1440)",
  "panel_type": "OLED",
  "refresh_rate": 240,
  "aspect_ratio": "16:9"
 }
]
```

</details>

<details><summary><b>T14</b> 32인치 4K 모니터 중 144Hz 이상 — pass · 결과 표 35개</summary>

- 의도: [10차 새 질문] L3 인치 범위 + 해상도 별칭 (스키마 예시는 24·27인치만)
- 요청: `{"question": "32인치 4K 모니터 중 144Hz 이상", "userId": 2}`
- 판정: {"status": "none"}
- 응답: HTTP 200, code -, message -
- 시간: 총 1493 ms = 판정 - + 생성 - + 실행 - ms (+ 그 밖의 오버헤드)
- 내역 기록: 정상 · {"query_id": "1069", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.990", "retry_count": "1", "latency_ms": "1471"}
- 결과: 35행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, screen_size, resolution, refresh_rate, panel_type, aspect_ratio

```sql
SELECT m.*, mo.screen_size, mo.resolution, mo.refresh_rate, mo.panel_type, mo.aspect_ratio FROM modules m JOIN monitors mo ON mo.module_id = m.module_id WHERE mo.screen_size >= 31.8 AND mo.screen_size < 33 AND mo.resolution LIKE '%3840x2160%' AND mo.refresh_rate >= 144 ORDER BY m.price ASC
```

```json
[
 {
  "module_id": 1155,
  "category_id": 8,
  "name": "크로스오버 게이밍 32인치 4K IPS 144Hz",
  "brand": "크로스오버",
  "price": 498000,
  "performance_score": 1194,
  "image_url": null,
  "screen_size": 32.0,
  "resolution": "4K UHD (3840x2160)",
  "refresh_rate": 144,
  "panel_type": "IPS",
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
  "refresh_rate": 144,
  "panel_type": "IPS",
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
  "refresh_rate": 160,
  "panel_type": "IPS",
  "aspect_ratio": "16:9"
 },
 {
  "module_id": 2923,
  "category_id": 8,
  "name": "한성컴퓨터 TFG 32인치 4K IPS 160Hz 무결점",
  "brand": "한성컴퓨터",
  "price": 513000,
  "performance_score": 1327,
  "image_url": null,
  "screen_size": 32.0,
  "resolution": "4K UHD (3840x2160)",
  "refresh_rate": 160,
  "panel_type": "IPS",
  "aspect_ratio": "16:9"
 },
 {
  "module_id": 1083,
  "category_id": 8,
  "name": "LG전자 울트라기어 32인치 4K IPS 144Hz",
  "brand": "LG전자",
  "price": 660000,
  "performance_score": 1194,
  "image_url": null,
  "screen_size": 32.0,
  "resolution": "4K UHD (3840x2160)",
  "refresh_rate": 144,
  "panel_type": "IPS",
  "aspect_ratio": "16:9"
 }
]
```

</details>

<details><summary><b>T20</b> 150만원으로 게임용 컴퓨터 맞춰줘 — pass · 결과 표 6개</summary>

- 의도: [10차 새 질문] L3 견적 — 질문 문장의 예산
- 요청: `{"question": "150만원으로 게임용 컴퓨터 맞춰줘", "userId": 2}`
- 판정: {"status": "none"}
- 응답: HTTP 200, code -, message -
- 시간: 총 2665 ms = 판정 - + 생성 - + 실행 - ms (+ 그 밖의 오버헤드)
- 내역 기록: 정상 · {"query_id": "1070", "user_id": "2", "status": "SUCCESS", "verdict": "recommendation", "verdict_confidence": "0.980", "retry_count": "1", "latency_ms": "2652"}
- 결과: 6행, 컬럼 category_name, module_id, category_id, name, brand, price, performance_score, image_url, total_price

```sql
WITH cpu AS (
    SELECT c.module_id
    FROM cpus c
    JOIN modules m ON m.module_id = c.module_id
    WHERE m.price <= 300000
    ORDER BY (m.price <= 300000) DESC, m.performance_score DESC, m.price ASC
    LIMIT 1
),
board AS (
    SELECT v.board_id AS module_id
    FROM v_cpu_board_compat v
    JOIN cpu ON cpu.module_id = v.cpu_id
    JOIN modules m ON m.module_id = v.board_id
    LEFT JOIN v_cpu_board_warnings w ON w.cpu_id = v.cpu_id AND w.board_id = v.board_id
    WHERE m.price <= 150000
    ORDER BY (m.price <= 150000) DESC, w.warning_code IS NOT NULL, m.performance_score DESC, m.price ASC
    LIMIT 1
),
ram AS (
    SELECT v.ram_id AS module_id
    FROM v_ram_board_compat v
    JOIN board ON board.module_id = v.board_id
    JOIN modules m ON m.module_id = v.ram_id
    JOIN rams r ON r.module_id = v.ram_id
    WHERE r.capacity >= 16
      AND m.price <= 150000
    ORDER BY (m.price <= 150000) DESC, m.performance_score DESC, m.price ASC
    LIMIT 1
),
gpu AS (
    SELECT g.module_id
    FROM graphic_cards g
    JOIN modules m ON m.module_id = g.module_id
    WHERE m.price <= 600000
    ORDER BY (m.price <= 600000) DESC, m.performance_score DESC, m.price ASC
    LIMIT 1
),
psu AS (
    SELECT v.power_id AS module_id
    FROM v_gpu_power_compat v
    JOIN gpu ON gpu.module_id = v.gpu_id
    JOIN modules m ON m.module_id = v.power_id
    WHERE m.price <= 100000
    ORDER BY (m.price <= 100000) DESC, m.performance_score DESC, m.price ASC
    LIMIT 1
),
ssd AS (
    SELECT s.module_id
    FROM ssds s
    JOIN modules m ON m.module_id = s.module_id
    WHERE m.price <= 200000
    ORDER BY (m.price <= 200000) DESC, m.performance_score DESC, m.price ASC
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
       m.module_id,
       m.category_id,
       m.name,
       m.brand,
       m.price,
       m.performance_score,
       m.image_url,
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
  "total_price": 1246000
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
  "total_price": 1246000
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
  "total_price": 1246000
 },
 {
  "category_name": "GPU",
  "module_id": 1902,
  "category_id": 4,
  "name": "갤럭시 GALAX 지포스 RTX 5060 Ti EX 게이머 OC 8GB (병행수입)",
  "brand": "갤럭시",
  "price": 570000,
  "performance_score": 24734,
  "image_url": null,
  "total_price": 1246000
 },
 {
  "category_name": "POWER",
  "module_id": 601,
  "category_id": 5,
  "name": "마이크로닉스 Classic II 풀체인지 600W 80PLUS BRONZE",
  "brand": "마이크로닉스",
  "price": 65000,
  "performance_score": 85,
  "image_url": null,
  "total_price": 1246000
 }
]
```

</details>
