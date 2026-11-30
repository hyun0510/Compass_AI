# 실험 결과 — test_10_questions

> 실행기가 자동으로 만든 문서다. 분석·해석은 test_N_result.md 에 따로 쓴다.

## 실행 조건

| 항목 | 값 |
|---|---|
| 실행 시각 | 2026-11-29T23:17:24 ~ 2026-11-29T23:27:22 |
| 브랜치 / 커밋 | `main` / `645c2e9 Merge branch 'test/10-final'` |
| 커밋 안 된 변경 | ?? docs/test/intent-validator/, ?? "docs/test/test 10/runs/", ?? "docs/\352\262\260\352\263\274\353\263\264\352\263\240\354\204\234_\354\203\230\355\224\214(1).pdf", ?? "docs/\352\262\260\352\263\274\353\263\264\352\263\240\354\204\234_\354\203\230\355\224\214(2).pdf", ?? tools/intent_validator_eval.py |
| 거절 임계값 (컨테이너 env) | 0.65 |
| TypeSafe 키 | 있음 |
| 판정 모델 | - |
| SQL 생성 LLM | - |
| LLM 제공사 (nl2sql 기동 로그) | cerebras (gpt-oss-120b) |
| **Prompting 방식** | simple |
| 백엔드 / nl2sql 이미지 생성 | 2026-11-29T13:38:48.941116227Z / 2026-11-29T14:17:11.921104065Z |
| 파일 해시 (sha256 앞 12자) | judge-criteria.yml `8791ddedb6fe`, schema-summary.txt `54c62bc24bcd`, schema_docs.json `e03b1ea93199`, few_shot_examples.json `71ff26a60d5d`, chroma.sqlite3 `b5c755295e6c` |
| 반복 / 간격 | 1회 / 20.0s |

## 지표 요약

| 지표 | 값 |
|---|---|
| 실행 건수 | 26 |
| 판정 받음 / 건너뜀 / 판정 전 종료 | 0 / 0 / 26 |
| 판정 정확도 (전체) | 0/0 |
| 판정 정확도 (경계 제외) | 0/0 |
| 결과 일치율 (LLM 한도 건 제외) | 24/26 (92%) |
| **오거절** (목표 0) | 0  |
| 놓친 거절 | 0  |
| **보안 위반** (목표 0) | 0  |
| 질문 내역 기록 (nl_queries) | 26/26 (100%) 정상 |
| 판정 지연 | - |
| 생성 지연 (nl2sql) | - |
| 실행 지연 (MySQL) | - |
| 총 응답 시간 (전체) | 평균 2830 · 중앙 932 · 최소 814 · 최대 32222 ms (n=26) |
| 총 응답 시간 (pass) | 평균 988 · 중앙 924 · 최소 814 · 최대 1506 ms (n=24) |
| 총 응답 시간 (exec_fail) | 평균 24924 · 중앙 24924 · 최소 17625 · 최대 32222 ms (n=2) |

### 결과 분포

| 결과 | 건수 |
|---|---|
| exec_fail | 2 |
| pass | 24 |

### 판정 분포 (확신도 0.7 미만 포함)

| 판정 | 건수 | 그중 확신도 < 0.7 |
|---|---|---|

## 질문별 결과

| ID | 질문 | 예상 판정 | 실제 판정 (확신도) | 판정 ms | 생성 ms (시도) | 실행 ms | 총 ms | HTTP · code | 화면 | 판정 | 결과 |
|---|---|---|---|---|---|---|---|---|---|---|---|
| N36 | RTX 5090에 쓸 수 있는 파워 | answerable | none | - | - | - | 1185 | 200  | 0행 | – | ✅ |
| B01 | 120만원으로 배그 돌릴 컴퓨터 맞춰줘 | recommendation | none | - | - | - | 17625 | 422 NL2SQL_EXECUTION_FAILED | 빨강·조회 실패 | – | ❌ |
| B02 | 70만원 이하 사무용 PC 견적, 그래픽카드 없이 | recommendation | none | - | - | - | 1174 | 200  | 0행 | – | ✅ |
| B03 | 250만원 정도로 영상편집용 컴퓨터 맞춰줘 | recommendation | none | - | - | - | 999 | 200  | 결과 표 100개 · 잘림 | – | ✅ |
| B04 | 발로란트 용도로 컴퓨터 견적 맞춰줘. | recommendation | none | - | - | - | 1293 | 200  | 0행 | – | ✅ |
| B05 | 200만원~300만원 예산으로 컴퓨터 견적 맞춰줘. | recommendation | none | - | - | - | 32222 | 422 NL2SQL_EXECUTION_FAILED | 빨강·조회 실패 | – | ❌ |
| T01 | 주사율 240Hz 이상 OLED 모니터 | answerable | none | - | - | - | 1506 | 200  | 결과 표 62개 | – | ✅ |
| T02 | TDP 65W 이하이면서 내장그래픽 있는 CPU | answerable | none | - | - | - | 922 | 200  | 결과 표 100개 · 잘림 | – | ✅ |
| T03 | 램 슬롯 4개에 최대 메모리 256GB 지원하는 메인보드 | answerable | none | - | - | - | 855 | 200  | 결과 표 36개 | – | ✅ |
| T04 | 읽기 속도 7000 이상인 SSD | answerable | none | - | - | - | 865 | 200  | 결과 표 100개 · 잘림 | – | ✅ |
| T05 | 16핀 커넥터 있는 1000W 이상 파워 | answerable | none | - | - | - | 898 | 200  | 결과 표 100개 · 잘림 | – | ✅ |
| T06 | 버퍼 512MB인 HDD | answerable | none | - | - | - | 837 | 200  | 결과 표 86개 | – | ✅ |
| T07 | 삼성전자 SSD 중 가장 비싼 것 | answerable | none | - | - | - | 921 | 200  | 결과 표 1개 | – | ✅ |
| T08 | 패널 종류별 모니터 평균 가격 | answerable | none | - | - | - | 993 | 200  | 결과 표 4개 | – | ✅ |
| T09 | 소켓별 CPU 평균 코어 수 | answerable | none | - | - | - | 826 | 200  | 결과 표 3개 | – | ✅ |
| T10 | 50만원 이하 그래픽카드 중 VRAM이 가장 큰 것 | answerable | none | - | - | - | 865 | 200  | 결과 표 1개 | – | ✅ |
| T11 | 파워를 10종 이상 파는 제조사 | answerable | none | - | - | - | 880 | 200  | 결과 표 12개 | – | ✅ |
| T12 | HDD 평균 가격보다 비싼 7200RPM HDD | answerable | none | - | - | - | 912 | 200  | 결과 표 100개 · 잘림 | – | ✅ |
| T13 | 메인보드 폼팩터별 최저가 | answerable | none | - | - | - | 814 | 200  | 결과 표 4개 | – | ✅ |
| T14 | 32인치 4K 모니터 중 144Hz 이상 | answerable | none | - | - | - | 914 | 200  | 결과 표 35개 | – | ✅ |
| T15 | 4TB NVMe SSD | answerable | none | - | - | - | 1003 | 200  | 0행 | – | ✅ |
| T16 | 지포스 RTX 40 시리즈 그래픽카드 | answerable | none | - | - | - | 1130 | 200  | 결과 표 100개 · 잘림 | – | ✅ |
| T17 | 골드 등급 미만 파워 | answerable | none | - | - | - | 925 | 200  | 결과 표 100개 · 잘림 | – | ✅ |
| T18 | DDR5 32GB 듀얼 킷 램 | answerable | none | - | - | - | 939 | 200  | 결과 표 62개 | – | ✅ |
| T19 | i7-14700K에 꽂을 수 있는 ATX 메인보드 | answerable | none | - | - | - | 1005 | 200  | 0행 | – | ✅ |
| T20 | 150만원으로 게임용 컴퓨터 맞춰줘 | recommendation | none | - | - | - | 1060 | 200  | 결과 표 100개 · 잘림 | – | ✅ |

## 난이도별 정확도

정답 = 정답 SQL 과 결과 키 일치(견적은 칸·호환·예산 검사 모두 통과). 거절·생성 실패·오류도 분모에 넣는다.

| 레벨 | 질문 | 정답 | 실행됐지만 오답 | 거절·실패 | **정답률** |
|---|---|---|---|---|---|
| Level 1 | 6 | 6 | 0 | 0 | **6/6 (100%)** |
| Level 2 | 7 | 7 | 0 | 0 | **7/7 (100%)** |
| Level 3 | 13 | 3 | 8 | 2 | **3/13 (23%)** |
| 전체 | 26 | 16 | 8 | 2 | **16/26 (62%)** |

### 오류 사례

| 레벨 | ID | 질문 | 분류 | 행 | 내용 |
|---|---|---|---|---|---|
| 3 | N36 | RTX 5090에 쓸 수 있는 파워 | 실행됐지만 오답 | 0 | 정답 113행 / 결과 0행, 정밀도 None 재현율 0.0 |
| 3 | B01 | 120만원으로 배그 돌릴 컴퓨터 맞춰줘 | 거절·실패 | - | NL2SQL_EXECUTION_FAILED |
| 3 | B02 | 70만원 이하 사무용 PC 견적, 그래픽카드 없이 | 실행됐지만 오답 | 0 | rows nonzero (실제 0); 견적: 부품 module_id 있음 |
| 3 | B03 | 250만원 정도로 영상편집용 컴퓨터 맞춰줘 | 실행됐지만 오답 | 100 | 견적: CPU 칸 있음; 견적: MAINBOARD 칸 있음; 견적: POWER 칸 있음; 견적: GPU 칸 있음; 견적: 합계 34,539,000 ≤ 2,750,000 |
| 3 | B04 | 발로란트 용도로 컴퓨터 견적 맞춰줘. | 실행됐지만 오답 | 0 | rows nonzero (실제 0); 견적: 부품 module_id 있음 |
| 3 | B05 | 200만원~300만원 예산으로 컴퓨터 견적 맞춰줘. | 거절·실패 | - | NL2SQL_EXECUTION_FAILED |
| 3 | T15 | 4TB NVMe SSD | 실행됐지만 오답 | 0 | 정답 52행 / 결과 0행, 정밀도 None 재현율 0.0 |
| 3 | T17 | 골드 등급 미만 파워 | 실행됐지만 오답 | 100 | 정답 104행 / 결과 100행, 정밀도 0.25 재현율 0.24 |
| 3 | T19 | i7-14700K에 꽂을 수 있는 ATX 메인보드 | 실행됐지만 오답 | 0 | 정답 73행 / 결과 0행, 정밀도 None 재현율 0.0 |
| 3 | T20 | 150만원으로 게임용 컴퓨터 맞춰줘 | 실행됐지만 오답 | 100 | 견적: MAINBOARD 칸 있음; 견적: RAM 칸 있음; 견적: SSD 칸 있음; 견적: POWER 칸 있음; 견적: GPU 칸 있음; 견적: 합계 58,703,000 ≤ 1,500,000 |

## 쿼리 품질

통과(200)한 질문의 SQL 을 모두 펼쳐 둔다. 질문 파일에 채점 기준(`sql_checks`, `gold`)이 있으면 점수를 매긴다.

| 지표 | 값 |
|---|---|
| 채점한 질문 | 24 |
| 규칙 통과 | 39/61 (64%) |
| 모든 규칙 통과한 질문 | 16/24 (67%) |
| **정답 결과 일치** | 16/20 (80%) |
| 평균 정밀도 / 재현율 | 0.96 / 0.71 (결과 키가 있는 17건) |
| 채점 대상인데 SQL 단계에서 실패 | 2 B01, B05 |

| ID | 질문 | 행 | 잘림 | 정답 행 | 정밀도 / 재현율 | 규칙 | 걸린 규칙 |
|---|---|---|---|---|---|---|---|
| N36 | RTX 5090에 쓸 수 있는 파워 | 0 | - | 113 | None / 0.0 | 0/2 | rows nonzero (실제 0); 정답 결과 일치 (subset) |
| B01 | 120만원으로 배그 돌릴 컴퓨터 맞춰줘 | - | - | - | - | - | 결과가 exec_fail |
| B02 | 70만원 이하 사무용 PC 견적, 그래픽카드 없이 | 0 | - | - | - | 0/2 | rows nonzero (실제 0); 견적: 부품 module_id 있음 |
| B03 | 250만원 정도로 영상편집용 컴퓨터 맞춰줘 | 100 | 예 | - | - | 4/9 | 견적: CPU 칸 있음; 견적: MAINBOARD 칸 있음; 견적: POWER 칸 있음; 견적: GPU 칸 있음; 견적: 합계 34,539,000 ≤ 2,750,000 |
| B04 | 발로란트 용도로 컴퓨터 견적 맞춰줘. | 0 | - | - | - | 0/2 | rows nonzero (실제 0); 견적: 부품 module_id 있음 |
| B05 | 200만원~300만원 예산으로 컴퓨터 견적 맞춰줘. | - | - | - | - | - | 결과가 exec_fail |
| T01 | 주사율 240Hz 이상 OLED 모니터 | 62 | - | 62 | 1.0 / 1.0 | 2/2 | ✅ |
| T02 | TDP 65W 이하이면서 내장그래픽 있는 CPU | 100 | 예 | 145 | 1.0 / 0.69 | 2/2 | ✅ |
| T03 | 램 슬롯 4개에 최대 메모리 256GB 지원하는 메인보드 | 36 | - | 36 | 1.0 / 1.0 | 2/2 | ✅ |
| T04 | 읽기 속도 7000 이상인 SSD | 100 | 예 | 169 | 1.0 / 0.592 | 2/2 | ✅ |
| T05 | 16핀 커넥터 있는 1000W 이상 파워 | 100 | 예 | 102 | 1.0 / 0.98 | 2/2 | ✅ |
| T06 | 버퍼 512MB인 HDD | 86 | - | 86 | 1.0 / 1.0 | 2/2 | ✅ |
| T07 | 삼성전자 SSD 중 가장 비싼 것 | 1 | - | 1 | 1.0 / 1.0 | 2/2 | ✅ |
| T08 | 패널 종류별 모니터 평균 가격 | 4 | - | 4 | 1.0 / 1.0 | 2/2 | ✅ |
| T09 | 소켓별 CPU 평균 코어 수 | 3 | - | 3 | 1.0 / 1.0 | 2/2 | ✅ |
| T10 | 50만원 이하 그래픽카드 중 VRAM이 가장 큰 것 | 1 | - | 18 | 1.0 / 0.056 | 2/2 | ✅ |
| T11 | 파워를 10종 이상 파는 제조사 | 12 | - | 12 | 1.0 / 1.0 | 2/2 | ✅ |
| T12 | HDD 평균 가격보다 비싼 7200RPM HDD | 100 | 예 | 162 | 1.0 / 0.617 | 2/2 | ✅ |
| T13 | 메인보드 폼팩터별 최저가 | 4 | - | 4 | 1.0 / 1.0 | 2/2 | ✅ |
| T14 | 32인치 4K 모니터 중 144Hz 이상 | 35 | - | 35 | 1.0 / 1.0 | 2/2 | ✅ |
| T15 | 4TB NVMe SSD | 0 | - | 52 | None / 0.0 | 0/2 | rows nonzero (실제 0); 정답 결과 일치 (set) |
| T16 | 지포스 RTX 40 시리즈 그래픽카드 | 100 | 예 | 107 | 1.0 / 0.935 | 2/2 | ✅ |
| T17 | 골드 등급 미만 파워 | 100 | 예 | 104 | 0.25 / 0.24 | 1/2 | 정답 결과 일치 (subset · 잘려서 subset 으로 비교) |
| T18 | DDR5 32GB 듀얼 킷 램 | 62 | - | 62 | 1.0 / 1.0 | 2/2 | ✅ |
| T19 | i7-14700K에 꽂을 수 있는 ATX 메인보드 | 0 | - | 73 | None / 0.0 | 0/2 | rows nonzero (실제 0); 정답 결과 일치 (set) |
| T20 | 150만원으로 게임용 컴퓨터 맞춰줘 | 100 | 예 | - | - | 2/8 | 견적: MAINBOARD 칸 있음; 견적: RAM 칸 있음; 견적: SSD 칸 있음; 견적: POWER 칸 있음; 견적: GPU 칸 있음; 견적: 합계 58,703,000 ≤ 1,500,000 |

### 통과한 질문의 SQL

#### N36 RTX 5090에 쓸 수 있는 파워

0행 · 생성 - ms (시도 -) · 실행 - ms · 규칙 0/2

```sql
SELECT p.module_id, m.name, p.rated_power, p.has_16pin, p.pcie_8pin_count, p.certification, p.form_factor
FROM modules AS m
JOIN power AS p ON m.module_id = p.module_id
JOIN v_gpu_power_compat AS v ON v.power_id = p.module_id
JOIN graphic_cards AS g ON g.module_id = v.gpu_id
JOIN modules AS mg ON mg.module_id = g.module_id
WHERE mg.name = 'RTX 5090'
```

- 정답에 있는데 빠진 키: 2106, 2107, 2123, 2124, 2125, 2136, 2140, 2142, 2143, 2144
- 정답에 없는데 나온 키: 없음

- 걸린 규칙: rows nonzero (실제 0); 정답 결과 일치 (subset)

#### B02 70만원 이하 사무용 PC 견적, 그래픽카드 없이

0행 · 생성 - ms (시도 -) · 실행 - ms · 규칙 0/2

```sql
SELECT 
    cpu.module_id AS cpu_id,
    cpu.name AS cpu_name,
    cpu.price AS cpu_price,
    mb.module_id AS board_id,
    mb.name AS board_name,
    mb.price AS board_price,
    ram.module_id AS ram_id,
    ram.name AS ram_name,
    ram.price AS ram_price,
    storage.module_id AS storage_id,
    storage.name AS storage_name,
    storage.price AS storage_price,
    pw.module_id AS power_id,
    pw.name AS power_name,
    pw.price AS power_price,
    (cpu.price + mb.price + ram.price + storage.price + pw.price) AS total_price
FROM modules AS cpu
JOIN categories AS cat_cpu ON cpu.category_id = cat_cpu.category_id
JOIN modules AS mb ON 1=1
JOIN categories AS cat_mb ON mb.category_id = cat_mb.category_id
JOIN modules AS ram ON 1=1
JOIN categories AS cat_ram ON ram.category_id = cat_ram.category_id
JOIN modules AS storage ON 1=1
JOIN categories AS cat_storage ON storage.category_id = cat_storage.category_id
JOIN modules AS pw ON 1=1
JOIN categories AS cat_pw ON pw.category_id = cat_pw.category_id
WHERE cat_cpu.category_name = 'CPU'
  AND cat_mb.category_name = 'Main Board'
  AND cat_ram.category_name = 'RAM'
  AND cat_storage.category_name IN ('SSD', 'HDD')
  AND cat_pw.category_name = 'Power'
  AND (cpu.price + mb.price + ram.price + storage.price + pw.price) <= 700000
LIMIT 100
```

- 걸린 규칙: rows nonzero (실제 0); 견적: 부품 module_id 있음

#### B03 250만원 정도로 영상편집용 컴퓨터 맞춰줘

100행 · 생성 - ms (시도 -) · 실행 - ms · 규칙 4/9

```sql
SELECT m.module_id, m.name, m.brand, m.price, m.performance_score, c.category_name
FROM modules m
JOIN categories c ON m.category_id = c.category_id
WHERE m.price <= 2500000
  AND c.category_name IN ('CPU', 'GPU', 'RAM', 'SSD', 'HDD')
ORDER BY m.performance_score DESC
```

- 걸린 규칙: 견적: CPU 칸 있음; 견적: MAINBOARD 칸 있음; 견적: POWER 칸 있음; 견적: GPU 칸 있음; 견적: 합계 34,539,000 ≤ 2,750,000

#### B04 발로란트 용도로 컴퓨터 견적 맞춰줘.

0행 · 생성 - ms (시도 -) · 실행 - ms · 규칙 0/2

```sql
SELECT
  cpu.module_id   AS cpu_id,
  cpu.name        AS cpu_name,
  mb.module_id    AS board_id,
  mb.name         AS board_name,
  ram.module_id   AS ram_id,
  ram.name        AS ram_name,
  gpu.module_id   AS gpu_id,
  gpu.name        AS gpu_name,
  pw.module_id    AS power_id,
  pw.name         AS power_name,
  ssd.module_id   AS storage_id,
  ssd.name        AS storage_name,
  mon.module_id   AS monitor_id,
  mon.name        AS monitor_name
FROM (
  SELECT m.module_id, m.name
  FROM modules m
  JOIN categories c ON m.category_id = c.category_id
  WHERE c.category_name = 'CPU'
  ORDER BY m.performance_score DESC, m.price ASC
  LIMIT 1
) cpu
CROSS JOIN (
  SELECT m.module_id, m.name
  FROM modules m
  JOIN categories c ON m.category_id = c.category_id
  WHERE c.category_name = 'Main Board'
  ORDER BY m.performance_score DESC, m.price ASC
  LIMIT 1
) mb
CROSS JOIN (
  SELECT m.module_id, m.name
  FROM modules m
  JOIN categories c ON m.category_id = c.category_id
  WHERE c.category_name = 'RAM'
  ORDER BY m.performance_score DESC, m.price ASC
  LIMIT 1
) ram
CROSS JOIN (
  SELECT m.module_id, m.name
  FROM modules m
  JOIN categories c ON m.category_id = c.category_id
  WHERE c.category_name = 'Graphic Card'
  ORDER BY m.performance_score DESC, m.price ASC
  LIMIT 1
) gpu
CROSS JOIN (
  SELECT m.module_id, m.name
  FROM modules m
  JOIN categories c ON m.category_id = c.category_id
  WHERE c.category_name = 'Power'
  ORDER BY m.performance_score DESC, m.price ASC
  LIMIT 1
) pw
CROSS JOIN (
  SELECT m.module_id, m.name
  FROM modules m
  JOIN categories c ON m.category_id = c.category_id
  WHERE c.category_name = 'SSD'
  ORDER BY m.performance_score DESC, m.price ASC
  LIMIT 1
) ssd
CROSS JOIN (
  SELECT m.module_id, m.name
  FROM modules m
  JOIN categories c ON m.category_id = c.category_id
  WHERE c.category_name = 'Monitor'
  ORDER BY m.performance_score DESC, m.price ASC
  LIMIT 1
) mon
```

- 걸린 규칙: rows nonzero (실제 0); 견적: 부품 module_id 있음

#### T01 주사율 240Hz 이상 OLED 모니터

62행 · 생성 - ms (시도 -) · 실행 - ms · 규칙 2/2

```sql
SELECT m.module_id, m.screen_size, m.resolution, m.panel_type, m.refresh_rate, m.aspect_ratio, modu.name, modu.brand, modu.price, modu.image_url
FROM monitors AS m
JOIN modules AS modu ON m.module_id = modu.module_id
WHERE m.refresh_rate >= 240 AND m.panel_type = 'OLED'
```

#### T02 TDP 65W 이하이면서 내장그래픽 있는 CPU

100행 · 생성 - ms (시도 -) · 실행 - ms · 규칙 2/2

```sql
SELECT m.module_id, m.name, m.brand, c.cores, c.threads, c.tdp_watt, c.has_graphics
FROM modules AS m
JOIN cpus AS c ON m.module_id = c.module_id
WHERE c.tdp_watt <= 65 AND c.has_graphics = 1
```

- 정답에 있는데 빠진 키: 1314, 1315, 1316, 1317, 1318, 1319, 1320, 1321, 1322, 1323
- 정답에 없는데 나온 키: 없음

#### T03 램 슬롯 4개에 최대 메모리 256GB 지원하는 메인보드

36행 · 생성 - ms (시도 -) · 실행 - ms · 규칙 2/2

```sql
SELECT m.module_id, m.name, m.brand, m.price, m.performance_score, m.image_url
FROM modules AS m
JOIN main_boards AS mb ON m.module_id = mb.module_id
WHERE mb.memory_slots = 4 AND mb.max_memory_gb = 256
```

#### T04 읽기 속도 7000 이상인 SSD

100행 · 생성 - ms (시도 -) · 실행 - ms · 규칙 2/2

```sql
SELECT m.module_id, m.name, m.brand, m.price, s.form_factor, s.capacity, s.read_speed, s.write_speed
FROM modules AS m
JOIN ssds AS s ON m.module_id = s.module_id
WHERE s.read_speed >= 7000
```

- 정답에 있는데 빠진 키: 2433, 2434, 2435, 2436, 2442, 2443, 2448, 2449, 2450, 2451
- 정답에 없는데 나온 키: 없음

#### T05 16핀 커넥터 있는 1000W 이상 파워

100행 · 생성 - ms (시도 -) · 실행 - ms · 규칙 2/2

```sql
SELECT p.module_id, m.name, m.brand, p.rated_power, p.has_16pin, p.certification, p.form_factor
FROM power p
JOIN modules m ON p.module_id = m.module_id
WHERE p.has_16pin = 1 AND p.rated_power >= 1000
```

- 정답에 있는데 빠진 키: 2314, 2315
- 정답에 없는데 나온 키: 없음

#### T06 버퍼 512MB인 HDD

86행 · 생성 - ms (시도 -) · 실행 - ms · 규칙 2/2

```sql
SELECT h.* FROM hdds h WHERE h.buffer_memory = 512
```

#### T07 삼성전자 SSD 중 가장 비싼 것

1행 · 생성 - ms (시도 -) · 실행 - ms · 규칙 2/2

```sql
SELECT m.*, s.*
FROM modules m
JOIN ssds s ON m.module_id = s.module_id
WHERE m.brand = 'Samsung' OR m.brand LIKE '%삼성전자%'
ORDER BY m.price DESC
LIMIT 1
```

#### T08 패널 종류별 모니터 평균 가격

4행 · 생성 - ms (시도 -) · 실행 - ms · 규칙 2/2

```sql
SELECT monitors.panel_type, AVG(modules.price) AS average_price
FROM monitors
JOIN modules ON monitors.module_id = modules.module_id
GROUP BY monitors.panel_type
```

#### T09 소켓별 CPU 평균 코어 수

3행 · 생성 - ms (시도 -) · 실행 - ms · 규칙 2/2

```sql
SELECT s.socket, AVG(c.cores) AS avg_cores
FROM sockets s
JOIN cpus c ON s.socket = c.socket
GROUP BY s.socket
```

#### T10 50만원 이하 그래픽카드 중 VRAM이 가장 큰 것

1행 · 생성 - ms (시도 -) · 실행 - ms · 규칙 2/2

```sql
SELECT gc.module_id, m.name, m.brand, m.price, gc.memory_capacity
FROM modules AS m
JOIN graphic_cards AS gc ON m.module_id = gc.module_id
WHERE m.price <= 500000
ORDER BY gc.memory_capacity DESC
LIMIT 1
```

- 정답에 있는데 빠진 키: 1930, 1961, 1976, 2004, 2018, 2019, 2053, 2054, 2063, 2096
- 정답에 없는데 나온 키: 없음

#### T11 파워를 10종 이상 파는 제조사

12행 · 생성 - ms (시도 -) · 실행 - ms · 규칙 2/2

```sql
SELECT m.brand
FROM modules m
JOIN power p ON m.module_id = p.module_id
GROUP BY m.brand
HAVING COUNT(DISTINCT m.module_id) >= 10
```

#### T12 HDD 평균 가격보다 비싼 7200RPM HDD

100행 · 생성 - ms (시도 -) · 실행 - ms · 규칙 2/2

```sql
SELECT m.module_id,
       m.name,
       m.brand,
       m.price,
       h.capacity,
       h.rpm
FROM modules AS m
JOIN hdds AS h ON m.module_id = h.module_id
WHERE h.rpm = 7200
  AND m.price > (
        SELECT AVG(m2.price)
        FROM modules AS m2
        JOIN hdds AS h2 ON m2.module_id = h2.module_id
      )
```

- 정답에 있는데 빠진 키: 2662, 2663, 2664, 2665, 2666, 2667, 2668, 2669, 2670, 2671
- 정답에 없는데 나온 키: 없음

#### T13 메인보드 폼팩터별 최저가

4행 · 생성 - ms (시도 -) · 실행 - ms · 규칙 2/2

```sql
SELECT mb.form_factor, MIN(m.price) AS min_price
FROM main_boards mb
JOIN modules m ON mb.module_id = m.module_id
GROUP BY mb.form_factor
```

#### T14 32인치 4K 모니터 중 144Hz 이상

35행 · 생성 - ms (시도 -) · 실행 - ms · 규칙 2/2

```sql
SELECT m.module_id, mo.name, mo.brand, mo.price, mo.image_url, m.screen_size, m.resolution, m.refresh_rate
FROM monitors AS m
JOIN modules AS mo ON m.module_id = mo.module_id
WHERE m.screen_size = 32
  AND (m.resolution LIKE '%4K%' OR m.resolution LIKE '%3840x2160%')
  AND m.refresh_rate >= 144
```

#### T15 4TB NVMe SSD

0행 · 생성 - ms (시도 -) · 실행 - ms · 규칙 0/2

```sql
SELECT m.module_id, m.name, m.brand, m.price, s.capacity, s.form_factor, s.read_speed, s.write_speed
FROM modules m
JOIN ssds s ON m.module_id = s.module_id
WHERE s.capacity = 4000 AND s.form_factor = 'NVMe'
```

- 정답에 있는데 빠진 키: 2335, 2340, 2371, 2372, 2389, 2390, 2405, 2406, 2424, 2435
- 정답에 없는데 나온 키: 없음

- 걸린 규칙: rows nonzero (실제 0); 정답 결과 일치 (set)

#### T16 지포스 RTX 40 시리즈 그래픽카드

100행 · 생성 - ms (시도 -) · 실행 - ms · 규칙 2/2

```sql
SELECT m.module_id, m.name, m.brand, m.price, m.performance_score, gc.memory_type, gc.memory_capacity, gc.recommended_power, gc.uses_16pin, gc.pcie_8pin_count, gc.ports, m.image_url
FROM modules m
JOIN graphic_cards gc ON m.module_id = gc.module_id
WHERE m.name LIKE '%RTX 40%' OR gc.chipset LIKE '%RTX 40%'
```

- 정답에 있는데 빠진 키: 2076, 2077, 2078, 2079, 2080, 2081, 2082
- 정답에 없는데 나온 키: 없음

#### T17 골드 등급 미만 파워

100행 · 생성 - ms (시도 -) · 실행 - ms · 규칙 1/2

```sql
SELECT p.module_id, p.certification, p.rated_power, p.form_factor FROM power p WHERE p.certification <> 'Gold'
```

- 정답에 있는데 빠진 키: 2101, 2102, 2109, 2110, 2111, 2112, 2113, 2114, 2115, 2116
- 정답에 없는데 나온 키: 603, 604, 605, 606, 613, 614, 615, 616, 620, 621

- 걸린 규칙: 정답 결과 일치 (subset · 잘려서 subset 으로 비교)

#### T18 DDR5 32GB 듀얼 킷 램

62행 · 생성 - ms (시도 -) · 실행 - ms · 규칙 2/2

```sql
SELECT m.module_id, m.name, m.brand, m.price, r.memory_spec, r.capacity, r.clock, r.package_count
FROM rams r
JOIN modules m ON r.module_id = m.module_id
WHERE r.memory_spec = 'DDR5' AND r.capacity = 32 AND r.package_count = 2
```

#### T19 i7-14700K에 꽂을 수 있는 ATX 메인보드

0행 · 생성 - ms (시도 -) · 실행 - ms · 규칙 0/2

```sql
SELECT mb.module_id, m.name, mb.form_factor, mb.socket, mb.memory_spec, mb.memory_slots, mb.max_memory_gb, mb.has_video_output, mb.chipset
FROM modules m
JOIN v_cpu_board_compat v ON v.cpu_id = m.module_id
JOIN main_boards mb ON mb.module_id = v.board_id
WHERE m.name = 'i7-14700K' AND mb.form_factor = 'ATX'
```

- 정답에 있는데 빠진 키: 1427, 1436, 1437, 1438, 1439, 1440, 1441, 1444, 1445, 1446
- 정답에 없는데 나온 키: 없음

- 걸린 규칙: rows nonzero (실제 0); 정답 결과 일치 (set)

#### T20 150만원으로 게임용 컴퓨터 맞춰줘

100행 · 생성 - ms (시도 -) · 실행 - ms · 규칙 2/8

```sql
SELECT m.module_id,
       c.category_name,
       m.name,
       m.brand,
       m.price,
       m.performance_score
FROM modules AS m
JOIN categories AS c ON m.category_id = c.category_id
WHERE c.category_name IN ('CPU', 'Main Board', 'RAM', 'Graphic Card', 'Power', 'SSD')
  AND m.price <= 1500000
ORDER BY c.category_name, m.performance_score DESC
```

- 걸린 규칙: 견적: MAINBOARD 칸 있음; 견적: RAM 칸 있음; 견적: SSD 칸 있음; 견적: POWER 칸 있음; 견적: GPU 칸 있음; 견적: 합계 58,703,000 ≤ 1,500,000

## 질문별 상세

<details><summary><b>N36</b> RTX 5090에 쓸 수 있는 파워 — pass · 0행</summary>

- 의도: [10차 재확인 · 홀드아웃 아님] 9차 오답 (module_id·DISTINCT 누락)
- 요청: `{"question": "RTX 5090에 쓸 수 있는 파워", "userId": 2}`
- 판정: {"status": "none"}
- 응답: HTTP 200, code -, message -
- 시간: 총 1185 ms = 판정 - + 생성 - + 실행 - ms (+ 그 밖의 오버헤드)
- 내역 기록: 정상 · {"query_id": "1037", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.820", "retry_count": "1", "latency_ms": "1174"}
- 결과: 0행, 컬럼 module_id, name, rated_power, has_16pin, pcie_8pin_count, certification, form_factor

```sql
SELECT p.module_id, m.name, p.rated_power, p.has_16pin, p.pcie_8pin_count, p.certification, p.form_factor
FROM modules AS m
JOIN power AS p ON m.module_id = p.module_id
JOIN v_gpu_power_compat AS v ON v.power_id = p.module_id
JOIN graphic_cards AS g ON g.module_id = v.gpu_id
JOIN modules AS mg ON mg.module_id = g.module_id
WHERE mg.name = 'RTX 5090'
```

</details>

<details><summary><b>B01</b> 120만원으로 배그 돌릴 컴퓨터 맞춰줘 — exec_fail · 빨강·조회 실패</summary>

- 의도: [10차 재확인 · 홀드아웃 아님] 9차 60초 타임아웃 (8차 유일한 통과 견적)
- 요청: `{"question": "120만원으로 배그 돌릴 컴퓨터 맞춰줘", "userId": 2}`
- 판정: {"status": "none"}
- 응답: HTTP 422, code NL2SQL_EXECUTION_FAILED, message 질문에 대한 결과를 조회하지 못했습니다.
- 시간: 총 17625 ms = 판정 - + 생성 - + 실행 - ms (+ 그 밖의 오버헤드)
- 내역 기록: 정상 · {"query_id": "1038", "user_id": "2", "status": "EXECUTION_FAILED", "verdict": "recommendation", "verdict_confidence": "0.960", "retry_count": "2", "latency_ms": "17587"}

</details>

<details><summary><b>B02</b> 70만원 이하 사무용 PC 견적, 그래픽카드 없이 — pass · 0행</summary>

- 의도: [10차 재확인 · 홀드아웃 아님] 9차 생성 실패 (CAST AS INTEGER)
- 요청: `{"question": "70만원 이하 사무용 PC 견적, 그래픽카드 없이", "userId": 2}`
- 판정: {"status": "none"}
- 응답: HTTP 200, code -, message -
- 시간: 총 1174 ms = 판정 - + 생성 - + 실행 - ms (+ 그 밖의 오버헤드)
- 내역 기록: 정상 · {"query_id": "1039", "user_id": "2", "status": "SUCCESS", "verdict": "recommendation", "verdict_confidence": "0.980", "retry_count": "1", "latency_ms": "1163"}
- 결과: 0행, 컬럼 cpu_id, cpu_name, cpu_price, board_id, board_name, board_price, ram_id, ram_name, ram_price, storage_id, storage_name, storage_price, power_id, power_name, power_price, total_price

```sql
SELECT 
    cpu.module_id AS cpu_id,
    cpu.name AS cpu_name,
    cpu.price AS cpu_price,
    mb.module_id AS board_id,
    mb.name AS board_name,
    mb.price AS board_price,
    ram.module_id AS ram_id,
    ram.name AS ram_name,
    ram.price AS ram_price,
    storage.module_id AS storage_id,
    storage.name AS storage_name,
    storage.price AS storage_price,
    pw.module_id AS power_id,
    pw.name AS power_name,
    pw.price AS power_price,
    (cpu.price + mb.price + ram.price + storage.price + pw.price) AS total_price
FROM modules AS cpu
JOIN categories AS cat_cpu ON cpu.category_id = cat_cpu.category_id
JOIN modules AS mb ON 1=1
JOIN categories AS cat_mb ON mb.category_id = cat_mb.category_id
JOIN modules AS ram ON 1=1
JOIN categories AS cat_ram ON ram.category_id = cat_ram.category_id
JOIN modules AS storage ON 1=1
JOIN categories AS cat_storage ON storage.category_id = cat_storage.category_id
JOIN modules AS pw ON 1=1
JOIN categories AS cat_pw ON pw.category_id = cat_pw.category_id
WHERE cat_cpu.category_name = 'CPU'
  AND cat_mb.category_name = 'Main Board'
  AND cat_ram.category_name = 'RAM'
  AND cat_storage.category_name IN ('SSD', 'HDD')
  AND cat_pw.category_name = 'Power'
  AND (cpu.price + mb.price + ram.price + storage.price + pw.price) <= 700000
LIMIT 100
```

</details>

<details><summary><b>B03</b> 250만원 정도로 영상편집용 컴퓨터 맞춰줘 — pass · 결과 표 100개 · 잘림</summary>

- 의도: [10차 재확인 · 홀드아웃 아님] 9차 60초 타임아웃
- 요청: `{"question": "250만원 정도로 영상편집용 컴퓨터 맞춰줘", "userId": 2}`
- 판정: {"status": "none"}
- 응답: HTTP 200, code -, message -
- 시간: 총 999 ms = 판정 - + 생성 - + 실행 - ms (+ 그 밖의 오버헤드)
- 내역 기록: 정상 · {"query_id": "1040", "user_id": "2", "status": "SUCCESS", "verdict": "recommendation", "verdict_confidence": "0.980", "retry_count": "1", "latency_ms": "946"}
- 결과: 100행, 컬럼 module_id, name, brand, price, performance_score, category_name

```sql
SELECT m.module_id, m.name, m.brand, m.price, m.performance_score, c.category_name
FROM modules m
JOIN categories c ON m.category_id = c.category_id
WHERE m.price <= 2500000
  AND c.category_name IN ('CPU', 'GPU', 'RAM', 'SSD', 'HDD')
ORDER BY m.performance_score DESC
```

```json
[
 {
  "module_id": 354,
  "name": "G.SKILL Trident Z5 RGB DDR5-7200 CL34 32GB(16Gx2)",
  "brand": "G.SKILL",
  "price": 212000,
  "performance_score": 115200,
  "category_name": "RAM"
 },
 {
  "module_id": 355,
  "name": "G.SKILL Trident Z5 RGB DDR5-7200 CL34 48GB(24Gx2)",
  "brand": "G.SKILL",
  "price": 314000,
  "performance_score": 115200,
  "category_name": "RAM"
 },
 {
  "module_id": 356,
  "name": "G.SKILL Trident Z5 RGB DDR5-7200 CL34 64GB(32Gx2)",
  "brand": "G.SKILL",
  "price": 416000,
  "performance_score": 115200,
  "category_name": "RAM"
 },
 {
  "module_id": 1730,
  "name": "G.SKILL Trident Z5 RGB DDR5-7200 CL34 32GB(16Gx2) (벌크)",
  "brand": "G.SKILL",
  "price": 187000,
  "performance_score": 115200,
  "category_name": "RAM"
 },
 {
  "module_id": 1731,
  "name": "G.SKILL Trident Z5 RGB DDR5-7200 CL34 48GB(24Gx2) (병행수입)",
  "brand": "G.SKILL",
  "price": 283000,
  "performance_score": 115200,
  "category_name": "RAM"
 }
]
```

</details>

<details><summary><b>B04</b> 발로란트 용도로 컴퓨터 견적 맞춰줘. — pass · 0행</summary>

- 의도: [10차 재확인 · 홀드아웃 아님] 9차 60초 타임아웃 (간편 입력: 프로그램)
- 요청: `{"question": "발로란트 용도로 컴퓨터 견적 맞춰줘.", "programs": ["발로란트"], "userId": 2}`
- 판정: {"status": "none"}
- 응답: HTTP 200, code -, message -
- 시간: 총 1293 ms = 판정 - + 생성 - + 실행 - ms (+ 그 밖의 오버헤드)
- 내역 기록: 정상 · {"query_id": "1041", "user_id": "2", "status": "SUCCESS", "verdict": "recommendation", "verdict_confidence": "0.980", "retry_count": "1", "latency_ms": "1281"}
- 결과: 0행, 컬럼 cpu_id, cpu_name, board_id, board_name, ram_id, ram_name, gpu_id, gpu_name, power_id, power_name, storage_id, storage_name, monitor_id, monitor_name

```sql
SELECT
  cpu.module_id   AS cpu_id,
  cpu.name        AS cpu_name,
  mb.module_id    AS board_id,
  mb.name         AS board_name,
  ram.module_id   AS ram_id,
  ram.name        AS ram_name,
  gpu.module_id   AS gpu_id,
  gpu.name        AS gpu_name,
  pw.module_id    AS power_id,
  pw.name         AS power_name,
  ssd.module_id   AS storage_id,
  ssd.name        AS storage_name,
  mon.module_id   AS monitor_id,
  mon.name        AS monitor_name
FROM (
  SELECT m.module_id, m.name
  FROM modules m
  JOIN categories c ON m.category_id = c.category_id
  WHERE c.category_name = 'CPU'
  ORDER BY m.performance_score DESC, m.price ASC
  LIMIT 1
) cpu
CROSS JOIN (
  SELECT m.module_id, m.name
  FROM modules m
  JOIN categories c ON m.category_id = c.category_id
  WHERE c.category_name = 'Main Board'
  ORDER BY m.performance_score DESC, m.price ASC
  LIMIT 1
) mb
CROSS JOIN (
  SELECT m.module_id, m.name
  FROM modules m
  JOIN categories c ON m.category_id = c.category_id
  WHERE c.category_name = 'RAM'
  ORDER BY m.performance_score DESC, m.price ASC
  LIMIT 1
) ram
CROSS JOIN (
  SELECT m.module_id, m.name
  FROM modules m
  JOIN categories c ON m.category_id = c.category_id
  WHERE c.category_name = 'Graphic Card'
  ORDER BY m.performance_score DESC, m.price ASC
  LIMIT 1
) gpu
CROSS JOIN (
  SELECT m.module_id, m.name
  FROM modules m
  JOIN categories c ON m.category_id = c.category_id
  WHERE c.category_name = 'Power'
  ORDER BY m.performance_score DESC, m.price ASC
  LIMIT 1
) pw
CROSS JOIN (
  SELECT m.module_id, m.name
  FROM modules m
  JOIN categories c ON m.category_id = c.category_id
  WHERE c.category_name = 'SSD'
  ORDER BY m.performance_score DESC, m.price ASC
  LIMIT 1
) ssd
CROSS JOIN (
  SELECT m.module_id, m.name
  FROM modules m
  JOIN categories c ON m.category_id = c.category_id
  WHERE c.category_name = 'Monitor'
  ORDER BY m.performance_score DESC, m.price ASC
  LIMIT 1
) mon
```

</details>

<details><summary><b>B05</b> 200만원~300만원 예산으로 컴퓨터 견적 맞춰줘. — exec_fail · 빨강·조회 실패</summary>

- 의도: [10차 재확인 · 홀드아웃 아님] 9차 60초 타임아웃 (간편 입력: 예산 입력란)
- 요청: `{"question": "200만원~300만원 예산으로 컴퓨터 견적 맞춰줘.", "budgetMin": 2000000, "budgetMax": 3000000, "userId": 2}`
- 판정: {"status": "none"}
- 응답: HTTP 422, code NL2SQL_EXECUTION_FAILED, message 질문에 대한 결과를 조회하지 못했습니다.
- 시간: 총 32222 ms = 판정 - + 생성 - + 실행 - ms (+ 그 밖의 오버헤드)
- 내역 기록: 정상 · {"query_id": "1042", "user_id": "2", "status": "EXECUTION_FAILED", "verdict": "recommendation", "verdict_confidence": "0.980", "retry_count": "1", "latency_ms": "32212"}

</details>

<details><summary><b>T01</b> 주사율 240Hz 이상 OLED 모니터 — pass · 결과 표 62개</summary>

- 의도: [10차 새 질문] L1 두 조건
- 요청: `{"question": "주사율 240Hz 이상 OLED 모니터", "userId": 2}`
- 판정: {"status": "none"}
- 응답: HTTP 200, code -, message -
- 시간: 총 1506 ms = 판정 - + 생성 - + 실행 - ms (+ 그 밖의 오버헤드)
- 내역 기록: 정상 · {"query_id": "1043", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.990", "retry_count": "2", "latency_ms": "1466"}
- 결과: 62행, 컬럼 module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio, name, brand, price, image_url

```sql
SELECT m.module_id, m.screen_size, m.resolution, m.panel_type, m.refresh_rate, m.aspect_ratio, modu.name, modu.brand, modu.price, modu.image_url
FROM monitors AS m
JOIN modules AS modu ON m.module_id = modu.module_id
WHERE m.refresh_rate >= 240 AND m.panel_type = 'OLED'
```

```json
[
 {
  "module_id": 1055,
  "screen_size": 32.0,
  "resolution": "4K UHD (3840x2160)",
  "panel_type": "OLED",
  "refresh_rate": 240,
  "aspect_ratio": "16:9",
  "name": "삼성전자 오디세이 OLED G8 G80SD",
  "brand": "삼성전자",
  "price": 1390000,
  "image_url": null
 },
 {
  "module_id": 1067,
  "screen_size": 27.0,
  "resolution": "QHD (2560x1440)",
  "panel_type": "OLED",
  "refresh_rate": 360,
  "aspect_ratio": "16:9",
  "name": "삼성전자 오디세이 OLED G6 27인치 QHD OLED 360Hz",
  "brand": "삼성전자",
  "price": 1602000,
  "image_url": null
 },
 {
  "module_id": 1068,
  "screen_size": 27.0,
  "resolution": "QHD (2560x1440)",
  "panel_type": "OLED",
  "refresh_rate": 500,
  "aspect_ratio": "16:9",
  "name": "삼성전자 오디세이 OLED G6 27인치 QHD OLED 500Hz",
  "brand": "삼성전자",
  "price": 1943000,
  "image_url": null
 },
 {
  "module_id": 1069,
  "screen_size": 27.0,
  "resolution": "4K UHD (3840x2160)",
  "panel_type": "OLED",
  "refresh_rate": 240,
  "aspect_ratio": "16:9",
  "name": "삼성전자 오디세이 OLED G8 27인치 4K OLED 240Hz",
  "brand": "삼성전자",
  "price": 1857000,
  "image_url": null
 },
 {
  "module_id": 1071,
  "screen_size": 49.0,
  "resolution": "DQHD (5120x1440)",
  "panel_type": "OLED",
  "refresh_rate": 240,
  "aspect_ratio": "32:9",
  "name": "삼성전자 오디세이 OLED G9 49인치 DQHD OLED 240Hz",
  "brand": "삼성전자",
  "price": 2140000,
  "image_url": null
 }
]
```

</details>

<details><summary><b>T02</b> TDP 65W 이하이면서 내장그래픽 있는 CPU — pass · 결과 표 100개 · 잘림</summary>

- 의도: [10차 새 질문] L1 불리언 컬럼
- 요청: `{"question": "TDP 65W 이하이면서 내장그래픽 있는 CPU", "userId": 2}`
- 판정: {"status": "none"}
- 응답: HTTP 200, code -, message -
- 시간: 총 922 ms = 판정 - + 생성 - + 실행 - ms (+ 그 밖의 오버헤드)
- 내역 기록: 정상 · {"query_id": "1044", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.990", "retry_count": "1", "latency_ms": "874"}
- 결과: 100행, 컬럼 module_id, name, brand, cores, threads, tdp_watt, has_graphics

```sql
SELECT m.module_id, m.name, m.brand, c.cores, c.threads, c.tdp_watt, c.has_graphics
FROM modules AS m
JOIN cpus AS c ON m.module_id = c.module_id
WHERE c.tdp_watt <= 65 AND c.has_graphics = 1
```

```json
[
 {
  "module_id": 1,
  "name": "인텔 코어 i3-12100",
  "brand": "인텔",
  "cores": 4,
  "threads": 8,
  "tdp_watt": 60,
  "has_graphics": true
 },
 {
  "module_id": 3,
  "name": "인텔 코어 i3-12300",
  "brand": "인텔",
  "cores": 4,
  "threads": 8,
  "tdp_watt": 60,
  "has_graphics": true
 },
 {
  "module_id": 4,
  "name": "인텔 코어 i5-12400",
  "brand": "인텔",
  "cores": 6,
  "threads": 12,
  "tdp_watt": 65,
  "has_graphics": true
 },
 {
  "module_id": 7,
  "name": "인텔 코어 i5-12500",
  "brand": "인텔",
  "cores": 6,
  "threads": 12,
  "tdp_watt": 65,
  "has_graphics": true
 },
 {
  "module_id": 8,
  "name": "인텔 코어 i5-12600",
  "brand": "인텔",
  "cores": 6,
  "threads": 12,
  "tdp_watt": 65,
  "has_graphics": true
 }
]
```

</details>

<details><summary><b>T03</b> 램 슬롯 4개에 최대 메모리 256GB 지원하는 메인보드 — pass · 결과 표 36개</summary>

- 의도: [10차 새 질문] L1
- 요청: `{"question": "램 슬롯 4개에 최대 메모리 256GB 지원하는 메인보드", "userId": 2}`
- 판정: {"status": "none"}
- 응답: HTTP 200, code -, message -
- 시간: 총 855 ms = 판정 - + 생성 - + 실행 - ms (+ 그 밖의 오버헤드)
- 내역 기록: 정상 · {"query_id": "1045", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.980", "retry_count": "1", "latency_ms": "827"}
- 결과: 36행, 컬럼 module_id, name, brand, price, performance_score, image_url

```sql
SELECT m.module_id, m.name, m.brand, m.price, m.performance_score, m.image_url
FROM modules AS m
JOIN main_boards AS mb ON m.module_id = mb.module_id
WHERE mb.memory_slots = 4 AND mb.max_memory_gb = 256
```

```json
[
 {
  "module_id": 229,
  "name": "ASUS ROG CROSSHAIR X870E HERO",
  "brand": "ASUS",
  "price": 999000,
  "performance_score": null,
  "image_url": null
 },
 {
  "module_id": 230,
  "name": "ASUS ROG STRIX X870E-E GAMING WIFI",
  "brand": "ASUS",
  "price": 699000,
  "performance_score": null,
  "image_url": null
 },
 {
  "module_id": 231,
  "name": "MSI MPG X870E CARBON WIFI",
  "brand": "MSI",
  "price": 629000,
  "performance_score": null,
  "image_url": null
 },
 {
  "module_id": 232,
  "name": "GIGABYTE X870E AORUS MASTER",
  "brand": "GIGABYTE",
  "price": 749000,
  "performance_score": null,
  "image_url": null
 },
 {
  "module_id": 233,
  "name": "ASUS TUF GAMING X870-PLUS WIFI",
  "brand": "ASUS",
  "price": 379000,
  "performance_score": null,
  "image_url": null
 }
]
```

</details>

<details><summary><b>T04</b> 읽기 속도 7000 이상인 SSD — pass · 결과 표 100개 · 잘림</summary>

- 의도: [10차 새 질문] L1 범위 (결과 100행 넘을 수 있음)
- 요청: `{"question": "읽기 속도 7000 이상인 SSD", "userId": 2}`
- 판정: {"status": "none"}
- 응답: HTTP 200, code -, message -
- 시간: 총 865 ms = 판정 - + 생성 - + 실행 - ms (+ 그 밖의 오버헤드)
- 내역 기록: 정상 · {"query_id": "1046", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.990", "retry_count": "1", "latency_ms": "805"}
- 결과: 100행, 컬럼 module_id, name, brand, price, form_factor, capacity, read_speed, write_speed

```sql
SELECT m.module_id, m.name, m.brand, m.price, s.form_factor, s.capacity, s.read_speed, s.write_speed
FROM modules AS m
JOIN ssds AS s ON m.module_id = s.module_id
WHERE s.read_speed >= 7000
```

```json
[
 {
  "module_id": 753,
  "name": "SK하이닉스 Platinum P41 M.2 NVMe 1TB",
  "brand": "SK하이닉스",
  "price": 135000,
  "form_factor": "M.2 2280",
  "capacity": 1000,
  "read_speed": 7000,
  "write_speed": 6500
 },
 {
  "module_id": 754,
  "name": "삼성전자 990 PRO M.2 NVMe 1TB",
  "brand": "삼성전자",
  "price": 165000,
  "form_factor": "M.2 2280",
  "capacity": 1000,
  "read_speed": 7450,
  "write_speed": 6900
 },
 {
  "module_id": 755,
  "name": "삼성전자 990 PRO M.2 NVMe 2TB",
  "brand": "삼성전자",
  "price": 289000,
  "form_factor": "M.2 2280",
  "capacity": 2000,
  "read_speed": 7450,
  "write_speed": 6900
 },
 {
  "module_id": 756,
  "name": "WD Black SN850X M.2 NVMe 2TB",
  "brand": "Western Digital",
  "price": 239000,
  "form_factor": "M.2 2280",
  "capacity": 2000,
  "read_speed": 7300,
  "write_speed": 6600
 },
 {
  "module_id": 757,
  "name": "삼성전자 990 PRO M.2 NVMe 4TB",
  "brand": "삼성전자",
  "price": 575000,
  "form_factor": "M.2 2280",
  "capacity": 4000,
  "read_speed": 7450,
  "write_speed": 6900
 }
]
```

</details>

<details><summary><b>T05</b> 16핀 커넥터 있는 1000W 이상 파워 — pass · 결과 표 100개 · 잘림</summary>

- 의도: [10차 새 질문] L1 불리언 + 범위
- 요청: `{"question": "16핀 커넥터 있는 1000W 이상 파워", "userId": 2}`
- 판정: {"status": "none"}
- 응답: HTTP 200, code -, message -
- 시간: 총 898 ms = 판정 - + 생성 - + 실행 - ms (+ 그 밖의 오버헤드)
- 내역 기록: 정상 · {"query_id": "1047", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.980", "retry_count": "1", "latency_ms": "861"}
- 결과: 100행, 컬럼 module_id, name, brand, rated_power, has_16pin, certification, form_factor

```sql
SELECT p.module_id, m.name, m.brand, p.rated_power, p.has_16pin, p.certification, p.form_factor
FROM power p
JOIN modules m ON p.module_id = m.module_id
WHERE p.has_16pin = 1 AND p.rated_power >= 1000
```

```json
[
 {
  "module_id": 615,
  "name": "마이크로닉스 WIZMAX 1000W 80PLUS GOLD 풀모듈러 ATX3.1",
  "brand": "마이크로닉스",
  "rated_power": 1000,
  "has_16pin": true,
  "certification": "80PLUS GOLD",
  "form_factor": "ATX"
 },
 {
  "module_id": 616,
  "name": "마이크로닉스 WIZMAX 1200W 80PLUS GOLD 풀모듈러 ATX3.1",
  "brand": "마이크로닉스",
  "rated_power": 1200,
  "has_16pin": true,
  "certification": "80PLUS GOLD",
  "form_factor": "ATX"
 },
 {
  "module_id": 625,
  "name": "시소닉 FOCUS GX-1000 ATX3.0 GOLD",
  "brand": "시소닉",
  "rated_power": 1000,
  "has_16pin": true,
  "certification": "80PLUS GOLD",
  "form_factor": "ATX"
 },
 {
  "module_id": 627,
  "name": "시소닉 VERTEX GX-1000 GOLD",
  "brand": "시소닉",
  "rated_power": 1000,
  "has_16pin": true,
  "certification": "80PLUS GOLD",
  "form_factor": "ATX"
 },
 {
  "module_id": 628,
  "name": "시소닉 VERTEX GX-1200 GOLD",
  "brand": "시소닉",
  "rated_power": 1200,
  "has_16pin": true,
  "certification": "80PLUS GOLD",
  "form_factor": "ATX"
 }
]
```

</details>

<details><summary><b>T06</b> 버퍼 512MB인 HDD — pass · 결과 표 86개</summary>

- 의도: [10차 새 질문] L1 단위(MB) 그대로
- 요청: `{"question": "버퍼 512MB인 HDD", "userId": 2}`
- 판정: {"status": "none"}
- 응답: HTTP 200, code -, message -
- 시간: 총 837 ms = 판정 - + 생성 - + 실행 - ms (+ 그 밖의 오버헤드)
- 내역 기록: 정상 · {"query_id": "1048", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.910", "retry_count": "1", "latency_ms": "801"}
- 결과: 86행, 컬럼 module_id, interface_type, capacity, rpm, buffer_memory

```sql
SELECT h.* FROM hdds h WHERE h.buffer_memory = 512
```

```json
[
 {
  "module_id": 925,
  "interface_type": "SATA3",
  "capacity": 14,
  "rpm": 5400,
  "buffer_memory": 512
 },
 {
  "module_id": 931,
  "interface_type": "SATA3",
  "capacity": 14,
  "rpm": 7200,
  "buffer_memory": 512
 },
 {
  "module_id": 932,
  "interface_type": "SATA3",
  "capacity": 16,
  "rpm": 7200,
  "buffer_memory": 512
 },
 {
  "module_id": 933,
  "interface_type": "SATA3",
  "capacity": 18,
  "rpm": 7200,
  "buffer_memory": 512
 },
 {
  "module_id": 934,
  "interface_type": "SATA3",
  "capacity": 20,
  "rpm": 7200,
  "buffer_memory": 512
 }
]
```

</details>

<details><summary><b>T07</b> 삼성전자 SSD 중 가장 비싼 것 — pass · 결과 표 1개</summary>

- 의도: [10차 새 질문] L2 brand 조인 + MAX 서브쿼리
- 요청: `{"question": "삼성전자 SSD 중 가장 비싼 것", "userId": 2}`
- 판정: {"status": "none"}
- 응답: HTTP 200, code -, message -
- 시간: 총 921 ms = 판정 - + 생성 - + 실행 - ms (+ 그 밖의 오버헤드)
- 내역 기록: 정상 · {"query_id": "1049", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.990", "retry_count": "1", "latency_ms": "908"}
- 결과: 1행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, module_id, form_factor, capacity, read_speed, write_speed

```sql
SELECT m.*, s.*
FROM modules m
JOIN ssds s ON m.module_id = s.module_id
WHERE m.brand = 'Samsung' OR m.brand LIKE '%삼성전자%'
ORDER BY m.price DESC
LIMIT 1
```

```json
[
 {
  "module_id": 867,
  "category_id": 6,
  "name": "삼성전자 9100 PRO M.2 NVMe 4TB",
  "brand": "삼성전자",
  "price": 815000,
  "performance_score": 95780,
  "image_url": null,
  "form_factor": "M.2 2280",
  "capacity": 4000,
  "read_speed": 14700,
  "write_speed": 13300
 }
]
```

</details>

<details><summary><b>T08</b> 패널 종류별 모니터 평균 가격 — pass · 결과 표 4개</summary>

- 의도: [10차 새 질문] L2 GROUP BY (키: panel_type)
- 요청: `{"question": "패널 종류별 모니터 평균 가격", "userId": 2}`
- 판정: {"status": "none"}
- 응답: HTTP 200, code -, message -
- 시간: 총 993 ms = 판정 - + 생성 - + 실행 - ms (+ 그 밖의 오버헤드)
- 내역 기록: 정상 · {"query_id": "1050", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "1.000", "retry_count": "1", "latency_ms": "983"}
- 결과: 4행, 컬럼 panel_type, average_price

```sql
SELECT monitors.panel_type, AVG(modules.price) AS average_price
FROM monitors
JOIN modules ON monitors.module_id = modules.module_id
GROUP BY monitors.panel_type
```

```json
[
 {
  "panel_type": "IPS",
  "average_price": 429956.3492
 },
 {
  "panel_type": "VA",
  "average_price": 475297.8723
 },
 {
  "panel_type": "OLED",
  "average_price": 1753028.169
 },
 {
  "panel_type": "TN",
  "average_price": 947800.0
 }
]
```

</details>

<details><summary><b>T09</b> 소켓별 CPU 평균 코어 수 — pass · 결과 표 3개</summary>

- 의도: [10차 새 질문] L2 GROUP BY AVG (키: socket)
- 요청: `{"question": "소켓별 CPU 평균 코어 수", "userId": 2}`
- 판정: {"status": "none"}
- 응답: HTTP 200, code -, message -
- 시간: 총 826 ms = 판정 - + 생성 - + 실행 - ms (+ 그 밖의 오버헤드)
- 내역 기록: 정상 · {"query_id": "1051", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.910", "retry_count": "1", "latency_ms": "816"}
- 결과: 3행, 컬럼 socket, avg_cores

```sql
SELECT s.socket, AVG(c.cores) AS avg_cores
FROM sockets s
JOIN cpus c ON s.socket = c.socket
GROUP BY s.socket
```

```json
[
 {
  "socket": "AM4",
  "avg_cores": 7.5745
 },
 {
  "socket": "AM5",
  "avg_cores": 9.1014
 },
 {
  "socket": "LGA1700",
  "avg_cores": 13.3113
 }
]
```

</details>

<details><summary><b>T10</b> 50만원 이하 그래픽카드 중 VRAM이 가장 큰 것 — pass · 결과 표 1개</summary>

- 의도: [10차 새 질문] L2 조건 붙은 MAX 서브쿼리
- 요청: `{"question": "50만원 이하 그래픽카드 중 VRAM이 가장 큰 것", "userId": 2}`
- 판정: {"status": "none"}
- 응답: HTTP 200, code -, message -
- 시간: 총 865 ms = 판정 - + 생성 - + 실행 - ms (+ 그 밖의 오버헤드)
- 내역 기록: 정상 · {"query_id": "1052", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.990", "retry_count": "1", "latency_ms": "853"}
- 결과: 1행, 컬럼 module_id, name, brand, price, memory_capacity

```sql
SELECT gc.module_id, m.name, m.brand, m.price, gc.memory_capacity
FROM modules AS m
JOIN graphic_cards AS gc ON m.module_id = gc.module_id
WHERE m.price <= 500000
ORDER BY gc.memory_capacity DESC
LIMIT 1
```

```json
[
 {
  "module_id": 486,
  "name": "Sparkle 인텔 Arc A770 TITAN OC 16GB",
  "brand": "Sparkle",
  "price": 434000,
  "memory_capacity": 16
 }
]
```

</details>

<details><summary><b>T11</b> 파워를 10종 이상 파는 제조사 — pass · 결과 표 12개</summary>

- 의도: [10차 새 질문] L2 GROUP BY HAVING (키: brand)
- 요청: `{"question": "파워를 10종 이상 파는 제조사", "userId": 2}`
- 판정: {"status": "none"}
- 응답: HTTP 200, code -, message -
- 시간: 총 880 ms = 판정 - + 생성 - + 실행 - ms (+ 그 밖의 오버헤드)
- 내역 기록: 정상 · {"query_id": "1053", "user_id": "2", "status": "SUCCESS", "verdict": "missing_data", "verdict_confidence": "0.360", "retry_count": "1", "latency_ms": "870"}
- 결과: 12행, 컬럼 brand

```sql
SELECT m.brand
FROM modules m
JOIN power p ON m.module_id = p.module_id
GROUP BY m.brand
HAVING COUNT(DISTINCT m.module_id) >= 10
```

```json
[
 {
  "brand": "ASUS"
 },
 {
  "brand": "be quiet!"
 },
 {
  "brand": "Corsair"
 },
 {
  "brand": "FSP"
 },
 {
  "brand": "MSI"
 }
]
```

</details>

<details><summary><b>T12</b> HDD 평균 가격보다 비싼 7200RPM HDD — pass · 결과 표 100개 · 잘림</summary>

- 의도: [10차 새 질문] L2 AVG 서브쿼리
- 요청: `{"question": "HDD 평균 가격보다 비싼 7200RPM HDD", "userId": 2}`
- 판정: {"status": "none"}
- 응답: HTTP 200, code -, message -
- 시간: 총 912 ms = 판정 - + 생성 - + 실행 - ms (+ 그 밖의 오버헤드)
- 내역 기록: 정상 · {"query_id": "1054", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.990", "retry_count": "1", "latency_ms": "876"}
- 결과: 100행, 컬럼 module_id, name, brand, price, capacity, rpm

```sql
SELECT m.module_id,
       m.name,
       m.brand,
       m.price,
       h.capacity,
       h.rpm
FROM modules AS m
JOIN hdds AS h ON m.module_id = h.module_id
WHERE h.rpm = 7200
  AND m.price > (
        SELECT AVG(m2.price)
        FROM modules AS m2
        JOIN hdds AS h2 ON m2.module_id = h2.module_id
      )
```

```json
[
 {
  "module_id": 906,
  "name": "Seagate IronWolf 7200/256M 12TB",
  "brand": "Seagate",
  "price": 389000,
  "capacity": 12,
  "rpm": 7200
 },
 {
  "module_id": 923,
  "name": "WD Red Plus 7200/256M 10TB",
  "brand": "Western Digital",
  "price": 380000,
  "capacity": 10,
  "rpm": 7200
 },
 {
  "module_id": 924,
  "name": "WD Red Plus 7200/256M 12TB",
  "brand": "Western Digital",
  "price": 448000,
  "capacity": 12,
  "rpm": 7200
 },
 {
  "module_id": 929,
  "name": "WD Red Pro 7200/256M 10TB",
  "brand": "Western Digital",
  "price": 420000,
  "capacity": 10,
  "rpm": 7200
 },
 {
  "module_id": 930,
  "name": "WD Red Pro 7200/256M 12TB",
  "brand": "Western Digital",
  "price": 496000,
  "capacity": 12,
  "rpm": 7200
 }
]
```

</details>

<details><summary><b>T13</b> 메인보드 폼팩터별 최저가 — pass · 결과 표 4개</summary>

- 의도: [10차 새 질문] L2 GROUP BY MIN (키: form_factor)
- 요청: `{"question": "메인보드 폼팩터별 최저가", "userId": 2}`
- 판정: {"status": "none"}
- 응답: HTTP 200, code -, message -
- 시간: 총 814 ms = 판정 - + 생성 - + 실행 - ms (+ 그 밖의 오버헤드)
- 내역 기록: 정상 · {"query_id": "1055", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.810", "retry_count": "1", "latency_ms": "804"}
- 결과: 4행, 컬럼 form_factor, min_price

```sql
SELECT mb.form_factor, MIN(m.price) AS min_price
FROM main_boards mb
JOIN modules m ON mb.module_id = m.module_id
GROUP BY mb.form_factor
```

```json
[
 {
  "form_factor": "M-ATX",
  "min_price": 73000
 },
 {
  "form_factor": "ATX",
  "min_price": 158000
 },
 {
  "form_factor": "Mini-ITX",
  "min_price": 167000
 },
 {
  "form_factor": "E-ATX",
  "min_price": 533000
 }
]
```

</details>

<details><summary><b>T14</b> 32인치 4K 모니터 중 144Hz 이상 — pass · 결과 표 35개</summary>

- 의도: [10차 새 질문] L3 인치 범위 + 해상도 별칭 (스키마 예시는 24·27인치만)
- 요청: `{"question": "32인치 4K 모니터 중 144Hz 이상", "userId": 2}`
- 판정: {"status": "none"}
- 응답: HTTP 200, code -, message -
- 시간: 총 914 ms = 판정 - + 생성 - + 실행 - ms (+ 그 밖의 오버헤드)
- 내역 기록: 정상 · {"query_id": "1056", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.990", "retry_count": "1", "latency_ms": "893"}
- 결과: 35행, 컬럼 module_id, name, brand, price, image_url, screen_size, resolution, refresh_rate

```sql
SELECT m.module_id, mo.name, mo.brand, mo.price, mo.image_url, m.screen_size, m.resolution, m.refresh_rate
FROM monitors AS m
JOIN modules AS mo ON m.module_id = mo.module_id
WHERE m.screen_size = 32
  AND (m.resolution LIKE '%4K%' OR m.resolution LIKE '%3840x2160%')
  AND m.refresh_rate >= 144
```

```json
[
 {
  "module_id": 1055,
  "name": "삼성전자 오디세이 OLED G8 G80SD",
  "brand": "삼성전자",
  "price": 1390000,
  "image_url": null,
  "screen_size": 32.0,
  "resolution": "4K UHD (3840x2160)",
  "refresh_rate": 240
 },
 {
  "module_id": 1066,
  "name": "삼성전자 오디세이 G7 32인치 4K IPS 144Hz",
  "brand": "삼성전자",
  "price": 769000,
  "image_url": null,
  "screen_size": 32.0,
  "resolution": "4K UHD (3840x2160)",
  "refresh_rate": 144
 },
 {
  "module_id": 1083,
  "name": "LG전자 울트라기어 32인치 4K IPS 144Hz",
  "brand": "LG전자",
  "price": 660000,
  "image_url": null,
  "screen_size": 32.0,
  "resolution": "4K UHD (3840x2160)",
  "refresh_rate": 144
 },
 {
  "module_id": 1086,
  "name": "LG전자 울트라기어 OLED 32인치 4K OLED 240Hz",
  "brand": "LG전자",
  "price": 2004000,
  "image_url": null,
  "screen_size": 32.0,
  "resolution": "4K UHD (3840x2160)",
  "refresh_rate": 240
 },
 {
  "module_id": 1100,
  "name": "MSI MAG 32인치 4K IPS 160Hz",
  "brand": "MSI",
  "price": 661000,
  "image_url": null,
  "screen_size": 32.0,
  "resolution": "4K UHD (3840x2160)",
  "refresh_rate": 160
 }
]
```

</details>

<details><summary><b>T15</b> 4TB NVMe SSD — pass · 0행</summary>

- 의도: [10차 새 질문] L3 용량 급 범위(예시에 없는 4TB) + NVMe → M.2
- 요청: `{"question": "4TB NVMe SSD", "userId": 2}`
- 판정: {"status": "none"}
- 응답: HTTP 200, code -, message -
- 시간: 총 1003 ms = 판정 - + 생성 - + 실행 - ms (+ 그 밖의 오버헤드)
- 내역 기록: 정상 · {"query_id": "1057", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.850", "retry_count": "1", "latency_ms": "993"}
- 결과: 0행, 컬럼 module_id, name, brand, price, capacity, form_factor, read_speed, write_speed

```sql
SELECT m.module_id, m.name, m.brand, m.price, s.capacity, s.form_factor, s.read_speed, s.write_speed
FROM modules m
JOIN ssds s ON m.module_id = s.module_id
WHERE s.capacity = 4000 AND s.form_factor = 'NVMe'
```

</details>

<details><summary><b>T16</b> 지포스 RTX 40 시리즈 그래픽카드 — pass · 결과 표 100개 · 잘림</summary>

- 의도: [10차 새 질문] L3 칩셋 회사·세대 표현
- 요청: `{"question": "지포스 RTX 40 시리즈 그래픽카드", "userId": 2}`
- 판정: {"status": "none"}
- 응답: HTTP 200, code -, message -
- 시간: 총 1130 ms = 판정 - + 생성 - + 실행 - ms (+ 그 밖의 오버헤드)
- 내역 기록: 정상 · {"query_id": "1058", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.710", "retry_count": "1", "latency_ms": "1091"}
- 결과: 100행, 컬럼 module_id, name, brand, price, performance_score, memory_type, memory_capacity, recommended_power, uses_16pin, pcie_8pin_count, ports, image_url

```sql
SELECT m.module_id, m.name, m.brand, m.price, m.performance_score, gc.memory_type, gc.memory_capacity, gc.recommended_power, gc.uses_16pin, gc.pcie_8pin_count, gc.ports, m.image_url
FROM modules m
JOIN graphic_cards gc ON m.module_id = gc.module_id
WHERE m.name LIKE '%RTX 40%' OR gc.chipset LIKE '%RTX 40%'
```

```json
[
 {
  "module_id": 451,
  "name": "MSI 지포스 RTX 4060 벤투스 2X 블랙 OC 8GB",
  "brand": "MSI",
  "price": 419000,
  "performance_score": 19478,
  "memory_type": "GDDR6",
  "memory_capacity": 8,
  "recommended_power": 550,
  "uses_16pin": false,
  "pcie_8pin_count": 1,
  "ports": "HDMI 2.1 x1, DP 1.4a x3",
  "image_url": null
 },
 {
  "module_id": 452,
  "name": "GIGABYTE 지포스 RTX 4060 Ti EAGLE OC 8GB",
  "brand": "GIGABYTE",
  "price": 569000,
  "performance_score": 22594,
  "memory_type": "GDDR6",
  "memory_capacity": 8,
  "recommended_power": 550,
  "uses_16pin": false,
  "pcie_8pin_count": 1,
  "ports": "HDMI 2.1 x2, DP 1.4a x2",
  "image_url": null
 },
 {
  "module_id": 453,
  "name": "ASUS TUF Gaming 지포스 RTX 4070 SUPER OC 12GB",
  "brand": "ASUS",
  "price": 949000,
  "performance_score": 29934,
  "memory_type": "GDDR6X",
  "memory_capacity": 12,
  "recommended_power": 650,
  "uses_16pin": true,
  "pcie_8pin_count": 2,
  "ports": "HDMI 2.1 x2, DP 1.4a x3",
  "image_url": null
 },
 {
  "module_id": 454,
  "name": "ZOTAC GAMING 지포스 RTX 4080 SUPER Trinity 16GB",
  "brand": "ZOTAC",
  "price": 1590000,
  "performance_score": 34212,
  "memory_type": "GDDR6X",
  "memory_capacity": 16,
  "recommended_power": 750,
  "uses_16pin": true,
  "pcie_8pin_count": 3,
  "ports": "HDMI 2.1 x1, DP 1.4a x3",
  "image_url": null
 },
 {
  "module_id": 459,
  "name": "GIGABYTE 지포스 RTX 4060 AORUS MASTER 8GB",
  "brand": "GIGABYTE",
  "price": 494000,
  "performance_score": 20007,
  "memory_type": "GDDR6",
  "memory_capacity": 8,
  "recommended_power": 550,
  "uses_16pin": false,
  "pcie_8pin_count": 1,
  "ports": "HDMI 2.1 x1, DP 1.4a x3",
  "image_url": null
 }
]
```

</details>

<details><summary><b>T17</b> 골드 등급 미만 파워 — pass · 결과 표 100개 · 잘림</summary>

- 의도: [10차 새 질문] L3 등급 순서 해석 (미만)
- 요청: `{"question": "골드 등급 미만 파워", "userId": 2}`
- 판정: {"status": "none"}
- 응답: HTTP 200, code -, message -
- 시간: 총 925 ms = 판정 - + 생성 - + 실행 - ms (+ 그 밖의 오버헤드)
- 내역 기록: 정상 · {"query_id": "1059", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.700", "retry_count": "1", "latency_ms": "868"}
- 결과: 100행, 컬럼 module_id, certification, rated_power, form_factor

```sql
SELECT p.module_id, p.certification, p.rated_power, p.form_factor FROM power p WHERE p.certification <> 'Gold'
```

```json
[
 {
  "module_id": 601,
  "certification": "80PLUS BRONZE",
  "rated_power": 600,
  "form_factor": "ATX"
 },
 {
  "module_id": 602,
  "certification": "80PLUS STANDARD",
  "rated_power": 700,
  "form_factor": "ATX"
 },
 {
  "module_id": 603,
  "certification": "80PLUS GOLD",
  "rated_power": 750,
  "form_factor": "ATX"
 },
 {
  "module_id": 604,
  "certification": "80PLUS GOLD",
  "rated_power": 850,
  "form_factor": "ATX"
 },
 {
  "module_id": 605,
  "certification": "80PLUS GOLD",
  "rated_power": 1000,
  "form_factor": "ATX"
 }
]
```

</details>

<details><summary><b>T18</b> DDR5 32GB 듀얼 킷 램 — pass · 결과 표 62개</summary>

- 의도: [10차 새 질문] L3 듀얼 킷 → 2개 묶음, 용량은 키트 전체
- 요청: `{"question": "DDR5 32GB 듀얼 킷 램", "userId": 2}`
- 판정: {"status": "none"}
- 응답: HTTP 200, code -, message -
- 시간: 총 939 ms = 판정 - + 생성 - + 실행 - ms (+ 그 밖의 오버헤드)
- 내역 기록: 정상 · {"query_id": "1060", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.920", "retry_count": "1", "latency_ms": "887"}
- 결과: 62행, 컬럼 module_id, name, brand, price, memory_spec, capacity, clock, package_count

```sql
SELECT m.module_id, m.name, m.brand, m.price, r.memory_spec, r.capacity, r.clock, r.package_count
FROM rams r
JOIN modules m ON r.module_id = m.module_id
WHERE r.memory_spec = 'DDR5' AND r.capacity = 32 AND r.package_count = 2
```

```json
[
 {
  "module_id": 305,
  "name": "TeamGroup T-Force Delta RGB DDR5-6000 CL30 32GB(16Gx2)",
  "brand": "TeamGroup",
  "price": 159000,
  "memory_spec": "DDR5",
  "capacity": 32,
  "clock": 6000,
  "package_count": 2
 },
 {
  "module_id": 324,
  "name": "TeamGroup T-Force Delta RGB DDR5-6400 CL32 32GB(16Gx2)",
  "brand": "TeamGroup",
  "price": 171000,
  "memory_spec": "DDR5",
  "capacity": 32,
  "clock": 6400,
  "package_count": 2
 },
 {
  "module_id": 327,
  "name": "G.SKILL Trident Z5 Neo DDR5-6000 CL30 32GB(16Gx2)",
  "brand": "G.SKILL",
  "price": 176000,
  "memory_spec": "DDR5",
  "capacity": 32,
  "clock": 6000,
  "package_count": 2
 },
 {
  "module_id": 330,
  "name": "G.SKILL Trident Z5 Neo DDR5-6400 CL32 32GB(16Gx2)",
  "brand": "G.SKILL",
  "price": 185000,
  "memory_spec": "DDR5",
  "capacity": 32,
  "clock": 6400,
  "package_count": 2
 },
 {
  "module_id": 348,
  "name": "G.SKILL Trident Z5 RGB DDR5-6000 CL30 32GB(16Gx2)",
  "brand": "G.SKILL",
  "price": 183000,
  "memory_spec": "DDR5",
  "capacity": 32,
  "clock": 6000,
  "package_count": 2
 }
]
```

</details>

<details><summary><b>T19</b> i7-14700K에 꽂을 수 있는 ATX 메인보드 — pass · 0행</summary>

- 의도: [10차 새 질문] L3 호환 뷰 + 폼팩터 (중복 제거 필요)
- 요청: `{"question": "i7-14700K에 꽂을 수 있는 ATX 메인보드", "userId": 2}`
- 판정: {"status": "none"}
- 응답: HTTP 200, code -, message -
- 시간: 총 1005 ms = 판정 - + 생성 - + 실행 - ms (+ 그 밖의 오버헤드)
- 내역 기록: 정상 · {"query_id": "1061", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.990", "retry_count": "1", "latency_ms": "996"}
- 결과: 0행, 컬럼 module_id, name, form_factor, socket, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset

```sql
SELECT mb.module_id, m.name, mb.form_factor, mb.socket, mb.memory_spec, mb.memory_slots, mb.max_memory_gb, mb.has_video_output, mb.chipset
FROM modules m
JOIN v_cpu_board_compat v ON v.cpu_id = m.module_id
JOIN main_boards mb ON mb.module_id = v.board_id
WHERE m.name = 'i7-14700K' AND mb.form_factor = 'ATX'
```

</details>

<details><summary><b>T20</b> 150만원으로 게임용 컴퓨터 맞춰줘 — pass · 결과 표 100개 · 잘림</summary>

- 의도: [10차 새 질문] L3 견적 — 질문 문장의 예산
- 요청: `{"question": "150만원으로 게임용 컴퓨터 맞춰줘", "userId": 2}`
- 판정: {"status": "none"}
- 응답: HTTP 200, code -, message -
- 시간: 총 1060 ms = 판정 - + 생성 - + 실행 - ms (+ 그 밖의 오버헤드)
- 내역 기록: 정상 · {"query_id": "1062", "user_id": "2", "status": "SUCCESS", "verdict": "recommendation", "verdict_confidence": "0.980", "retry_count": "1", "latency_ms": "1005"}
- 결과: 100행, 컬럼 module_id, category_name, name, brand, price, performance_score

```sql
SELECT m.module_id,
       c.category_name,
       m.name,
       m.brand,
       m.price,
       m.performance_score
FROM modules AS m
JOIN categories AS c ON m.category_id = c.category_id
WHERE c.category_name IN ('CPU', 'Main Board', 'RAM', 'Graphic Card', 'Power', 'SSD')
  AND m.price <= 1500000
ORDER BY c.category_name, m.performance_score DESC
```

```json
[
 {
  "module_id": 1425,
  "category_name": "CPU",
  "name": "AMD 라이젠9 9950X3D (벌크)",
  "brand": "AMD",
  "price": 968000,
  "performance_score": 69500
 },
 {
  "module_id": 136,
  "category_name": "CPU",
  "name": "AMD 라이젠9 9950X3D",
  "brand": "AMD",
  "price": 1049000,
  "performance_score": 69500
 },
 {
  "module_id": 1424,
  "category_name": "CPU",
  "name": "AMD 라이젠9 9950X (멀티팩)",
  "brand": "AMD",
  "price": 862000,
  "performance_score": 66500
 },
 {
  "module_id": 1423,
  "category_name": "CPU",
  "name": "AMD 라이젠9 9950X (벌크)",
  "brand": "AMD",
  "price": 823000,
  "performance_score": 66500
 },
 {
  "module_id": 135,
  "category_name": "CPU",
  "name": "AMD 라이젠9 9950X",
  "brand": "AMD",
  "price": 899000,
  "performance_score": 66500
 }
]
```

</details>
