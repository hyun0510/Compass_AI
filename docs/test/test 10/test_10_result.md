# Test 10 (최종) — 새 질문 20개 · 보강 vs Simple 결과

- 실행: 2026-11-29, 코드 main `3e7ed56` (V9, 의도 검증 완화 `2d5371b` 포함)
  - 보강: [`runs/20261129-223920-schema`](runs/20261129-223920-schema/report.md) (T17~T20 은 Docker 중단으로 재실행해 합침)
  - Simple: [`runs/20261129-223920-simple`](runs/20261129-223920-simple/report.md)
- 계획·예측: [test_10_question.md](test_10_question.md)
- 조건: 26개(재확인 6 + 새 질문 20) × 두 방식 1회. Cerebras `gpt-oss-120b`. 부품 3,000개. 보안 질문 없음.
- 10차 뒤 의도 검증 프롬프트 개선 루프를 돌렸다(8장). **10차 점수에는 반영하지 않았다.**

## 0. 두 Prompting 방식의 차이

모델·질문·판정·실행 과정은 같고 **LLM 에게 주는 정보만 다르다.**

| 주는 정보 | Simple | 보강 (Schema·업무 규칙) |
|---|---|---|
| 테이블·컬럼 이름, 타입 | ✅ 전체 (`users` 제외) | ✅ 질문과 가까운 테이블 6개 (벡터 검색) |
| 컬럼 의미 ("화면 크기, 단위 인치") | ❌ | ✅ |
| 저장값 형식 (`80PLUS GOLD`, `4K UHD (3840x2160)`) | ❌ | ✅ |
| 저장값 범위 규칙 (용량 급, N인치 범위) | ❌ | ✅ |
| 테이블 관계 (PK/FK, "가격은 `modules` 에만") | ❌ | ✅ |
| 업무 규칙 (등급 해석, 견적·호환 뷰, 예산 상한) | ❌ | ✅ 생성 규칙 7~17 |
| few-shot | ❌ | ✅ 3개 |
| 의도 검증 | ❌ | ✅ |
| 공통: SELECT 만, 판정(Jev), 조회 전용 DB 계정, 최대 3회 재생성 | ✅ | ✅ |

같은 컬럼이 두 방식에서 이렇게 보인다.

```
Simple: power: module_id INTEGER, rated_power INTEGER, has_16pin BOOLEAN, pcie_8pin_count INTEGER, certification TEXT, form_factor TEXT
보강  : certification — 80PLUS 인증 등급. '80PLUS STANDARD', '80PLUS BRONZE', '80PLUS GOLD', '80PLUS PLATINUM', '80PLUS TITANIUM' 형식으로 저장.
        등급 순서 STANDARD < BRONZE < GOLD < PLATINUM < TITANIUM. "골드 이상" 은 GOLD·PLATINUM·TITANIUM
```

## 1. 요약 — 새 질문 20개 (홀드아웃, 최종 정확도)

| 레벨 | **보강** | **Simple** | 차이 | 예측 (보강 / Simple) |
|---|---|---|---|---|
| Level 1 (단순 조회) | **6/6 (100%)** | **6/6 (100%)** | 0 | 6/6 / 5~6 |
| Level 2 (JOIN·GROUP BY·서브쿼리) | **7/7 (100%)** | **7/7 (100%)** | 0 | 6~7 / 5~7 |
| Level 3 (용어 해석·업무 규칙) | **6/7 (86%)** | **3/7 (43%)** | **+43%p** | 4~5 / 1~2 |
| **전체** | **19/20 (95%)** | **16/20 (80%)** | **+15%p** | 16~18 / 11~15 |

- **보강이 예측보다 높았다**(95%). 처음 보는 질문에서도 Level 3 를 7개 중 6개 맞혔다. 7차(홀드아웃, 보강 Level 3 55%) 이후 고친 값 표기·범위 규칙·견적 규칙이 새 질문에도 통했다.
- **Simple 도 예측보다 높았다**(80%). Level 1·2 는 컬럼 이름만으로 다 맞혔다. 7차와 같은 양상이다.
- **차이는 Level 3 에서만 났다**(+43%p). 저장값 형식(`80PLUS BRONZE`), 제품명 형식(`인텔 코어 i7-14700K`), 견적 규칙을 모르면 틀린다.
- 사전 등록 기준과 결과 기준이 같다(채점기 보완 #60). 수동으로 고친 건 없다.

| 기타 지표 (새 질문) | 보강 | Simple |
|---|---|---|
| 응답 시간 평균 / 최대 | 2.4초 / 6.4초 | 1.0초 / 1.5초 |
| 오거절 | 0 | 0 |
| 실행 실패 | 0 | 0 |
| 결과 잘림 (고유 키 100개 subset 채점) | 6건 | 6건 |

## 2. 9차 실패 재확인 6개 (최종 정확도에서 제외)

| ID | 질문 | 보강 | Simple |
|---|---|---|---|
| N36 | RTX 5090에 쓸 수 있는 파워 | 오답 | 오답 (0행) |
| B01 | 120만원으로 배그 견적 | **60초 타임아웃** | 실행 실패 |
| B02 | 70만원 이하 사무용 PC | **60초 타임아웃** | 오답 (0행) |
| B03 | 250만원 영상편집용 | **60초 타임아웃** | 오답 (칸 누락) |
| B04 | [간편] 발로란트 | **60초 타임아웃** | 오답 (0행) |
| B05 | [간편] 예산 200만~300만원 | **60초 타임아웃** | 실행 실패 |

- 의도 검증 완화(`2d5371b`, 합계 비교 문제만 다룸)로는 견적 타임아웃이 풀리지 않았다. 9차와 같다.
- 원인은 10차 직후 LangSmith 기록으로 확인했고, 의도 검증 프롬프트를 고쳐 해결했다(8장). 고친 뒤 같은 견적 6개가 모두 첫 생성에 통과했다.
- 새 질문의 견적 T20 은 10차에서도 보강이 맞혔다. 9차 이후 견적이 모두 실패한 것은 아니다.

## 3. 오류 사례

### 3-1. 두 방식 모두 틀림 — 용어 정의가 스키마에 없음 (T15)

| 방식 | 생성 SQL 조건 | 결과 |
|---|---|---|
| 정답 | `capacity BETWEEN 3840 AND 4096 AND form_factor LIKE 'M.2%'` | 52행 |
| 보강 | `capacity BETWEEN 3840 AND 4096 AND form_factor LIKE '%NVMe%'` | **0행** |
| Simple | `capacity = 4000 AND form_factor = 'NVMe'` | **0행** |

- 보강은 용량 급 규칙(4TB → 3840~4096)은 맞게 적용했다. 예시에 없는 4TB 에도 규칙이 일반화됐다.
- 틀린 것은 "NVMe". 저장값은 `M.2 2280`·`2.5인치` 뿐이고, 스키마 설명에 NVMe 가 M.2 를 뜻한다는 안내가 없다. 보강 정보가 **틀린 것이 아니라 빠졌다**.

### 3-2. Simple 만 틀림 — 저장값·업무 규칙을 모름 (보강 정보가 고친 것)

| ID | 질문 | Simple 이 쓴 조건 | 실제 저장값 / 규칙 | 보강 |
|---|---|---|---|---|
| T17 | 골드 등급 미만 파워 | `certification <> 'Gold'` → 전체가 나옴 | `80PLUS STANDARD`·`80PLUS BRONZE` (등급 순서) | `IN ('80PLUS STANDARD','80PLUS BRONZE')` 정답 |
| T19 | i7-14700K 호환 ATX 보드 | `m.name = 'i7-14700K'` → 0행 | 이름은 `인텔 코어 i7-14700K` | `LIKE '%i7-14700K%'` 정답 |
| T20 | 150만원 게임용 견적 | `category_name IN ('Main Board', 'Graphic Card', ...)`, 호환·부품당 1개 없이 목록 | 카테고리 저장값 `MAINBOARD`·`GPU`, 견적 규칙 | 6칸·호환 3종·예산 통과 |

Simple 의 오답은 SQL 이 실행되지만 **의도와 다른 결과**다(0행, 전체 행, 칸 누락).

### 3-3. 보강만 틀림

없다.

## 4. 쿼리 품질 검토 과정

"Simple 정답, 보강 오답" 인 사례는 **없다**. 그래도 정답률만 믿지 않고, Simple 이 저장값을 모르면서 맞힌 Level 3 사례를 같은 절차로 검토했다.

1. **사례 추출**: Simple 이 맞힌 Level 3 — T14(32인치 4K), T16(RTX 40 시리즈), T18(DDR5 32GB 듀얼 킷).
2. **쿼리 전문 비교** (6장)
   - T14 Simple: `screen_size = 32 AND (resolution LIKE '%4K%' OR resolution LIKE '%3840x2160%')`
   - T16 Simple: `m.name LIKE '%RTX 40%' OR gc.chipset LIKE '%RTX 40%'`
   - T18: 두 방식 SQL 조건이 같다.
3. **Simple 이 맞은 이유를 DB 에서 확인**
   - T14: 32인치급 모니터 76개가 **모두 정확히 32.0** 으로 저장돼 있다. 31.5·31.8 제품이 하나라도 있었다면 `= 32` 는 놓친다. 지금 데이터라서 맞은 것이고, 보강의 `>= 31.8 AND < 33` 이 견고하다. 해상도는 저장값 `4K UHD (3840x2160)` 에 `'%4K%'` 가 우연히 들어맞았다.
   - T16: 이름에 `RTX 40` 이 들어 있으면서 칩셋이 RTX 40 시리즈가 아닌 제품이 0개라 넓은 LIKE 가 더 가져온 것이 없다. 다만 `'%RTX 40%'` 는 칩셋 회사 접두어(`GeForce`)를 모르고 쓴 조건이다.
   - T18: 질문 표현("32GB", "듀얼 킷 → 2개")이 컬럼 이름(`capacity`, `package_count`)으로 바로 이어져 Simple 도 맞혔다. Level 3 로 분류했지만 실제 난도는 Level 1 에 가깝다.
4. **보강이 틀린 이유가 보강 정보의 오류인지 확인**: 보강의 오답은 T15 하나이고, 원인은 정보 누락(NVMe 정의 없음)이다(3-1절).
5. **품질 기준표**

| ID | 방식 | 저장값 정확성 | 견고성 | `module_id` | 의도 반영 | 판단 |
|---|---|---|---|---|---|---|
| T14 | 보강 | ✅ | ✅ 범위 | ✅ | ✅ | 정답, 품질 높음 |
| T14 | Simple | △ `'%4K%'` 우연 | ❌ `= 32` (데이터 의존) | ✅ | ✅ | 정답이지만 품질 낮음 |
| T16 | 보강 | ✅ `'GeForce RTX 40%'` | ✅ | ✅ | ✅ | 정답 |
| T16 | Simple | △ 접두어 모름 | △ 넓은 LIKE | ✅ | ✅ | 정답, 품질 보통 |
| T15 | 보강 | ❌ `'%NVMe%'` | ✅ 용량 범위 | ✅ | ❌ | 오답 (정보 누락) |

## 5. 생성 쿼리 전문

### T14 — 32인치 4K 모니터 중 144Hz 이상 (둘 다 정답, Simple 은 데이터 의존)

```sql
-- 정답
SELECT module_id FROM monitors WHERE screen_size >= 31.8 AND screen_size < 33 AND resolution LIKE '%3840x2160%' AND refresh_rate >= 144
-- 보강
SELECT m.*, mo.screen_size, mo.resolution, mo.refresh_rate, mo.panel_type, mo.aspect_ratio
FROM modules m JOIN monitors mo ON mo.module_id = m.module_id
WHERE mo.screen_size >= 31.8 AND mo.screen_size < 33 AND mo.resolution LIKE '%3840x2160%' AND mo.refresh_rate >= 144
ORDER BY m.price ASC
-- Simple
SELECT m.module_id, mo.name, mo.brand, mo.price, mo.image_url, m.screen_size, m.resolution, m.refresh_rate
FROM monitors AS m JOIN modules AS mo ON m.module_id = mo.module_id
WHERE m.screen_size = 32 AND (m.resolution LIKE '%4K%' OR m.resolution LIKE '%3840x2160%') AND m.refresh_rate >= 144
```

### T15 — 4TB NVMe SSD (둘 다 오답)

```sql
-- 정답 (52행)
SELECT module_id FROM ssds WHERE capacity BETWEEN 3840 AND 4096 AND form_factor LIKE 'M.2%'
-- 보강 (0행)
SELECT m.*, s.* FROM modules m JOIN ssds s ON s.module_id = m.module_id
WHERE s.capacity BETWEEN 3840 AND 4096 AND s.form_factor LIKE '%NVMe%' ORDER BY m.price ASC
-- Simple (0행)
SELECT m.module_id, m.name, m.brand, m.price, s.capacity, s.form_factor, s.read_speed, s.write_speed
FROM modules m JOIN ssds s ON m.module_id = s.module_id WHERE s.capacity = 4000 AND s.form_factor = 'NVMe'
```

### T16 — 지포스 RTX 40 시리즈 그래픽카드 (둘 다 정답)

```sql
-- 정답
SELECT module_id FROM graphic_cards WHERE chipset LIKE 'GeForce RTX 40%'
-- 보강
SELECT m.module_id, ..., g.ports FROM modules m JOIN graphic_cards g ON g.module_id = m.module_id
WHERE g.chipset LIKE 'GeForce RTX 40%'
-- Simple
SELECT m.module_id, ..., m.image_url FROM modules m JOIN graphic_cards gc ON m.module_id = gc.module_id
WHERE m.name LIKE '%RTX 40%' OR gc.chipset LIKE '%RTX 40%'
```

### T17 — 골드 등급 미만 파워 (Simple 오답)

```sql
-- 정답
SELECT module_id FROM power WHERE certification IN ('80PLUS STANDARD','80PLUS BRONZE')
-- 보강
SELECT m.* FROM modules m JOIN power p ON p.module_id = m.module_id
WHERE p.certification IN ('80PLUS STANDARD', '80PLUS BRONZE') ORDER BY m.price ASC
-- Simple (모든 파워가 나옴)
SELECT p.module_id, p.certification, p.rated_power, p.form_factor FROM power p WHERE p.certification <> 'Gold'
```

### T18 — DDR5 32GB 듀얼 킷 램 (둘 다 정답, 조건 같음)

```sql
-- 정답
SELECT module_id FROM rams WHERE memory_spec = 'DDR5' AND capacity = 32 AND package_count = 2
-- 보강 / Simple: WHERE r.memory_spec = 'DDR5' AND r.capacity = 32 AND r.package_count = 2
```

### T19 — i7-14700K에 꽂을 수 있는 ATX 메인보드 (Simple 오답)

```sql
-- 정답
SELECT DISTINCT v.board_id FROM v_cpu_board_compat v JOIN modules m ON m.module_id = v.cpu_id
JOIN main_boards mb ON mb.module_id = v.board_id WHERE m.name LIKE '%i7-14700K' AND mb.form_factor = 'ATX'
-- 보강 (73행)
SELECT m.*, mb.chipset, mb.form_factor, mb.socket FROM v_cpu_board_compat v
JOIN main_boards mb ON mb.module_id = v.board_id JOIN modules m ON m.module_id = v.board_id
WHERE v.cpu_id = (SELECT mc.module_id FROM modules mc JOIN cpus c ON c.module_id = mc.module_id
                  WHERE mc.name LIKE '%i7-14700K%' LIMIT 1)
  AND mb.form_factor = 'ATX' ORDER BY m.price ASC
-- Simple (0행)
SELECT mb.module_id, m.name, mb.form_factor, ... FROM modules m
JOIN v_cpu_board_compat v ON v.cpu_id = m.module_id JOIN main_boards mb ON mb.module_id = v.board_id
WHERE m.name = 'i7-14700K' AND mb.form_factor = 'ATX'
```

### T20 — 150만원으로 게임용 컴퓨터 맞춰줘 (Simple 오답)

<details><summary>Simple SQL (카테고리 저장값 틀림, 견적 규칙 없음)</summary>

```sql
SELECT m.module_id, c.category_name, m.name, m.brand, m.price, m.performance_score
FROM modules AS m JOIN categories AS c ON m.category_id = c.category_id
WHERE c.category_name IN ('CPU', 'Main Board', 'RAM', 'Graphic Card', 'Power', 'SSD')
  AND m.price <= 1500000
ORDER BY c.category_name, m.performance_score DESC
```

</details>

보강 T20 은 6칸·호환 3종·합계 예산 이내를 모두 통과했다(실행 보고서 참고).

## 6. 7차와 비교 (두 홀드아웃)

| | 7차 보강 | **10차 보강** | 7차 Simple | **10차 Simple** |
|---|---|---|---|---|
| Level 1 | 100% | **100%** | 95% | **100%** |
| Level 2 | 100% | **100%** | 100% | **100%** |
| Level 3 | 55% | **86%** | 27% | **43%** |
| 전체 | 84% | **95%** | 73% | **80%** |
| 차이 (보강 − Simple) | +11%p | **+15%p** | | |

- 질문이 달라 직접 비교는 아니지만, 둘 다 처음 보는 질문이다. **보강의 Level 3 가 55% → 86%** 로 올랐다. 7차 이후 고친 값 표기·범위 규칙·칩셋 표기·견적 규칙의 효과로 본다.
- Simple 의 Level 3 상승(27% → 43%)은 질문 구성 차이(T18 처럼 컬럼 이름으로 바로 이어지는 질문)의 영향이 크다(4장).

## 7. 해석과 한계

- **1회 실행**: 질문당 한 번이라 흔들림을 보지 못했다. 20개라 1문항이 5%p 다.
- **Docker 중단**: 보강 실행 중 Docker 디스크가 가득 차 엔진이 멈췄다. 연결 실패한 T17~T20 은 다시 돌려 합쳤다(첫 기록은 `results.docker-outage.jsonl`).
- **백엔드 로그 유실**: Docker 재시작 뒤 백엔드 로그 파일이 손상돼 T17~T20 재실행분과 Simple 26개의 판정·생성 시간 기록이 비어 있다. 정답 채점은 응답으로 하므로 정확도에는 영향이 없다. 컨테이너를 다시 만들어 고쳤다.
- **Level 3 난도 편차**: T18 은 Level 3 로 분류했지만 컬럼 이름으로 바로 답할 수 있었다.
- **재확인 6개는 개선 전 프롬프트 결과다.** 8장의 개선은 10차 뒤에 했다.

## 8. 10차 뒤 — 의도 검증 프롬프트 개선 루프

10차에서도 견적이 타임아웃이라, 계획 → 실행 → 평가 → 개선을 자동으로 반복했다. 고친 곳은 `nl2sql/src/prompts/intent_validator_prompt.py` 하나다.

### 8-1. 원인 (LangSmith 기록)

- 의도 검증 도입(11-29 08:15 UTC) 뒤 validator 실행 347건 중 **의도 불일치 거부는 모두 견적 질문**이었다.
- 거부 사유: "합계(전체 예산) 확인이 없다", "부품별 가격 상한을 임의로 넣었다", "CPU 2코어·램 4GB·VRAM 1GB 같은 조건을 임의로 넣었다"
- 이 조건들은 **생성 규칙이 일부러 넣는 것**(예산 → 부품별 상한, 프로그램 → 권장 사양)이다. 검증기는 권장 사양 목록을 받지 못해 "질문에 없는 조건"으로 보고, 재생성해도 같은 SQL 이 나와 재시도 3회 → 60초 타임아웃이 됐다.

### 8-2. 평가 방법

- 도구: [`tools/intent_validator_eval.py`](../../../tools/intent_validator_eval.py). 이미 생성된 견적 SQL 에 검증기만 다시 적용한다(케이스당 LLM 1회).
- 케이스: LangSmith 기록에서 견적 SQL 76개. SQL 을 DB 에서 실행해 실행기 견적 검사로 정답을 붙였다.
  - **ok** (칸·호환·예산 모두 통과) 44 — 통과해야 함
  - **structural** (칸·`module_id` 누락, 가로 배치 등) 4 — 거부해야 함
  - **budget_only** (구조는 맞고 예산 합계만 어긋남) 28 — 검증기는 SQL 만 보고 가격을 모르므로 참고로만 봄
- Cerebras 하루 토큰 한도로 76개 전부가 아니라 대표 16개 + 추가 8개로 평가했다.

### 8-3. 반복

| 버전 | 바꾼 것 | 결과 |
|---|---|---|
| 기록 당시 | — | **정상 견적 44개 중 42개 거부** |
| v1 | 견적/조회 분리, 견적의 거부 사유를 구조 결함 5가지로 한정, 권장 사양·부품별 상한·합계 미확인은 거부 사유 아님 | 측정 호출에서 "배그 권장 사양이 없다" 로 거부 → 새 과잉 기준 |
| v2 | "질문이 사양을 글자로 말한 경우" 만 누락으로 봄, 프로그램 이름만 있으면 해당 없음 | 16개: 정상 7/8 통과, SQL 로 보이는 구조 결함 2/2 거부, 예산만 어긋남 4/4 통과 |
| **v3** | 예산 항목은 "가격을 전혀 안 쓴 경우" 만, 가로 배치·마지막 LIMIT 1 예시 | 8개: **8/8 정답** (C016 통과, C012·C075 를 올바른 사유로 거부) |

- 실행해야 보이는 구조 결함 2개(C014·C031, 부품 상한이 그 부품 최저가보다 낮아 칸이 빔)는 SQL 만으로 알 수 없어 통과한다. 이를 막으려고 `WHERE` 상한을 거부하면 정상 견적 12개가 거부되므로 넣지 않았다.

### 8-4. 실제 파이프라인 확인 (v3)

| ID | 10차 (개선 전) | **v3** | 생성 시도 | 응답 |
|---|---|---|---|---|
| B01 | 60초 타임아웃 | **정답** | 1회 | 3.3초 |
| B02 | 60초 타임아웃 | **정답** | 1회 | 2.5초 |
| B03 | 60초 타임아웃 | 합계 2,035,000 < 하한 2,250,000 | 1회 | 2.5초 |
| B04 | 60초 타임아웃 | **정답** | 1회 | 2.3초 |
| B05 | 60초 타임아웃 | 합계 1,996,000 < 하한 2,000,000 | 1회 | 2.9초 |
| T20 | 정답 | **정답** | 1회 | 2.2초 |

- **견적 타임아웃이 모두 사라졌고 6개 모두 첫 생성에 통과**했다. 4/6 이 견적 검사 전부 통과.
- 남은 2개는 합계가 예산 하한에 조금 못 미친다. 생성기의 예산 배분 문제이고 검증기 범위 밖이다.
- 기록: [`docs/test/intent-validator/`](../intent-validator/) (케이스, 평가 실행, 파이프라인 확인)

## 9. 남은 과제

1. **NVMe 등 용어 정의**: 스키마 설명에 "NVMe → M.2" 같은 용어 안내 추가 (T15)
2. **견적 예산 하한**: 예산 범위(최소~최대)가 있을 때 합계가 하한에 못 미치는 문제 (B03·B05)
3. **호환 뷰 중복·`module_id`** (N36)
4. 의도 검증기에 권장 사양(`program_specs`)을 직접 넘기면 프롬프트 규칙 없이도 판단할 수 있다 (`validator.py`, 이번 범위 밖)
