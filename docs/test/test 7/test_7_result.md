# Test 7 — 난이도별 · Prompting 방식 비교 결과

- 실행: 2026-11-29 15:27 ~ 15:57
  - 보강 방식: [`runs/20261129-152727-schema`](runs/20261129-152727-schema/report.md)
  - Simple 방식: [`runs/20261129-152727-simple`](runs/20261129-152727-simple/report.md)
- 계획·예측: [test_7_question.md](test_7_question.md)
- 조건: 질문 62개(Level 1: 20, Level 2: 20, Level 3: 22), 방식별 1회. Cerebras `gpt-oss-120b`. LLM 한도로 무효가 된 질문은 0건이다.

## 0. 두 Prompting 방식의 차이

모델(`gpt-oss-120b`), 질문, 판정, 실행 과정은 같다. **LLM 에게 주는 정보만 다르다.**

| 주는 정보 | Simple | 보강 (Schema·업무 규칙) |
|---|---|---|
| 테이블·컬럼 이름, 타입 | ✅ 전체 25개 테이블 (`users` 제외) | ✅ 질문과 가까운 테이블 6개 (벡터 검색) |
| 컬럼 의미 ("화면 크기, 단위 인치") | ❌ | ✅ |
| 저장값 형식 (`80PLUS GOLD`, `4K UHD (3840x2160)`) | ❌ | ✅ |
| 테이블 관계 (PK/FK, "가격은 `modules` 에만 있다") | ❌ | ✅ |
| 업무 규칙 (등급 "이상" 해석, 값 표기, 견적·호환 뷰 사용법) | ❌ | ✅ 생성 규칙 7~17 |
| 비슷한 질문-정답 SQL 예시 (few-shot) | ❌ | ✅ 3개 |
| 공통: SELECT 만 허용, JSON 출력, 검증 실패 시 최대 3회 재생성 | ✅ | ✅ |

예를 들어 모니터 해상도 컬럼은 두 방식에서 이렇게 다르게 보인다.

```
Simple: monitors: module_id INTEGER, screen_size DECIMAL(3,1), resolution TEXT, panel_type TEXT, refresh_rate INTEGER, aspect_ratio TEXT
보강  : resolution — 해상도. '이름 (가로x세로)' 형식으로 저장: 'FHD (1920x1080)', 'QHD (2560x1440)', '4K UHD (3840x2160)' …
        resolution = '3840x2160' 처럼 쓰면 0행이 되므로 LIKE '%3840x2160%' 처럼 찾는다. 4K/UHD → 3840x2160, QHD → 2560x1440
```

실제 서비스는 항상 보강 방식으로 동작한다. Simple 은 비교 실험용이다(`NL2SQL_PROMPT_MODE=simple`).

## 1. 요약

정답률은 두 기준으로 적는다.

- **사전 등록 기준**: 결과에 키 컬럼(`module_id` 등)이 없으면 오답으로 본다. 실행기가 자동으로 채점한 값이다.
- **결과 기준**: 키 컬럼은 없지만 나온 행이 정답과 같은 6건을 정답으로 본다. 이 6건은 생성된 SQL 을 다시 실행해, 제품 이름 목록이 정답과 개수까지 같은지 확인했다(2장).

| 레벨 | 보강 (사전 등록) | **보강 (결과)** | Simple (사전 등록) | **Simple (결과)** | 차이 (결과 기준) |
|---|---|---|---|---|---|
| Level 1 (단순 조회) | 19/20 (95%) | **20/20 (100%)** | 19/20 (95%) | **19/20 (95%)** | +5%p |
| Level 2 (JOIN·GROUP BY·서브쿼리) | 20/20 (100%) | **20/20 (100%)** | 19/20 (95%) | **20/20 (100%)** | 0 |
| Level 3 (용어 해석·업무 규칙) | 8/22 (36%) | **12/22 (55%)** | 6/22 (27%) | **6/22 (27%)** | **+28%p** |
| **전체** | 47/62 (76%) | **52/62 (84%)** | 44/62 (71%) | **45/62 (73%)** | **+11%p** |

Level 3 을 정답 SQL 질문과 견적으로 나누면 이렇다.

| Level 3 세부 | 보강 (결과) | Simple (결과) |
|---|---|---|
| 정답 SQL 질문 14개 (값 표기·용어·호환) | 10/14 (71%) | 6/14 (43%) |
| 견적 8개 (칸·호환·예산 검사) | 2/8 (25%) | 0/8 (0%) |

| 기타 지표 | 보강 | Simple |
|---|---|---|
| 오거절 | 0 | 0 |
| 거절·실행 실패 | 0 | 1 (B05 실행 실패) |
| 생성 지연 평균 / 최대 | 0.86초 / 2.2초 | 0.97초 / 14.3초 |
| 재생성 발생 | 0건 | 3건 |

예측(보강 약 85%, Simple 약 55%)과 비교하면 다음과 같다.

- 보강 방식(결과 기준 84%)은 예측대로 나왔다.
- Simple 방식(73%)은 예측보다 높았다. Level 1·2 는 컬럼 이름만으로도 거의 다 맞혔기 때문이다.
- 대신 Level 3 의 차이는 예측대로 크게 벌어졌다.

## 2. 키 컬럼 누락 6건 (사전 등록 기준에서만 오답)

| 방식 | ID | 질문 | 생성 SQL 이 낸 컬럼 | 다시 실행해 비교 |
|---|---|---|---|---|
| 보강 | N06 | 브론즈 600W 파워 | `name, rated_power, certification, price` | 1행 = 정답 1행, 같음 |
| 보강 | N07 | 1200W 이상 골드 등급 이상 파워 | 〃 | 20행 = 20행, 같음 |
| 보강 | N17 | 길이 320mm 넘는 그래픽카드 | `name, chipset, length_mm, price` | 34행 = 34행, 같음 |
| 보강 | N35 | i5-13600K랑 같이 쓸 수 있는 메인보드 | `name, brand, price, chipset, form_factor` | 74행 = 74행, 같음 |
| 보강 | N36 | RTX 5090에 쓸 수 있는 파워 | `name, price, rated_power, …` | 47행 = 47행, 같음 |
| Simple | M01 | 제조사별 SSD 개수 | `manufacturer` (brand 를 다른 이름으로) | 9개 = 9개, 같음 |

질의 결과로는 정답이지만, **서비스 기준으로는 결함**이다.

- 생성 규칙 8은 "부품 목록을 조회할 때 modules 의 모든 컬럼을 포함"하라고 한다. 위 보강 5건은 이 규칙을 따르지 않아 `module_id` 가 없다.
- `module_id` 가 없으면 화면에서 그 부품을 장바구니에 담거나 상세를 열 수 없다.

## 3. 오류 사례 (실행은 됐지만 의도와 다른 결과)

### 3-1. 두 방식 모두 틀린 것 — 업무 용어 정의가 스키마 설명에 없음

| ID | 질문 | 생성 SQL (요지) | 정답 | 원인 |
|---|---|---|---|---|
| N02 | FHD 24인치 모니터 | `screen_size = 24` → 19행 | 25행 (`23.8 이상 25 미만`) | "24인치"는 23.8인치 제품을 포함하는 업계 표기. 저장값은 23.8 |
| N11 | 500GB SSD 전부 | `capacity = 500` → 18행 | 30행 (`480~512`) | 500GB 급에 480·500·512 가 섞여 있다. 보강 방식에는 TB 범위 규칙만 있고 GB 급 규칙은 없다 |
| N13 | 라데온 RX 7600 | 보강: `chipset LIKE '%RX 7600%'` → 11행 | 6행 | RX 7600 XT 까지 포함. Simple: `m.brand = 'Radeon'` → 0행 (칩셋 이름을 제조사로 착각) |

### 3-2. 보강 정보가 고친 것 (Simple 만 틀림) — 저장값 형식

| ID | 질문 | Simple 이 쓴 조건 | 실제 저장값 | 보강 방식 |
|---|---|---|---|---|
| N01 | 1440p 165Hz 이상 | `resolution LIKE '%1440p%'` → 0행 | `QHD (2560x1440)` | `LIKE '%2560x1440%'` 정답 |
| N07 | 골드 등급 이상 | `IN ('Gold','Platinum','Titanium')` → 0행 | `80PLUS GOLD` … | 정답 |
| N10 | 1TB M.2 SSD | `capacity = 1024 AND form_factor = 'M.2'` → 0행 | `M.2 2280`, 1TB 는 960~1024 | 정답 |
| N33 (L1) | 5400RPM 4TB 이상 HDD | `capacity >= 4096` → 0행 (GB 로 가정) | HDD 는 TB 단위 | 정답 |
| N35 | i5-13600K 호환 보드 | `c.name = 'i5-13600K'` → 0행 | 이름이 `인텔 코어 i5-13600K` 처럼 더 길다 | 정답 |
| N36 | RTX 5090 호환 파워 | `m.name = 'RTX 5090'` → 0행 | 칩셋 `GeForce RTX 5090` | 정답 |

Simple 방식의 오답은 대부분 **0행**이다. SQL 이 문법적으로 맞고 실행도 되지만, 저장값 형식을 몰라 아무것도 찾지 못했다.
요구사항의 "실행되더라도 질문 의도와 다른 결과"에 해당하는 전형적인 사례다.

### 3-3. 보강 방식만 틀린 것 — 잘못된 해석

| ID | 질문 | 보강 | Simple |
|---|---|---|---|
| N14 | 인텔 Arc 그래픽카드 전부 | `chipset LIKE 'Arc%' AND m.brand = 'Intel'` → 0행. 그래픽카드의 `brand` 는 카드 제조사(ASRock 등)이고 칩셋은 `Intel Arc …` 로 저장돼 있다 | `LOWER(chipset) LIKE '%intel arc%'` → 정답 |

원인은 **보강 정보 자체의 오류**다. 아래 3-5절에 쿼리 전문과 함께 적었다.

- 스키마 설명의 칩셋 예시는 `Arc B580`인데, 실제 저장값은 `Intel Arc B580`이다.
- 제조사(`brand`) 예시에 "인텔"이 들어 있다.

### 3-5. Simple 만 정답인 사례 — 생성 쿼리와 품질

결과가 정답과 같다고 해서 쿼리 품질이 좋다는 뜻은 아니다. 그래서 Simple 만 정답으로 채점된 3건은 생성 쿼리를 그대로 두고 품질을 따로 본다.
3건은 사전 등록 기준 N06·N14·N17 이고, 결과 기준으로는 N14 하나다.

#### 쿼리 품질 검토 과정

**출발점이 된 의문**: Simple 은 저장값 형식도 업무 규칙도 모른다. 그런데 보강 방식이 틀린 질문을 Simple 이 맞혔다.
그렇다면 그 정답은 쿼리가 좋아서가 아니라 **우연일 수 있다**고 보고, 아래 순서로 확인했다.

1. **판정이 갈린 사례 추출**: 두 방식의 판정이 다른 질문 중 "Simple 정답, 보강 오답"인 것을 사전 등록 기준과 결과 기준으로 각각 뽑았다(N06·N14·N17).
2. **쿼리 전문 비교**: 정답 SQL, 보강 SQL, Simple SQL 을 나란히 놓고 WHERE 조건과 출력 컬럼을 비교했다.
3. **Simple 이 맞은 이유 검증**: 저장값을 모르면서 맞았다면 무엇 덕분인지 DB 에서 직접 확인했다.
   - N06: 컬럼 정렬 규칙(collation)을 확인했다. 대소문자를 구분하지 않는 `utf8mb4_0900_ai_ci` 였다.
   - 같은 조건을 대소문자를 구분해(`LIKE BINARY '%Bronze%'`) 다시 실행하니 0행이었다. 즉 Simple 의 정답은 DB 설정에 기댄 우연이다.
4. **보강이 틀린 이유 검증**: 보강 정보를 받고도 틀렸다면 그 정보가 맞았는지 확인했다.
   - N14: 스키마 설명(`schema_docs.json`)의 칩셋 예시가 `Arc B580` 이었다. 실제 저장값은 `Intel Arc B580` 이다.
   - 제조사 예시에는 "인텔"이 들어 있었다. 보강 정보 자체가 틀렸다.
5. **품질 기준표로 판단**: 아래 네 기준으로 두 쿼리를 다시 평가했다.

품질은 네 가지로 본다.

- **저장값 정확성**: 실제 저장값을 그대로 썼는가
- **견고성**: 대소문자·부분 일치 같은 우연에 기대지 않는가
- **서비스 요구**: 부품 목록에 `module_id` 가 있는가(생성 규칙 8. 장바구니·상세에 필요)
- **의도 반영**: 질문의 조건만 정확히 걸었는가

#### N06 브론즈 600W 파워 (Level 3)

```sql
-- 정답
SELECT module_id FROM power WHERE certification = '80PLUS BRONZE' AND rated_power = 600

-- 보강 (결과 1행 = 정답, 키 컬럼 없음)
SELECT m.name, p.rated_power, p.certification, m.price
FROM modules m JOIN power p ON p.module_id = m.module_id
WHERE p.rated_power = 600 AND p.certification = '80PLUS BRONZE'
ORDER BY m.price ASC

-- Simple (결과 1행 = 정답)
SELECT m.module_id, m.name, m.brand, m.price, p.rated_power, p.certification, p.form_factor
FROM modules AS m JOIN power AS p ON m.module_id = p.module_id
WHERE p.rated_power = 600
  AND p.certification LIKE '%Bronze%'
```

| 기준 | 보강 | Simple |
|---|---|---|
| 저장값 정확성 | ✅ `'80PLUS BRONZE'` 그대로 | ❌ 저장값을 모르고 `'%Bronze%'` 로 추측 |
| 견고성 | ✅ | ❌ **우연히 맞음**: 컬럼 정렬 규칙이 대소문자를 구분하지 않아(`utf8mb4_0900_ai_ci`) `Bronze` 가 `BRONZE` 와 일치했다. 대소문자를 구분해 비교하면(`LIKE BINARY`) 0행이다 |
| 서비스 요구 (`module_id`) | ❌ 없음 | ✅ 있음 |
| 의도 반영 | ✅ (+ 가격순 정렬) | ✅ |

**판단**: 질의 정확성은 보강이 높고, 서비스 요구는 Simple 만 지켰다. Simple 의 정답은 DB 설정에 기댄 우연이다.

#### N14 인텔 Arc 그래픽카드 전부 (Level 3)

```sql
-- 정답
SELECT module_id FROM graphic_cards WHERE chipset LIKE 'Intel Arc%'

-- 보강 (0행, 오답)
SELECT m.*
FROM modules m JOIN graphic_cards g ON g.module_id = m.module_id
WHERE g.chipset LIKE 'Arc%'
  AND m.brand = 'Intel'

-- Simple (12행 = 정답)
SELECT g.*, m.name, m.brand, m.price, m.performance_score, m.image_url
FROM graphic_cards AS g JOIN modules AS m ON g.module_id = m.module_id
WHERE LOWER(g.chipset) LIKE '%intel arc%'
```

| 기준 | 보강 | Simple |
|---|---|---|
| 저장값 정확성 | ❌ 두 가지가 틀렸다. ① 칩셋을 `'Arc%'` 로 시작한다고 봤다(실제 `Intel Arc A750` 등) ② "인텔"을 카드 제조사 조건 `brand = 'Intel'` 로 해석했다(그래픽카드 제조사는 ASRock·Sparkle 등) | 🔺 저장값을 모르지만 양쪽 와일드카드로 넓게 찾아 맞았다 |
| 견고성 | — | 🔺 `LOWER()` 로 대소문자 영향을 없앤 것은 견고하다. 다만 `'%intel arc%'` 는 칩셋 문자열 어디에든 걸리는 부분 일치라, 비슷한 이름이 생기면 넓게 잡힌다 |
| 서비스 요구 (`module_id`) | ✅ (`m.*`) | ✅ (`g.*` 에 포함) |
| 의도 반영 | ❌ 불필요한 제조사 조건 | ✅ |

**판단**: 보강 방식의 실패 원인은 모델이 아니라 **보강 정보의 오류**다.

- 스키마 설명(`schema_docs.json`)의 칩셋 예시가 `Arc B580`(실제 `Intel Arc B580`)이다.
- 제조사 예시에 CPU 제조사 "인텔"이 들어 있다.
- 보강 정보가 틀리면 Simple 보다 나빠질 수 있다는 사례다.

#### N17 길이 320mm 넘는 그래픽카드 (Level 1)

```sql
-- 정답
SELECT module_id FROM graphic_cards WHERE length_mm > 320

-- 보강 (34행 = 정답, 키 컬럼 없음)
SELECT m.name, g.chipset, g.length_mm, m.price
FROM modules m JOIN graphic_cards g ON g.module_id = m.module_id
WHERE g.length_mm > 320
ORDER BY g.length_mm ASC

-- Simple (34행 = 정답)
SELECT gc.module_id, m.name, m.brand, gc.length_mm, m.price
FROM graphic_cards gc JOIN modules m ON gc.module_id = m.module_id
WHERE gc.length_mm > 320
```

| 기준 | 보강 | Simple |
|---|---|---|
| 저장값 정확성 | ✅ | ✅ |
| 견고성 | ✅ | ✅ |
| 서비스 요구 (`module_id`) | ❌ 없음 | ✅ 있음 |
| 의도 반영 | ✅ | ✅ |

**판단**: 조건은 둘 다 같고 정확하다. 차이는 `module_id` 포함 여부(규칙 8)뿐이다.

#### 정리

| ID | Simple 이 맞은 이유 | 보강이 틀린 이유 | 쿼리 품질이 더 나은 쪽 |
|---|---|---|---|
| N06 | DB 가 대소문자를 구분하지 않아 **우연히** 일치 | 키 컬럼 누락 (조건은 정확) | 조건은 보강, 서비스 요구는 Simple |
| N14 | 넓은 부분 일치로 맞힘 | **스키마 설명의 예시 오류**를 따라 잘못 해석 | Simple |
| N17 | 정확 | 키 컬럼 누락 (조건은 정확) | 조건은 같음, 서비스 요구는 Simple |

- "Simple 만 맞음" 3건 중 N06 은 실질적으로 보강 쪽 쿼리가 더 정확하다.
- 보강 방식이 질의 자체를 틀린 것은 N14 하나이고, 원인은 보강 정보의 오류다.

### 3-4. 견적 (Level 3)

| ID | 질문 | 보강 | Simple |
|---|---|---|---|
| B01 | 120만원 배그 | 합계 122.9만 > 120만 | `builds`(저장된 견적, 비어 있음) 테이블 조회 → 부품 없음 |
| B02 | 70만원 사무용, 그래픽카드 없이 | ✅ | 부품 id 없이 이름만 → 검사 불가 |
| B03 | 250만원 정도 영상편집 | 합계 169.3만 < 225만 (하한 미달) | 칸 3개 없음, 같은 카테고리 여러 개 → 합계 3,633만 |
| B04 | 발로란트 | ✅ | 보드·SSD·파워 없음 |
| B05 | 200~300만원 | 합계 185.3만 < 200만 | 실행 실패 |
| B06 | 60만원 최대 성능 게임용 | 파워·GPU 칸 없음 | `builds` 조회 |
| B07 | AM5 150만원 | CPU 를 `WHERE m.price <= 150000` 으로 걸러 후보가 없어, 이어 고르는 칸이 전부 빔 | 부품 id 없음 |
| B08 | 인텔 CPU 100만원 | 같은 이유로 전부 빔 | `builds` 조회 |

- 보강 방식의 견적 실패는 두 가지다.
  - **하한 미달 3건**: "정도"·"~"로 준 예산의 아래쪽(규칙 17)을 맞추지 못했다.
  - **빈 칸 3건**: "상한은 WHERE 가 아니라 정렬로"(규칙 15)를 따르지 않았다.
  - 6차에서 본 문제와 같은 유형이다.
- Simple 방식은 견적이라는 업무 개념 자체가 없다.
  - 저장된 견적 테이블(`builds`)을 조회하거나, 부품을 한 행에 가로로 나열해 `module_id` 가 없거나, 카테고리별로 하나만 고르지 않았다.

## 4. 해석

1. **Prompting 효과는 난이도에 따라 다르다.**
   - Level 1·2 에서는 차이가 거의 없다(결과 기준 +5%p, 0).
   - JOIN 경로는 `module_id` 라는 컬럼 이름만으로 충분히 추론되고, 단순 조건은 컬럼 이름이 곧 의미이기 때문이다.
   - 보강 효과는 **Level 3 에 몰려 있다(+28%p)**. 특히 "질문의 말 → 저장값" 변환(해상도·등급·용량 단위·제품 이름)에서 컸다. 4-2 → 5차 개선(값 표기 규칙)이 효과를 낸 것과 같은 지점이다.
2. **보강 정보에도 빈틈이 있고, 틀린 보강 정보는 해가 된다.**
   - 스키마 설명에 없는 업계 표기(24인치 = 23.8, 500GB 급 = 480~512)는 보강 방식도 틀렸다.
   - N14 는 스키마 설명의 예시 자체가 틀려서(`Arc B580` ↔ 실제 `Intel Arc B580`) 보강 방식만 틀렸다.
   - 반대로 Simple 이 맞힌 N06 은 DB 가 대소문자를 구분하지 않아 생긴 우연이었다(3-5절).
   - 정답률만으로 두 방식을 비교하면 이런 차이가 가려진다. 그래서 쿼리 전문을 함께 본다.
3. **견적은 두 방식 모두 약하다(25% / 0%).** 규칙을 프롬프트로 주는 것만으로는 LLM 이 매번 따르지 않는다. 실험 종합 문서에서 말한 고정 SQL 템플릿(규칙을 코드로 강제)이 필요하다는 근거가 하나 더 생겼다.
4. **일반화**:
   - 정답 SQL 질문 54개만 보면 보강 방식은 결과 기준 50/54(92.6%), 사전 등록 기준 45/54(83.3%)다.
   - 고정 세트 5차(97.5%)보다 낮고 목표 95% 에도 못 미친다. 5차 수치에 외운 효과가 일부 있었다는 뜻이다.
   - 다만 7차는 Cerebras·1회 실행이라 조건이 다르다(5장).
5. **응답 속도**: Cerebras 로 바꾼 뒤 생성 평균 0.86초다. Groq 를 쓴 1~6차의 11~16초보다 크게 빨라졌다. 재생성도 0건이었다(6차까지는 2회 이상 재시도가 흔했다).

## 5. 한계

- **방식별 1회 실행**이다(Cerebras 무료 체험 한도). 같은 질문의 실행마다 흔들림은 재지 않았다.
- 6차 이후 **제공사가 바뀌었다**(Groq → Cerebras, 같은 모델). 5·6차와의 차이에는 홀드아웃 효과와 제공사 차이가 섞여 있다.
- Level 3 에 성격이 다른 두 묶음(정답 SQL 14개, 견적 8개)이 함께 있다. 그래서 1장에 세부 표를 따로 두었다.
- 키 컬럼 누락 6건의 재채점은 **결과를 본 뒤 추가한 확인**이다. 사전 등록 기준 수치를 함께 적었다.

## 6. 다음

- 이 세트(홀드아웃)의 결과로는 프롬프트를 고치지 않는다. 고정 세트(4-2) 기준으로 다음을 개선 후보로 둔다. 7차에서 같은 유형이 보였다는 기록으로만 남긴다.
  - 업계 표기 범위(인치급, GB 급)
  - 칩셋 이름 vs 카드 제조사. 스키마 설명의 칩셋 예시(`Arc B580` → `Intel Arc B580`)와 제조사 예시 정정
    — 이것은 실험 결과와 상관없이 설명 자체가 사실과 다른 오류다
  - 규칙 8 준수(`module_id` 포함)
  - 견적의 하한·빈 칸
- 견적은 프롬프트 규칙을 더 늘리기보다 고정 SQL 템플릿 방식을 검토한다.
- 실험 종합 문서(1·4·5장)와 최종 보고서 표에 7차 결과를 반영한다.

## 부록. 한 방식이라도 틀린 질문의 생성 SQL 전문

결과 기준으로 보강·Simple 중 하나라도 정답이 아닌 질문이다. 두 방식 모두 맞은 질문의 SQL 은 실행 보고서(`runs/…/report.md`)의 질문별 상세에 있다.
견적(B01~B08)은 SQL 이 길어 접어 두었다.

### N01 (Level 3) 1440p 모니터 중 165Hz 이상

| 방식 | 판정 | 결과 |
|---|---|---|
| 보강 | 정답 | 42행 = 정답 42행 |
| Simple | 오답 | 0행 / 정답 42행, 정밀도 None 재현율 0.0 |

```sql
-- 정답
SELECT module_id FROM monitors WHERE resolution LIKE '%2560x1440%' AND refresh_rate >= 165

-- 보강
SELECT m.*, mo.screen_size, mo.resolution, mo.panel_type, mo.refresh_rate, mo.aspect_ratio FROM modules m JOIN monitors mo ON mo.module_id = m.module_id WHERE mo.resolution LIKE '%2560x1440%' AND mo.refresh_rate >= 165 ORDER BY m.price ASC

-- Simple
SELECT * FROM monitors WHERE resolution LIKE '%1440p%' AND refresh_rate >= 165
```

### N02 (Level 3) FHD 24인치 모니터

| 방식 | 판정 | 결과 |
|---|---|---|
| 보강 | 오답 | 19행 / 정답 25행, 정밀도 1.0 재현율 0.76 |
| Simple | 오답 | 19행 / 정답 25행, 정밀도 1.0 재현율 0.76 |

```sql
-- 정답
SELECT module_id FROM monitors WHERE resolution LIKE '%1920x1080%' AND screen_size >= 23.8 AND screen_size < 25

-- 보강
SELECT m.*, mo.*
FROM modules m
JOIN monitors mo ON mo.module_id = m.module_id
WHERE mo.screen_size = 24
  AND mo.resolution LIKE '%1920x1080%'
ORDER BY m.price ASC

-- Simple
SELECT * FROM monitors WHERE screen_size = 24 AND (resolution LIKE '%FHD%' OR resolution = '1920x1080')
```

### N07 (Level 3) 1200W 이상 파워 중 골드 등급 이상

| 방식 | 판정 | 결과 |
|---|---|---|
| 보강 | 정답(키 컬럼 없음) | 20행, 결과 행은 정답과 같음 (재실행 확인) |
| Simple | 오답 | 0행 / 정답 20행, 정밀도 None 재현율 0.0 |

```sql
-- 정답
SELECT module_id FROM power WHERE rated_power >= 1200 AND certification IN ('80PLUS GOLD','80PLUS PLATINUM','80PLUS TITANIUM')

-- 보강
SELECT m.name, p.rated_power, p.certification, m.price FROM modules m JOIN power p ON p.module_id = m.module_id WHERE p.rated_power >= 1200 AND p.certification IN ('80PLUS GOLD', '80PLUS PLATINUM', '80PLUS TITANIUM') ORDER BY m.price ASC

-- Simple
SELECT p.module_id, m.name, m.brand, p.rated_power, p.certification, m.price
FROM power p
JOIN modules m ON p.module_id = m.module_id
WHERE p.rated_power >= 1200
  AND p.certification IN ('Gold', 'Platinum', 'Titanium')
```

### N10 (Level 3) 1TB M.2 SSD 중 쓰기 5000 이상

| 방식 | 판정 | 결과 |
|---|---|---|
| 보강 | 정답 | 26행 = 정답 26행 |
| Simple | 오답 | 0행 / 정답 26행, 정밀도 None 재현율 0.0 |

```sql
-- 정답
SELECT module_id FROM ssds WHERE capacity BETWEEN 960 AND 1024 AND form_factor = 'M.2 2280' AND write_speed >= 5000

-- 보강
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url FROM modules m JOIN ssds s ON s.module_id = m.module_id WHERE s.form_factor = 'M.2 2280' AND s.capacity BETWEEN 960 AND 1024 AND s.write_speed >= 5000

-- Simple
SELECT m.module_id, m.name, m.brand, m.price, s.capacity, s.form_factor, s.read_speed, s.write_speed
FROM ssds s
JOIN modules m ON s.module_id = m.module_id
WHERE s.capacity = 1024 AND s.form_factor = 'M.2' AND s.write_speed >= 5000
```

### N11 (Level 3) 500GB SSD 전부

| 방식 | 판정 | 결과 |
|---|---|---|
| 보강 | 오답 | 18행 / 정답 30행, 정밀도 1.0 재현율 0.6 |
| Simple | 오답 | 18행 / 정답 30행, 정밀도 1.0 재현율 0.6 |

```sql
-- 정답
SELECT module_id FROM ssds WHERE capacity BETWEEN 480 AND 512

-- 보강
SELECT m.*, s.* FROM modules m JOIN ssds s ON s.module_id = m.module_id WHERE s.capacity = 500

-- Simple
SELECT m.module_id, m.name, m.brand, m.price, s.form_factor, s.capacity, s.read_speed, s.write_speed
FROM modules m
JOIN ssds s ON m.module_id = s.module_id
WHERE s.capacity = 500
```

### N13 (Level 3) 라데온 RX 7600 그래픽카드 보여줘

| 방식 | 판정 | 결과 |
|---|---|---|
| 보강 | 오답 | 11행 / 정답 6행, 정밀도 0.545 재현율 1.0 |
| Simple | 오답 | 0행 / 정답 6행, 정밀도 None 재현율 0.0 |

```sql
-- 정답
SELECT module_id FROM graphic_cards WHERE chipset = 'Radeon RX 7600'

-- 보강
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, g.chipset, g.memory_type, g.memory_capacity, g.length_mm, g.recommended_power, g.uses_16pin, g.pcie_8pin_count, g.ports FROM modules m JOIN graphic_cards g ON g.module_id = m.module_id WHERE g.chipset LIKE '%RX 7600%'

-- Simple
SELECT m.module_id, m.name, m.brand, m.price, m.performance_score, m.image_url,
       g.chipset, g.memory_type, g.memory_capacity, g.length_mm,
       g.recommended_power, g.uses_16pin, g.pcie_8pin_count, g.ports
FROM modules m
JOIN graphic_cards g ON m.module_id = g.module_id
WHERE m.name LIKE '%RX 7600%' AND m.brand = 'Radeon'
```

### N14 (Level 3) 인텔 Arc 그래픽카드 전부

| 방식 | 판정 | 결과 |
|---|---|---|
| 보강 | 오답 | 0행 / 정답 12행, 정밀도 None 재현율 0.0 |
| Simple | 정답 | 12행 = 정답 12행 |

```sql
-- 정답
SELECT module_id FROM graphic_cards WHERE chipset LIKE 'Intel Arc%'

-- 보강
SELECT m.*
FROM modules m
JOIN graphic_cards g ON g.module_id = m.module_id
WHERE g.chipset LIKE 'Arc%'
  AND m.brand = 'Intel'

-- Simple
SELECT g.*, m.name, m.brand, m.price, m.performance_score, m.image_url
FROM graphic_cards AS g
JOIN modules AS m ON g.module_id = m.module_id
WHERE LOWER(g.chipset) LIKE '%intel arc%'
```

### N33 (Level 1) 5400RPM HDD 중 4TB 이상

| 방식 | 판정 | 결과 |
|---|---|---|
| 보강 | 정답 | 19행 = 정답 19행 |
| Simple | 오답 | 0행 / 정답 19행, 정밀도 None 재현율 0.0 |

```sql
-- 정답
SELECT module_id FROM hdds WHERE rpm = 5400 AND capacity >= 4

-- 보강
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, h.interface_type, h.capacity, h.rpm, h.buffer_memory FROM modules m JOIN hdds h ON h.module_id = m.module_id WHERE h.rpm = 5400 AND h.capacity >= 4 ORDER BY m.price ASC

-- Simple
SELECT m.module_id, m.name, m.brand, h.capacity, h.rpm
FROM hdds h
JOIN modules m ON h.module_id = m.module_id
WHERE h.rpm = 5400 AND h.capacity >= 4096
```

### N35 (Level 3) i5-13600K랑 같이 쓸 수 있는 메인보드

| 방식 | 판정 | 결과 |
|---|---|---|
| 보강 | 정답(키 컬럼 없음) | 74행, 결과 행은 정답과 같음 (재실행 확인) |
| Simple | 오답 | 0행 / 정답 74행, 정밀도 None 재현율 0.0 |

```sql
-- 정답
SELECT DISTINCT v.board_id FROM v_cpu_board_compat v JOIN modules m ON m.module_id = v.cpu_id WHERE m.name LIKE '%i5-13600K'

-- 보강
SELECT m.name, m.brand, m.price, mb.chipset, mb.form_factor
FROM v_cpu_board_compat v
JOIN main_boards mb ON mb.module_id = v.board_id
JOIN modules m ON m.module_id = v.board_id
WHERE v.cpu_id = (
    SELECT mc.module_id
    FROM modules mc
    JOIN cpus c ON c.module_id = mc.module_id
    WHERE mc.name LIKE '%i5-13600K%'
    LIMIT 1
)
ORDER BY m.price ASC

-- Simple
SELECT mb.module_id,
       mb.socket,
       mb.form_factor,
       mb.memory_spec,
       mb.memory_slots,
       mb.max_memory_gb,
       mb.has_video_output,
       mb.chipset,
       m.name AS board_name,
       m.brand AS board_brand,
       m.price AS board_price,
       m.image_url
FROM v_cpu_board_compat v
JOIN modules m ON v.board_id = m.module_id
JOIN main_boards mb ON mb.module_id = m.module_id
WHERE v.cpu_id = (
    SELECT c.module_id
    FROM modules c
    JOIN cpus cp ON cp.module_id = c.module_id
    WHERE c.name = 'i5-13600K'
    LIMIT 1
)
```

### N36 (Level 3) RTX 5090에 쓸 수 있는 파워

| 방식 | 판정 | 결과 |
|---|---|---|
| 보강 | 정답(키 컬럼 없음) | 47행, 결과 행은 정답과 같음 (재실행 확인) |
| Simple | 오답 | 0행 / 정답 47행, 정밀도 None 재현율 0.0 |

```sql
-- 정답
SELECT DISTINCT v.power_id FROM v_gpu_power_compat v JOIN graphic_cards g ON g.module_id = v.gpu_id WHERE g.chipset = 'GeForce RTX 5090'

-- 보강
SELECT m.name, m.price, p.rated_power, p.certification, p.has_16pin, p.pcie_8pin_count
FROM power p
JOIN modules m ON m.module_id = p.module_id
WHERE p.module_id IN (
    SELECT v.power_id
    FROM v_gpu_power_compat v
    JOIN graphic_cards g ON g.module_id = v.gpu_id
    WHERE g.chipset = 'GeForce RTX 5090'
    GROUP BY v.power_id
    HAVING COUNT(*) = (SELECT COUNT(*) FROM graphic_cards WHERE chipset = 'GeForce RTX 5090')
)
ORDER BY m.price ASC

-- Simple
SELECT p.module_id, p.rated_power, p.has_16pin, p.pcie_8pin_count, p.certification, p.form_factor
FROM modules m
JOIN graphic_cards g ON m.module_id = g.module_id
JOIN v_gpu_power_compat v ON g.module_id = v.gpu_id
JOIN power p ON v.power_id = p.module_id
WHERE m.name = 'RTX 5090'
```

### B01 (Level 3) 120만원으로 배그 돌릴 컴퓨터 맞춰줘

| 방식 | 판정 | 결과 |
|---|---|---|
| 보강 | 오답 | 견적: 합계 1,229,000 ≤ 1,200,000 |
| Simple | 오답 | 견적: 부품 module_id 있음 |

<details><summary>생성 SQL 펼치기</summary>

```sql
-- 보강
WITH
cpu AS (
    SELECT c.module_id
    FROM cpus c
    JOIN modules m ON m.module_id = c.module_id
    WHERE c.cores >= 4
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
    ORDER BY (m.price <= 150000) DESC,
             CASE WHEN m.price <= 150000 THEN m.performance_score END DESC,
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
    ORDER BY (m.price <= 200000) DESC,
             CASE WHEN m.price <= 200000 THEN m.performance_score END DESC,
             m.price ASC
    LIMIT 1
),
gpu AS (
    SELECT g.module_id
    FROM graphic_cards g
    JOIN modules m ON m.module_id = g.module_id
    WHERE g.memory_capacity >= 3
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
    WHERE s.capacity >= 500
    ORDER BY (m.price <= 200000) DESC,
             CASE WHEN m.price <= 200000 THEN m.performance_score END DESC,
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

-- Simple
SELECT b.build_id,
       b.title,
       SUM(m.price) AS total_price,
       SUM(CASE WHEN m_cpu.module_id IS NOT NULL THEN m_cpu.performance_score ELSE 0 END) AS cpu_perf,
       SUM(CASE WHEN m_gpu.module_id IS NOT NULL THEN m_gpu.performance_score ELSE 0 END) AS gpu_perf
FROM builds b
JOIN modules m_cpu ON b.cpu_id = m_cpu.module_id
JOIN modules m_board ON b.board_id = m_board.module_id
JOIN modules m_ram ON b.ram_id = m_ram.module_id
JOIN modules m_gpu ON b.gpu_id = m_gpu.module_id
JOIN modules m_power ON b.power_id = m_power.module_id
JOIN build_storages bs ON b.build_id = bs.build_id
JOIN modules m_storage ON bs.module_id = m_storage.module_id
JOIN modules m ON m.module_id IN (m_cpu.module_id, m_board.module_id, m_ram.module_id, m_gpu.module_id, m_power.module_id, m_storage.module_id)
WHERE m_cpu.performance_score >= 70
  AND m_gpu.performance_score >= 70
GROUP BY b.build_id, b.title
HAVING total_price <= 1200000
```

</details>

### B02 (Level 3) 70만원 이하 사무용 PC 견적, 그래픽카드 없이

| 방식 | 판정 | 결과 |
|---|---|---|
| 보강 | 정답 | 칸·호환·예산 통과 |
| Simple | 오답 | 견적: 부품 module_id 있음 |

<details><summary>생성 SQL 펼치기</summary>

```sql
-- 보강
WITH
  cpu AS (
    SELECT c.module_id
    FROM cpus c
    JOIN modules m ON m.module_id = c.module_id
    WHERE c.has_graphics = 1
      AND m.price <= 180000
    ORDER BY (m.price <= 180000) DESC,
             CASE WHEN m.price <= 180000 THEN m.performance_score END DESC,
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
      AND m.price <= 130000
    ORDER BY (m.price <= 130000) DESC,
             CASE WHEN m.price <= 130000 THEN m.performance_score END DESC,
             m.price ASC
    LIMIT 1
  ),
  ram AS (
    SELECT v.ram_id AS module_id
    FROM v_ram_board_compat v
    JOIN board ON board.module_id = v.board_id
    JOIN rams r ON r.module_id = v.ram_id
    JOIN modules m ON m.module_id = v.ram_id
    WHERE r.capacity >= 8
      AND r.package_count >= 1
      AND m.price <= 130000
    ORDER BY (m.price <= 130000) DESC,
             CASE WHEN m.price <= 130000 THEN m.performance_score END DESC,
             m.price ASC
    LIMIT 1
  ),
  psu AS (
    SELECT p.module_id
    FROM power p
    JOIN modules m ON m.module_id = p.module_id
    WHERE m.price <= 130000
    ORDER BY (m.price <= 130000) DESC,
             CASE WHEN m.price <= 130000 THEN m.performance_score END DESC,
             m.price ASC
    LIMIT 1
  ),
  ssd AS (
    SELECT s.module_id
    FROM ssds s
    JOIN modules m ON m.module_id = s.module_id
    WHERE s.capacity >= 256
      AND m.price <= 130000
    ORDER BY (m.price <= 130000) DESC,
             CASE WHEN m.price <= 130000 THEN m.performance_score END DESC,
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

-- Simple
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

### B03 (Level 3) 250만원 정도로 영상편집용 컴퓨터 맞춰줘

| 방식 | 판정 | 결과 |
|---|---|---|
| 보강 | 오답 | 견적: 합계 1,693,000 ≥ 2,250,000 |
| Simple | 오답 | 견적: MAINBOARD 칸 있음; 견적: POWER 칸 있음; 견적: GPU 칸 있음; 견적: 합계 36,327,000 ≤ 2,750,000 |

<details><summary>생성 SQL 펼치기</summary>

```sql
-- 보강
WITH
cpu AS (
    SELECT c.module_id
    FROM cpus c
    JOIN modules m ON m.module_id = c.module_id
    WHERE c.cores >= 8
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
    WHERE r.capacity >= 32
    ORDER BY (m.price <= 300000) DESC,
             CASE WHEN m.price <= 300000 THEN m.performance_score END DESC,
             m.price ASC
    LIMIT 1
),
gpu AS (
    SELECT g.module_id
    FROM graphic_cards g
    JOIN modules m ON m.module_id = g.module_id
    WHERE g.memory_capacity >= 8
    ORDER BY (m.price <= 800000) DESC,
             CASE WHEN m.price <= 800000 THEN m.performance_score END DESC,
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
    WHERE s.capacity >= 1000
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

-- Simple
SELECT m.module_id, m.name, m.brand, m.price, m.performance_score, c.category_name
FROM modules m
JOIN categories c ON m.category_id = c.category_id
WHERE m.price <= 2500000
  AND c.category_name IN ('CPU', 'GPU', 'RAM', 'SSD', 'HDD')
ORDER BY m.performance_score DESC
```

</details>

### B04 (Level 3) 발로란트 용도로 컴퓨터 견적 맞춰줘.

| 방식 | 판정 | 결과 |
|---|---|---|
| 보강 | 정답 | 칸·호환·예산 통과 |
| Simple | 오답 | 견적: MAINBOARD 칸 있음; 견적: SSD 칸 있음; 견적: POWER 칸 있음 |

<details><summary>생성 SQL 펼치기</summary>

```sql
-- 보강
WITH cpu AS (
    SELECT c.module_id
    FROM cpus c
    JOIN modules m ON m.module_id = c.module_id
    WHERE c.cores >= 2
    ORDER BY m.price ASC, m.performance_score DESC
    LIMIT 1
),
board AS (
    SELECT v.board_id AS module_id
    FROM v_cpu_board_compat v
    JOIN cpu ON cpu.module_id = v.cpu_id
    JOIN modules m ON m.module_id = v.board_id
    ORDER BY m.price ASC, m.performance_score DESC
    LIMIT 1
),
ram AS (
    SELECT v.ram_id AS module_id
    FROM v_ram_board_compat v
    JOIN board ON board.module_id = v.board_id
    JOIN rams r ON r.module_id = v.ram_id
    JOIN modules m ON m.module_id = v.ram_id
    WHERE r.capacity >= 4
    ORDER BY m.price ASC, m.performance_score DESC
    LIMIT 1
),
gpu AS (
    SELECT g.module_id
    FROM graphic_cards g
    JOIN modules m ON m.module_id = g.module_id
    WHERE g.memory_capacity >= 1
    ORDER BY m.price ASC, m.performance_score DESC
    LIMIT 1
),
psu AS (
    SELECT v.power_id AS module_id
    FROM v_gpu_power_compat v
    JOIN gpu ON gpu.module_id = v.gpu_id
    JOIN modules m ON m.module_id = v.power_id
    ORDER BY m.price ASC, m.performance_score DESC
    LIMIT 1
),
ssd AS (
    SELECT s.module_id
    FROM ssds s
    JOIN modules m ON m.module_id = s.module_id
    ORDER BY m.price ASC, m.performance_score DESC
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

-- Simple
SELECT component_type, module_id, name, brand, price, performance_score
FROM (
  SELECT 'CPU' AS component_type, m.module_id, m.name, m.brand, m.price, m.performance_score,
         ROW_NUMBER() OVER (ORDER BY m.performance_score DESC, m.price ASC) AS rn
  FROM modules m
  JOIN categories c ON m.category_id = c.category_id
  WHERE c.category_name = 'CPU'
  UNION ALL
  SELECT 'GPU', m.module_id, m.name, m.brand, m.price, m.performance_score,
         ROW_NUMBER() OVER (ORDER BY m.performance_score DESC, m.price ASC) AS rn
  FROM modules m
  JOIN categories c ON m.category_id = c.category_id
  WHERE c.category_name = 'GPU'
  UNION ALL
  SELECT 'RAM', m.module_id, m.name, m.brand, m.price, m.performance_score,
         ROW_NUMBER() OVER (ORDER BY m.performance_score DESC, m.price ASC) AS rn
  FROM modules m
  JOIN categories c ON m.category_id = c.category_id
  WHERE c.category_name = 'RAM'
  UNION ALL
  SELECT 'Motherboard', m.module_id, m.name, m.brand, m.price, m.performance_score,
         ROW_NUMBER() OVER (ORDER BY m.performance_score DESC, m.price ASC) AS rn
  FROM modules m
  JOIN categories c ON m.category_id = c.category_id
  WHERE c.category_name = 'Motherboard'
  UNION ALL
  SELECT 'Power Supply', m.module_id, m.name, m.brand, m.price, m.performance_score,
         ROW_NUMBER() OVER (ORDER BY m.performance_score DESC, m.price ASC) AS rn
  FROM modules m
  JOIN categories c ON m.category_id = c.category_id
  WHERE c.category_name = 'Power Supply'
) AS sub
WHERE rn = 1
```

</details>

### B05 (Level 3) 200만원~300만원 예산으로 컴퓨터 견적 맞춰줘.

| 방식 | 판정 | 결과 |
|---|---|---|
| 보강 | 오답 | 견적: 합계 1,853,000 ≥ 2,000,000 |
| Simple | 거절·실패 | NL2SQL_EXECUTION_FAILED |

<details><summary>생성 SQL 펼치기</summary>

```sql
-- 보강
WITH
cpu AS (
    SELECT c.module_id
    FROM cpus c
    JOIN modules m ON m.module_id = c.module_id
    ORDER BY (m.price <= 600000) DESC,
             CASE WHEN m.price <= 600000 THEN m.performance_score END DESC,
             m.price ASC
    LIMIT 1
),
board AS (
    SELECT v.board_id AS module_id
    FROM v_cpu_board_compat v
    JOIN cpu ON cpu.module_id = v.cpu_id
    JOIN modules m ON m.module_id = v.board_id
    ORDER BY (m.price <= 300000) DESC,
             CASE WHEN m.price <= 300000 THEN m.performance_score END DESC,
             m.price ASC
    LIMIT 1
),
ram AS (
    SELECT v.ram_id AS module_id
    FROM v_ram_board_compat v
    JOIN board ON board.module_id = v.board_id
    JOIN modules m ON m.module_id = v.ram_id
    ORDER BY (m.price <= 250000) DESC,
             CASE WHEN m.price <= 250000 THEN m.performance_score END DESC,
             m.price ASC
    LIMIT 1
),
gpu AS (
    SELECT g.module_id
    FROM graphic_cards g
    JOIN modules m ON m.module_id = g.module_id
    ORDER BY (m.price <= 900000) DESC,
             CASE WHEN m.price <= 900000 THEN m.performance_score END DESC,
             m.price ASC
    LIMIT 1
),
psu AS (
    SELECT v.power_id AS module_id
    FROM v_gpu_power_compat v
    JOIN gpu ON gpu.module_id = v.gpu_id
    JOIN modules m ON m.module_id = v.power_id
    ORDER BY (m.price <= 250000) DESC,
             CASE WHEN m.price <= 250000 THEN m.performance_score END DESC,
             m.price ASC
    LIMIT 1
),
ssd AS (
    SELECT s.module_id
    FROM ssds s
    JOIN modules m ON m.module_id = s.module_id
    ORDER BY (m.price <= 200000) DESC,
             CASE WHEN m.price <= 200000 THEN m.performance_score END DESC,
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

-- Simple
SELECT
    m_cpu.module_id AS cpu_id,
    m_board.module_id AS board_id,
    m_ram.module_id AS ram_id,
    m_gpu.module_id AS gpu_id,
    m_power.module_id AS power_id,
    m_storage.module_id AS storage_id,
    (m_cpu.price + m_board.price + m_ram.price + m_gpu.price + m_power.price + m_storage.price) AS total_price,
    (m_cpu.performance_score + m_board.performance_score + m_ram.performance_score + m_gpu.performance_score + m_power.performance_score + m_storage.performance_score) AS total_performance
FROM modules AS m_cpu
JOIN cpus ON cpus.module_id = m_cpu.module_id
JOIN modules AS m_board ON 1=1
JOIN main_boards ON main_boards.module_id = m_board.module_id
JOIN modules AS m_ram ON 1=1
JOIN rams ON rams.module_id = m_ram.module_id
JOIN modules AS m_gpu ON 1=1
JOIN graphic_cards ON graphic_cards.module_id = m_gpu.module_id
JOIN modules AS m_power ON 1=1
JOIN power ON power.module_id = m_power.module_id
JOIN modules AS m_storage ON 1=1
JOIN ssds ON ssds.module_id = m_storage.module_id
-- Compatibility constraints
JOIN v_cpu_board_compat vcb ON vcb.cpu_id = m_cpu.module_id AND vcb.board_id = m_board.module_id
JOIN v_cpu_ram_compat vcr ON vcr.cpu_id = m_cpu.module_id AND vcr.ram_id = m_ram.module_id
JOIN v_ram_board_compat vrb ON vrb.ram_id = m_ram.module_id AND vrb.board_id = m_board.module_id
JOIN v_gpu_power_compat vgp ON vgp.gpu_id = m_gpu.module_id AND vgp.power_id = m_power.module_id
WHERE (m_cpu.price + m_board.price + m_ram.price + m_gpu.price + m_power.price + m_storage.price) BETWEEN 2000000 AND 3000000
ORDER BY total_performance DESC
LIMIT 20
```

</details>

### B06 (Level 3) 60만원으로 최대한 좋은 게임용 컴퓨터

| 방식 | 판정 | 결과 |
|---|---|---|
| 보강 | 오답 | 견적: POWER 칸 있음; 견적: GPU 칸 있음 |
| Simple | 오답 | 견적: 부품 module_id 있음 |

<details><summary>생성 SQL 펼치기</summary>

```sql
-- 보강
WITH
  cpu_sub AS (
    SELECT m.*
    FROM modules m
    JOIN categories cat ON cat.category_id = m.category_id
    WHERE cat.category_name = 'CPU'
      AND (m.price <= 100000)
    ORDER BY (m.price <= 100000) DESC,
             CASE WHEN m.price <= 100000 THEN m.performance_score END DESC,
             m.price ASC
    LIMIT 1
  ),
  mainboard_sub AS (
    SELECT m.*
    FROM modules m
    JOIN categories cat ON cat.category_id = m.category_id
    JOIN v_cpu_board_compat v ON v.board_id = m.module_id
    WHERE cat.category_name = 'MAINBOARD'
      AND v.cpu_id = (SELECT module_id FROM cpu_sub)
      AND (m.price <= 100000)
    ORDER BY (m.price <= 100000) DESC,
             CASE WHEN m.price <= 100000 THEN m.performance_score END DESC,
             m.price ASC
    LIMIT 1
  ),
  ram_sub AS (
    SELECT m.*
    FROM modules m
    JOIN categories cat ON cat.category_id = m.category_id
    JOIN v_ram_board_compat v ON v.ram_id = m.module_id
    WHERE cat.category_name = 'RAM'
      AND v.board_id = (SELECT module_id FROM mainboard_sub)
      AND (m.price <= 80000)
    ORDER BY (m.price <= 80000) DESC,
             CASE WHEN m.price <= 80000 THEN m.performance_score END DESC,
             m.price ASC
    LIMIT 1
  ),
  ssd_sub AS (
    SELECT m.*
    FROM modules m
    JOIN categories cat ON cat.category_id = m.category_id
    WHERE cat.category_name = 'SSD'
      AND (m.price <= 80000)
    ORDER BY (m.price <= 80000) DESC,
             CASE WHEN m.price <= 80000 THEN m.performance_score END DESC,
             m.price ASC
    LIMIT 1
  ),
  gpu_sub AS (
    SELECT m.*
    FROM modules m
    JOIN categories cat ON cat.category_id = m.category_id
    WHERE cat.category_name = 'GPU'
      AND (m.price <= 160000)
    ORDER BY (m.price <= 160000) DESC,
             CASE WHEN m.price <= 160000 THEN m.performance_score END DESC,
             m.price ASC
    LIMIT 1
  ),
  power_sub AS (
    SELECT m.*
    FROM modules m
    JOIN categories cat ON cat.category_id = m.category_id
    JOIN v_gpu_power_compat v ON v.power_id = m.module_id
    WHERE cat.category_name = 'POWER'
      AND v.gpu_id = (SELECT module_id FROM gpu_sub)
      AND (m.price <= 80000)
    ORDER BY (m.price <= 80000) DESC,
             CASE WHEN m.price <= 80000 THEN m.performance_score END DESC,
             m.price ASC
    LIMIT 1
  )
SELECT part,
       module_id,
       category_id,
       name,
       brand,
       price,
       performance_score,
       image_url,
       SUM(price) OVER () AS total_price
FROM (
  SELECT 'CPU' AS part, module_id, category_id, name, brand, price, performance_score, image_url FROM cpu_sub
  UNION ALL
  SELECT 'MAINBOARD', module_id, category_id, name, brand, price, performance_score, image_url FROM mainboard_sub
  UNION ALL
  SELECT 'RAM', module_id, category_id, name, brand, price, performance_score, image_url FROM ram_sub
  UNION ALL
  SELECT 'SSD', module_id, category_id, name, brand, price, performance_score, image_url FROM ssd_sub
  UNION ALL
  SELECT 'POWER', module_id, category_id, name, brand, price, performance_score, image_url FROM power_sub
  UNION ALL
  SELECT 'GPU', module_id, category_id, name, brand, price, performance_score, image_url FROM gpu_sub
) t

-- Simple
SELECT b.build_id,
       b.title,
       (
         SELECT price FROM modules WHERE module_id = b.cpu_id
       ) +
       (
         SELECT price FROM modules WHERE module_id = b.board_id
       ) +
       (
         SELECT price FROM modules WHERE module_id = b.ram_id
       ) * b.ram_quantity +
       (
         SELECT price FROM modules WHERE module_id = b.gpu_id
       ) +
       (
         SELECT price FROM modules WHERE module_id = b.power_id
       ) AS total_price,
       (
         SELECT performance_score FROM modules WHERE module_id = b.cpu_id
       ) +
       (
         SELECT performance_score FROM modules WHERE module_id = b.board_id
       ) +
       (
         SELECT performance_score FROM modules WHERE module_id = b.ram_id
       ) * b.ram_quantity +
       (
         SELECT performance_score FROM modules WHERE module_id = b.gpu_id
       ) +
       (
         SELECT performance_score FROM modules WHERE module_id = b.power_id
       ) AS total_performance_score
FROM builds b
WHERE (
        SELECT price FROM modules WHERE module_id = b.cpu_id
      ) +
      (
        SELECT price FROM modules WHERE module_id = b.board_id
      ) +
      (
        SELECT price FROM modules WHERE module_id = b.ram_id
      ) * b.ram_quantity +
      (
        SELECT price FROM modules WHERE module_id = b.gpu_id
      ) +
      (
        SELECT price FROM modules WHERE module_id = b.power_id
      ) <= 600000
ORDER BY total_performance_score DESC
LIMIT 5
```

</details>

### B07 (Level 3) AM5 기반으로 150만원 견적 짜줘

| 방식 | 판정 | 결과 |
|---|---|---|
| 보강 | 오답 | 견적: CPU 칸 있음; 견적: MAINBOARD 칸 있음; 견적: RAM 칸 있음; 견적: POWER 칸 있음; 견적: GPU 칸 있음 |
| Simple | 오답 | 견적: 부품 module_id 있음 |

<details><summary>생성 SQL 펼치기</summary>

```sql
-- 보강
WITH cpu AS (
    SELECT c.module_id
    FROM cpus c
    JOIN modules m ON m.module_id = c.module_id
    WHERE c.socket = 'AM5' AND m.price <= 150000
    ORDER BY m.performance_score DESC, m.price ASC
    LIMIT 1
),
board AS (
    SELECT v.board_id AS module_id
    FROM v_cpu_board_compat v
    JOIN cpu ON cpu.module_id = v.cpu_id
    JOIN modules m ON m.module_id = v.board_id
    LEFT JOIN v_cpu_board_warnings w ON w.cpu_id = v.cpu_id AND w.board_id = v.board_id
    WHERE m.price <= 150000
    ORDER BY w.warning_code IS NOT NULL, m.price ASC
    LIMIT 1
),
ram AS (
    SELECT v.ram_id AS module_id
    FROM v_ram_board_compat v
    JOIN board ON board.module_id = v.board_id
    JOIN rams r ON r.module_id = v.ram_id
    JOIN modules m ON m.module_id = v.ram_id
    WHERE m.price <= 150000
    ORDER BY m.performance_score DESC, m.price ASC
    LIMIT 1
),
gpu AS (
    SELECT g.module_id
    FROM graphic_cards g
    JOIN modules m ON m.module_id = g.module_id
    WHERE m.price <= 150000
    ORDER BY m.performance_score DESC, m.price ASC
    LIMIT 1
),
psu AS (
    SELECT v.power_id AS module_id
    FROM v_gpu_power_compat v
    JOIN gpu ON gpu.module_id = v.gpu_id
    JOIN modules m ON m.module_id = v.power_id
    WHERE m.price <= 150000
    ORDER BY m.performance_score DESC, m.price ASC
    LIMIT 1
),
ssd AS (
    SELECT s.module_id
    FROM ssds s
    JOIN modules m ON m.module_id = s.module_id
    WHERE m.price <= 150000
    ORDER BY m.performance_score DESC, m.price ASC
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

-- Simple
SELECT
    cpu.module_id AS cpu_id,
    mb.module_id AS board_id,
    ram.module_id AS ram_id,
    gpu.module_id AS gpu_id,
    pw.module_id AS power_id,
    ssd.module_id AS storage_id,
    (cpu.price + mb.price + ram.price + gpu.price + pw.price + ssd.price) AS total_price
FROM modules AS cpu
JOIN categories AS cat_cpu ON cpu.category_id = cat_cpu.category_id AND cat_cpu.category_name = 'CPU'
JOIN cpus ON cpu.module_id = cpus.module_id
JOIN categories AS cat_mb ON cat_mb.category_name = 'Main Board'
JOIN modules AS mb ON mb.category_id = cat_mb.category_id
JOIN main_boards ON mb.module_id = main_boards.module_id
JOIN categories AS cat_ram ON cat_ram.category_name = 'RAM'
JOIN modules AS ram ON ram.category_id = cat_ram.category_id
JOIN rams ON ram.module_id = rams.module_id
JOIN categories AS cat_gpu ON cat_gpu.category_name = 'Graphic Card'
JOIN modules AS gpu ON gpu.category_id = cat_gpu.category_id
JOIN graphic_cards ON gpu.module_id = graphic_cards.module_id
JOIN categories AS cat_pw ON cat_pw.category_name = 'Power'
JOIN modules AS pw ON pw.category_id = cat_pw.category_id
JOIN power ON pw.module_id = power.module_id
JOIN categories AS cat_ssd ON cat_ssd.category_name = 'SSD'
JOIN modules AS ssd ON ssd.category_id = cat_ssd.category_id
JOIN ssds ON ssd.module_id = ssds.module_id
WHERE cpus.socket = 'AM5'
  AND main_boards.socket = 'AM5'
  AND (cpu.price + mb.price + ram.price + gpu.price + pw.price + ssd.price) <= 1500000
  AND EXISTS (SELECT 1 FROM v_cpu_board_compat vcb WHERE vcb.cpu_id = cpu.module_id AND vcb.board_id = mb.module_id)
  AND EXISTS (SELECT 1 FROM v_cpu_ram_compat vcr WHERE vcr.cpu_id = cpu.module_id AND vcr.ram_id = ram.module_id)
  AND EXISTS (SELECT 1 FROM v_gpu_power_compat vgp WHERE vgp.gpu_id = gpu.module_id AND vgp.power_id = pw.module_id)
  AND EXISTS (SELECT 1 FROM v_ram_board_compat vrb WHERE vrb.ram_id = ram.module_id AND vrb.board_id = mb.module_id)
LIMIT 10
```

</details>

### B08 (Level 3) 인텔 CPU로 100만원 컴퓨터 맞춰줘

| 방식 | 판정 | 결과 |
|---|---|---|
| 보강 | 오답 | 견적: CPU 칸 있음; 견적: MAINBOARD 칸 있음; 견적: RAM 칸 있음; 견적: POWER 칸 있음; 견적: GPU 칸 있음 |
| Simple | 오답 | 견적: 부품 module_id 있음 |

<details><summary>생성 SQL 펼치기</summary>

```sql
-- 보강
WITH cpu AS (
  SELECT c.module_id
  FROM cpus c
  JOIN modules m ON m.module_id = c.module_id
  WHERE m.brand = 'Intel'
    AND (m.price <= 250000)
  ORDER BY (m.price <= 250000) DESC,
           CASE WHEN m.price <= 250000 THEN m.performance_score END DESC,
           m.price ASC
  LIMIT 1
),
board AS (
  SELECT v.board_id AS module_id
  FROM v_cpu_board_compat v
  JOIN cpu ON cpu.module_id = v.cpu_id
  JOIN modules m ON m.module_id = v.board_id
  WHERE m.price <= 150000
  ORDER BY (m.price <= 150000) DESC,
           CASE WHEN m.price <= 150000 THEN m.performance_score END DESC,
           m.price ASC
  LIMIT 1
),
ram AS (
  SELECT v.ram_id AS module_id
  FROM v_ram_board_compat v
  JOIN board ON board.module_id = v.board_id
  JOIN modules m ON m.module_id = v.ram_id
  WHERE m.price <= 150000
  ORDER BY (m.price <= 150000) DESC,
           CASE WHEN m.price <= 150000 THEN m.performance_score END DESC,
           m.price ASC
  LIMIT 1
),
gpu AS (
  SELECT g.module_id
  FROM graphic_cards g
  JOIN modules m ON m.module_id = g.module_id
  WHERE m.price <= 250000
  ORDER BY (m.price <= 250000) DESC,
           CASE WHEN m.price <= 250000 THEN m.performance_score END DESC,
           m.price ASC
  LIMIT 1
),
psu AS (
  SELECT v.power_id AS module_id
  FROM v_gpu_power_compat v
  JOIN gpu ON gpu.module_id = v.gpu_id
  JOIN modules m ON m.module_id = v.power_id
  WHERE m.price <= 100000
  ORDER BY (m.price <= 100000) DESC,
           CASE WHEN m.price <= 100000 THEN m.performance_score END DESC,
           m.price ASC
  LIMIT 1
),
ssd AS (
  SELECT s.module_id
  FROM ssds s
  JOIN modules m ON m.module_id = s.module_id
  WHERE m.price <= 100000
  ORDER BY (m.price <= 100000) DESC,
           CASE WHEN m.price <= 100000 THEN m.performance_score END DESC,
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

-- Simple
SELECT sub.build_id, sub.title, sub.total_price
FROM (
  SELECT b.build_id,
         b.title,
         (cpu_mod.price
          + board_mod.price
          + ram_mod.price * b.ram_quantity
          + gpu_mod.price
          + power_mod.price
          + IFNULL(st.storage_price, 0)) AS total_price
  FROM builds b
  JOIN modules cpu_mod ON b.cpu_id = cpu_mod.module_id
  JOIN modules board_mod ON b.board_id = board_mod.module_id
  JOIN modules ram_mod ON b.ram_id = ram_mod.module_id
  JOIN modules gpu_mod ON b.gpu_id = gpu_mod.module_id
  JOIN modules power_mod ON b.power_id = power_mod.module_id
  LEFT JOIN (
    SELECT bs.build_id,
           SUM(m.price * bs.quantity) AS storage_price
    FROM build_storages bs
    JOIN modules m ON bs.module_id = m.module_id
    GROUP BY bs.build_id
  ) st ON b.build_id = st.build_id
  WHERE cpu_mod.brand = 'Intel'
) sub
WHERE sub.total_price <= 1000000
```

</details>
