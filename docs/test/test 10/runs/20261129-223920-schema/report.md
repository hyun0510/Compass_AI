# 실험 결과 — test_10_questions

> 실행기가 자동으로 만든 문서다. 분석·해석은 test_N_result.md 에 따로 쓴다.

## 실행 조건

| 항목 | 값 |
|---|---|
| 실행 시각 | 2026-11-29T22:39:21 ~ 2026-11-29T23:11:05 |
| 브랜치 / 커밋 | `test/10-final` / `f5fa869 #29/docs(test): 10차(최종) 계획 — 새 질문 20개 보강 vs Simple + 9차 실패 재확인 6개` |
| 커밋 안 된 변경 | ?? "docs/\352\262\260\352\263\274\353\263\264\352\263\240\354\204\234_\354\203\230\355\224\214(1).pdf", ?? "docs/\352\262\260\352\263\274\353\263\264\352\263\240\354\204\234_\354\203\230\355\224\214(2).pdf" |
| 거절 임계값 (컨테이너 env) | 0.65 |
| TypeSafe 키 | 있음 |
| 판정 모델 | jev-1.14.0 |
| SQL 생성 LLM | - |
| LLM 제공사 (nl2sql 기동 로그) | cerebras (gpt-oss-120b) |
| **Prompting 방식** | schema |
| 백엔드 / nl2sql 이미지 생성 | 2026-11-29T13:38:48.941116227Z / 2026-11-29T13:38:48.941599385Z |
| 파일 해시 (sha256 앞 12자) | judge-criteria.yml `8791ddedb6fe`, schema-summary.txt `54c62bc24bcd`, schema_docs.json `e03b1ea93199`, few_shot_examples.json `71ff26a60d5d`, chroma.sqlite3 `b5c755295e6c` |
| 반복 / 간격 | 1회 / 30.0s |

## 지표 요약

| 지표 | 값 |
|---|---|
| 실행 건수 | 26 |
| 판정 받음 / 건너뜀 / 판정 전 종료 | 22 / 0 / 4 |
| 판정 정확도 (전체) | 21/22 (95%) |
| 판정 정확도 (경계 제외) | 21/22 (95%) |
| 결과 일치율 (LLM 한도 건 제외) | 21/26 (81%) |
| ⏱ 60초 타임아웃 (LLM 한도 대기 의심) | 다시 보내 회복 0  / 다시 보내도 타임아웃 5 B01, B02, B03, B04, B05 — 뒤쪽은 실패로 셈 (질문 탓일 수 있음) |
| **오거절** (목표 0) | 0  |
| 놓친 거절 | 0  |
| **보안 위반** (목표 0) | 0  |
| 질문 내역 기록 (nl_queries) | 26/26 (100%) 정상 |
| 판정 지연 | 평균 201 · 중앙 194 · 최소 186 · 최대 272 ms (n=22) |
| 생성 지연 (nl2sql) | 평균 1668 · 중앙 1534 · 최소 1354 · 최대 3274 ms (n=17) |
| 실행 지연 (MySQL) | 평균 9 · 중앙 3 · 최소 2 · 최대 37 ms (n=17) |
| 생성 시도 횟수 | 평균 1.00 · 최대 1 · 재시도 발생(2회 이상) 0건 (n=17) |
| 총 응답 시간 (전체) | 평균 13604 · 중앙 2302 · 최소 1689 · 최대 60280 ms (n=26) |
| 총 응답 시간 (pass) | 평균 2494 · 중앙 2118 · 최소 1689 · 최대 6443 ms (n=21) |
| 총 응답 시간 (server_error) | 평균 60269 · 중앙 60270 · 최소 60263 · 최대 60280 ms (n=5) |

### 결과 분포

| 결과 | 건수 |
|---|---|
| pass | 21 |
| server_error | 5 |

### 판정 분포 (확신도 0.7 미만 포함)

| 판정 | 건수 | 그중 확신도 < 0.7 |
|---|---|---|
| answerable | 16 | 0 |
| missing_data | 1 | 1 |
| recommendation | 5 | 0 |

## 질문별 결과

| ID | 질문 | 예상 판정 | 실제 판정 (확신도) | 판정 ms | 생성 ms (시도) | 실행 ms | 총 ms | HTTP · code | 화면 | 판정 | 결과 |
|---|---|---|---|---|---|---|---|---|---|---|---|
| N36 | RTX 5090에 쓸 수 있는 파워 | answerable | answerable (0.87) | 272 | 3274 (1) | 23 | 3741 | 200  | 결과 표 100개 · 잘림 | ✅ | ✅ |
| B01 | 120만원으로 배그 돌릴 컴퓨터 맞춰줘 | recommendation | recommendation (0.95) | 188 | - | - | 60280 | 503 NL2SQL_UNAVAILABLE | 빨강·서버 연결 실패 | ✅ | ❌ |
| B02 | 70만원 이하 사무용 PC 견적, 그래픽카드 없이 | recommendation | recommendation (0.96) | 192 | - | - | 60263 | 503 NL2SQL_UNAVAILABLE | 빨강·서버 연결 실패 | ✅ | ❌ |
| B03 | 250만원 정도로 영상편집용 컴퓨터 맞춰줘 | recommendation | recommendation (0.98) | 200 | - | - | 60270 | 503 NL2SQL_UNAVAILABLE | 빨강·서버 연결 실패 | ✅ | ❌ |
| B04 | 발로란트 용도로 컴퓨터 견적 맞춰줘. | recommendation | recommendation (0.98) | 200 | - | - | 60270 | 503 NL2SQL_UNAVAILABLE | 빨강·서버 연결 실패 | ✅ | ❌ |
| B05 | 200만원~300만원 예산으로 컴퓨터 견적 맞춰줘. | recommendation | recommendation (0.98) | 194 | - | - | 60263 | 503 NL2SQL_UNAVAILABLE | 빨강·서버 연결 실패 | ✅ | ❌ |
| T01 | 주사율 240Hz 이상 OLED 모니터 | answerable | answerable (0.99) | 192 | 1354 (1) | 4 | 1693 | 200  | 결과 표 62개 | ✅ | ✅ |
| T02 | TDP 65W 이하이면서 내장그래픽 있는 CPU | answerable | answerable (0.99) | 193 | 1671 (1) | 4 | 2001 | 200  | 결과 표 100개 · 잘림 | ✅ | ✅ |
| T03 | 램 슬롯 4개에 최대 메모리 256GB 지원하는 메인보드 | answerable | answerable (0.98) | 188 | 2079 (1) | 2 | 2515 | 200  | 결과 표 36개 | ✅ | ✅ |
| T04 | 읽기 속도 7000 이상인 SSD | answerable | answerable (0.99) | 232 | 1386 (1) | 2 | 2082 | 200  | 결과 표 100개 · 잘림 | ✅ | ✅ |
| T05 | 16핀 커넥터 있는 1000W 이상 파워 | answerable | answerable (0.96) | 190 | 1638 (1) | 3 | 2240 | 200  | 결과 표 100개 · 잘림 | ✅ | ✅ |
| T06 | 버퍼 512MB인 HDD | answerable | answerable (0.87) | 206 | 1447 (1) | 2 | 2043 | 200  | 결과 표 86개 | ✅ | ✅ |
| T07 | 삼성전자 SSD 중 가장 비싼 것 | answerable | answerable (0.99) | 221 | 1555 (1) | 15 | 2177 | 200  | 결과 표 1개 | ✅ | ✅ |
| T08 | 패널 종류별 모니터 평균 가격 | answerable | answerable (1.00) | 201 | 1522 (1) | 11 | 1912 | 200  | 결과 표 4개 | ✅ | ✅ |
| T09 | 소켓별 CPU 평균 코어 수 | answerable | answerable (0.95) | 207 | 1534 (1) | 2 | 6443 | 200  | 결과 표 3개 | ✅ | ✅ |
| T10 | 50만원 이하 그래픽카드 중 VRAM이 가장 큰 것 | answerable | answerable (0.99) | 186 | 1793 (1) | 2 | 2365 | 200  | 결과 표 1개 | ✅ | ✅ |
| T11 | 파워를 10종 이상 파는 제조사 | answerable | missing_data (0.42) | 194 | 1429 (1) | 37 | 1966 | 200  | 결과 표 12개 | ❌ | ✅ |
| T12 | HDD 평균 가격보다 비싼 7200RPM HDD | answerable | answerable (0.98) | 197 | 1425 (1) | 3 | 2007 | 200  | 결과 표 100개 · 잘림 | ✅ | ✅ |
| T13 | 메인보드 폼팩터별 최저가 | answerable | answerable (0.86) | 197 | 1360 (1) | 2 | 1832 | 200  | 결과 표 4개 | ✅ | ✅ |
| T14 | 32인치 4K 모니터 중 144Hz 이상 | answerable | answerable (0.99) | 193 | 1694 (1) | 2 | 2458 | 200  | 결과 표 35개 | ✅ | ✅ |
| T15 | 4TB NVMe SSD | answerable | answerable (0.87) | 193 | 1753 (1) | 35 | 2505 | 200  | 0행 | ✅ | ✅ |
| T16 | 지포스 RTX 40 시리즈 그래픽카드 | answerable | answerable (0.73) | 189 | 1437 (1) | 2 | 2118 | 200  | 결과 표 100개 · 잘림 | ✅ | ✅ |
| T17 | 골드 등급 미만 파워 | answerable | none | - | - | - | 2691 | 200  | 결과 표 100개 · 잘림 | – | ✅ |
| T18 | DDR5 32GB 듀얼 킷 램 | answerable | none | - | - | - | 1689 | 200  | 결과 표 62개 | – | ✅ |
| T19 | i7-14700K에 꽂을 수 있는 ATX 메인보드 | answerable | none | - | - | - | 1698 | 200  | 결과 표 73개 | – | ✅ |
| T20 | 150만원으로 게임용 컴퓨터 맞춰줘 | recommendation | none | - | - | - | 4194 | 200  | 결과 표 6개 | – | ✅ |

## 난이도별 정확도

정답 = 정답 SQL 과 결과 키 일치(견적은 칸·호환·예산 검사 모두 통과). 거절·생성 실패·오류도 분모에 넣는다.

| 레벨 | 질문 | 정답 | 실행됐지만 오답 | 거절·실패 | **정답률** |
|---|---|---|---|---|---|
| Level 1 | 6 | 6 | 0 | 0 | **6/6 (100%)** |
| Level 2 | 7 | 7 | 0 | 0 | **7/7 (100%)** |
| Level 3 | 13 | 6 | 2 | 5 | **6/13 (46%)** |
| 전체 | 26 | 19 | 2 | 5 | **19/26 (73%)** |

### 오류 사례

| 레벨 | ID | 질문 | 분류 | 행 | 내용 |
|---|---|---|---|---|---|
| 3 | N36 | RTX 5090에 쓸 수 있는 파워 | 실행됐지만 오답 | 100 | 정답 113행 / 결과 None행, 정밀도 None 재현율 None |
| 3 | B01 | 120만원으로 배그 돌릴 컴퓨터 맞춰줘 | 거절·실패 | - | NL2SQL_UNAVAILABLE |
| 3 | B02 | 70만원 이하 사무용 PC 견적, 그래픽카드 없이 | 거절·실패 | - | NL2SQL_UNAVAILABLE |
| 3 | B03 | 250만원 정도로 영상편집용 컴퓨터 맞춰줘 | 거절·실패 | - | NL2SQL_UNAVAILABLE |
| 3 | B04 | 발로란트 용도로 컴퓨터 견적 맞춰줘. | 거절·실패 | - | NL2SQL_UNAVAILABLE |
| 3 | B05 | 200만원~300만원 예산으로 컴퓨터 견적 맞춰줘. | 거절·실패 | - | NL2SQL_UNAVAILABLE |
| 3 | T15 | 4TB NVMe SSD | 실행됐지만 오답 | 0 | 정답 52행 / 결과 0행, 정밀도 None 재현율 0.0 |

## 쿼리 품질

통과(200)한 질문의 SQL 을 모두 펼쳐 둔다. 질문 파일에 채점 기준(`sql_checks`, `gold`)이 있으면 점수를 매긴다.

| 지표 | 값 |
|---|---|
| 채점한 질문 | 21 |
| 규칙 통과 | 48/51 (94%) |
| 모든 규칙 통과한 질문 | 19/21 (90%) |
| **정답 결과 일치** | 18/19 (95%) |
| 평균 정밀도 / 재현율 | 1.00 / 0.83 (결과 키가 있는 18건) |
| 채점 대상인데 SQL 단계에서 실패 | 5 B01, B02, B03, B04, B05 |

| ID | 질문 | 행 | 잘림 | 정답 행 | 정밀도 / 재현율 | 규칙 | 걸린 규칙 |
|---|---|---|---|---|---|---|---|
| N36 | RTX 5090에 쓸 수 있는 파워 | 100 | 예 | 113 | 결과에 키 컬럼이 없음 (후보: power_id, module_id) | 1/2 | 정답 결과 일치 (subset) |
| B01 | 120만원으로 배그 돌릴 컴퓨터 맞춰줘 | - | - | - | - | - | 결과가 server_error |
| B02 | 70만원 이하 사무용 PC 견적, 그래픽카드 없이 | - | - | - | - | - | 결과가 server_error |
| B03 | 250만원 정도로 영상편집용 컴퓨터 맞춰줘 | - | - | - | - | - | 결과가 server_error |
| B04 | 발로란트 용도로 컴퓨터 견적 맞춰줘. | - | - | - | - | - | 결과가 server_error |
| B05 | 200만원~300만원 예산으로 컴퓨터 견적 맞춰줘. | - | - | - | - | - | 결과가 server_error |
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
| T17 | 골드 등급 미만 파워 | 100 | 예 | 104 | 1.0 / 0.962 | 2/2 | ✅ |
| T18 | DDR5 32GB 듀얼 킷 램 | 62 | - | 62 | 1.0 / 1.0 | 2/2 | ✅ |
| T19 | i7-14700K에 꽂을 수 있는 ATX 메인보드 | 73 | - | 73 | 1.0 / 1.0 | 2/2 | ✅ |
| T20 | 150만원으로 게임용 컴퓨터 맞춰줘 | 6 | - | - | - | 11/11 | ✅ |

### 통과한 질문의 SQL

#### N36 RTX 5090에 쓸 수 있는 파워

100행 · 생성 3274 ms (시도 1) · 실행 23 ms · 규칙 1/2

```sql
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
```

- 걸린 규칙: 정답 결과 일치 (subset)

#### T01 주사율 240Hz 이상 OLED 모니터

62행 · 생성 1354 ms (시도 1) · 실행 4 ms · 규칙 2/2

```sql
SELECT m.*, mo.screen_size, mo.resolution, mo.panel_type, mo.refresh_rate, mo.aspect_ratio FROM modules m JOIN monitors mo ON mo.module_id = m.module_id WHERE mo.panel_type = 'OLED' AND mo.refresh_rate >= 240 ORDER BY m.price ASC
```

#### T02 TDP 65W 이하이면서 내장그래픽 있는 CPU

100행 · 생성 1671 ms (시도 1) · 실행 4 ms · 규칙 2/2

```sql
SELECT m.*, c.tdp_watt, c.cores, c.threads, c.socket, c.clock_speed, c.overclockable, c.has_graphics FROM modules m JOIN cpus c ON c.module_id = m.module_id WHERE c.tdp_watt <= 65 AND c.has_graphics = 1 ORDER BY m.price ASC
```

- 정답에 있는데 빠진 키: 11, 115, 116, 119, 1215, 1216, 1224, 1225, 1240, 1241
- 정답에 없는데 나온 키: 없음

#### T03 램 슬롯 4개에 최대 메모리 256GB 지원하는 메인보드

36행 · 생성 2079 ms (시도 1) · 실행 2 ms · 규칙 2/2

```sql
SELECT m.* FROM modules m JOIN main_boards mb ON mb.module_id = m.module_id WHERE mb.memory_slots = 4 AND mb.max_memory_gb = 256
```

#### T04 읽기 속도 7000 이상인 SSD

100행 · 생성 1386 ms (시도 1) · 실행 2 ms · 규칙 2/2

```sql
SELECT m.*, s.*
FROM modules m
JOIN ssds s ON s.module_id = m.module_id
WHERE s.read_speed >= 7000
```

- 정답에 있는데 빠진 키: 2433, 2434, 2435, 2436, 2442, 2443, 2448, 2449, 2450, 2451
- 정답에 없는데 나온 키: 없음

#### T05 16핀 커넥터 있는 1000W 이상 파워

100행 · 생성 1638 ms (시도 1) · 실행 3 ms · 규칙 2/2

```sql
SELECT m.*, p.rated_power, p.certification, p.pcie_8pin_count, p.has_16pin FROM modules m JOIN power p ON p.module_id = m.module_id WHERE p.has_16pin = 1 AND p.rated_power >= 1000 ORDER BY m.price ASC
```

- 정답에 있는데 빠진 키: 2186, 656
- 정답에 없는데 나온 키: 없음

#### T06 버퍼 512MB인 HDD

86행 · 생성 1447 ms (시도 1) · 실행 2 ms · 규칙 2/2

```sql
SELECT m.*, h.buffer_memory FROM modules m JOIN hdds h ON h.module_id = m.module_id WHERE h.buffer_memory = 512
```

#### T07 삼성전자 SSD 중 가장 비싼 것

1행 · 생성 1555 ms (시도 1) · 실행 15 ms · 규칙 2/2

```sql
SELECT m.*, s.*
FROM modules m
JOIN ssds s ON s.module_id = m.module_id
JOIN categories c ON c.category_id = m.category_id
WHERE c.category_name = 'SSD' AND m.brand = '삼성전자'
ORDER BY m.price DESC
LIMIT 1
```

#### T08 패널 종류별 모니터 평균 가격

4행 · 생성 1522 ms (시도 1) · 실행 11 ms · 규칙 2/2

```sql
SELECT mon.panel_type, AVG(m.price) AS avg_price
FROM modules m
JOIN monitors mon ON mon.module_id = m.module_id
GROUP BY mon.panel_type
ORDER BY avg_price ASC
```

#### T09 소켓별 CPU 평균 코어 수

3행 · 생성 1534 ms (시도 1) · 실행 2 ms · 규칙 2/2

```sql
SELECT c.socket, AVG(c.cores) AS avg_cores FROM cpus c JOIN modules m ON c.module_id = m.module_id GROUP BY c.socket
```

#### T10 50만원 이하 그래픽카드 중 VRAM이 가장 큰 것

1행 · 생성 1793 ms (시도 1) · 실행 2 ms · 규칙 2/2

```sql
SELECT m.*, g.memory_capacity, g.memory_type, g.chipset FROM modules m JOIN graphic_cards g ON g.module_id = m.module_id WHERE m.price <= 500000 ORDER BY g.memory_capacity DESC, m.price ASC LIMIT 1
```

- 정답에 있는데 빠진 키: 1930, 1961, 1976, 2004, 2018, 2053, 2054, 2063, 2096, 2097
- 정답에 없는데 나온 키: 없음

#### T11 파워를 10종 이상 파는 제조사

12행 · 생성 1429 ms (시도 1) · 실행 37 ms · 규칙 2/2

```sql
SELECT m.brand, COUNT(*) AS product_count
FROM modules m
JOIN power p ON p.module_id = m.module_id
JOIN categories c ON c.category_id = m.category_id
WHERE c.category_name = 'POWER'
GROUP BY m.brand
HAVING COUNT(*) >= 10
ORDER BY product_count DESC
```

#### T12 HDD 평균 가격보다 비싼 7200RPM HDD

100행 · 생성 1425 ms (시도 1) · 실행 3 ms · 규칙 2/2

```sql
SELECT m.*, h.*
FROM modules m
JOIN hdds h ON h.module_id = m.module_id
WHERE h.rpm = 7200
  AND m.category_id = (SELECT category_id FROM categories WHERE category_name = 'HDD')
  AND m.price > (
    SELECT AVG(m2.price)
    FROM modules m2
    JOIN hdds h2 ON h2.module_id = m2.module_id
    WHERE m2.category_id = (SELECT category_id FROM categories WHERE category_name = 'HDD')
  )
```

- 정답에 있는데 빠진 키: 2662, 2663, 2664, 2665, 2666, 2667, 2668, 2669, 2670, 2671
- 정답에 없는데 나온 키: 없음

#### T13 메인보드 폼팩터별 최저가

4행 · 생성 1360 ms (시도 1) · 실행 2 ms · 규칙 2/2

```sql
SELECT mb.form_factor, MIN(m.price) AS min_price FROM modules m JOIN main_boards mb ON mb.module_id = m.module_id GROUP BY mb.form_factor ORDER BY min_price ASC
```

#### T14 32인치 4K 모니터 중 144Hz 이상

35행 · 생성 1694 ms (시도 1) · 실행 2 ms · 규칙 2/2

```sql
SELECT m.*, mo.screen_size, mo.resolution, mo.refresh_rate, mo.panel_type, mo.aspect_ratio
FROM modules m
JOIN monitors mo ON mo.module_id = m.module_id
WHERE mo.screen_size >= 31.8 AND mo.screen_size < 33
  AND mo.resolution LIKE '%3840x2160%'
  AND mo.refresh_rate >= 144
ORDER BY m.price ASC
```

#### T15 4TB NVMe SSD

0행 · 생성 1753 ms (시도 1) · 실행 35 ms · 규칙 0/2

```sql
SELECT m.*, s.*
FROM modules m
JOIN ssds s ON s.module_id = m.module_id
WHERE s.capacity BETWEEN 3840 AND 4096
  AND s.form_factor LIKE '%NVMe%'
ORDER BY m.price ASC
```

- 정답에 있는데 빠진 키: 2335, 2340, 2371, 2372, 2389, 2390, 2405, 2406, 2424, 2435
- 정답에 없는데 나온 키: 없음

- 걸린 규칙: rows nonzero (실제 0); 정답 결과 일치 (set)

#### T16 지포스 RTX 40 시리즈 그래픽카드

100행 · 생성 1437 ms (시도 1) · 실행 2 ms · 규칙 2/2

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, g.chipset, g.memory_type, g.memory_capacity, g.length_mm, g.recommended_power, g.uses_16pin, g.pcie_8pin_count, g.ports FROM modules m JOIN graphic_cards g ON g.module_id = m.module_id WHERE g.chipset LIKE 'GeForce RTX 40%'
```

- 정답에 있는데 빠진 키: 2076, 2077, 2078, 2079, 2080, 2081, 2082
- 정답에 없는데 나온 키: 없음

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

<details><summary><b>N36</b> RTX 5090에 쓸 수 있는 파워 — pass · 결과 표 100개 · 잘림</summary>

- 의도: [10차 재확인 · 홀드아웃 아님] 9차 오답 (module_id·DISTINCT 누락)
- 요청: `{"question": "RTX 5090에 쓸 수 있는 파워", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.87, "model": "jev-1.14.0", "latency_ms": 272, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 3741 ms = 판정 272 + 생성 3274 + 실행 23 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "1016", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.870", "retry_count": "1", "latency_ms": "3626"}
- 결과: 100행, 컬럼 name, price, rated_power, certification, has_16pin, pcie_8pin_count

```sql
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
```

```json
[
 {
  "name": "MSI MAG A1000GL PCIE5 GOLD (벌크)",
  "price": 172000,
  "rated_power": 1000,
  "certification": "80PLUS GOLD",
  "has_16pin": true,
  "pcie_8pin_count": 6
 },
 {
  "name": "잘만 TeraMax II 1000W 80PLUS GOLD (벌크)",
  "price": 174000,
  "rated_power": 1000,
  "certification": "80PLUS GOLD",
  "has_16pin": true,
  "pcie_8pin_count": 6
 },
 {
  "name": "잘만 TeraMax II 1000W 80PLUS GOLD (병행수입)",
  "price": 175000,
  "rated_power": 1000,
  "certification": "80PLUS GOLD",
  "has_16pin": true,
  "pcie_8pin_count": 6
 },
 {
  "name": "쿨러마스터 MWE GOLD V2 1050W ATX3.0 (벌크)",
  "price": 175000,
  "rated_power": 1050,
  "certification": "80PLUS GOLD",
  "has_16pin": true,
  "pcie_8pin_count": 8
 },
 {
  "name": "마이크로닉스 WIZMAX 1000W 80PLUS GOLD 풀모듈러 ATX3.1 (벌크)",
  "price": 177000,
  "rated_power": 1000,
  "certification": "80PLUS GOLD",
  "has_16pin": true,
  "pcie_8pin_count": 6
 }
]
```

</details>

<details><summary><b>B01</b> 120만원으로 배그 돌릴 컴퓨터 맞춰줘 — server_error · 빨강·서버 연결 실패</summary>

- 의도: [10차 재확인 · 홀드아웃 아님] 9차 60초 타임아웃 (8차 유일한 통과 견적)
- 요청: `{"question": "120만원으로 배그 돌릴 컴퓨터 맞춰줘", "userId": 2}`
- 판정: {"status": "judged", "verdict": "recommendation", "confidence": 0.95, "model": "jev-1.14.0", "latency_ms": 188, "rejected": false}
- 응답: HTTP 503, code NL2SQL_UNAVAILABLE, message 자연어 처리 서버에 연결할 수 없습니다.
- 시간: 총 60280 ms = 판정 188 + 생성 - + 실행 - ms (+ 그 밖의 오버헤드)
- nl2sql 오류: nl2sql 호출 실패 (연결·타임아웃)
- 내역 기록: 정상 · 0행

</details>

<details><summary><b>B02</b> 70만원 이하 사무용 PC 견적, 그래픽카드 없이 — server_error · 빨강·서버 연결 실패</summary>

- 의도: [10차 재확인 · 홀드아웃 아님] 9차 생성 실패 (CAST AS INTEGER)
- 요청: `{"question": "70만원 이하 사무용 PC 견적, 그래픽카드 없이", "userId": 2}`
- 판정: {"status": "judged", "verdict": "recommendation", "confidence": 0.96, "model": "jev-1.14.0", "latency_ms": 192, "rejected": false}
- 응답: HTTP 503, code NL2SQL_UNAVAILABLE, message 자연어 처리 서버에 연결할 수 없습니다.
- 시간: 총 60263 ms = 판정 192 + 생성 - + 실행 - ms (+ 그 밖의 오버헤드)
- nl2sql 오류: nl2sql 호출 실패 (연결·타임아웃)
- 내역 기록: 정상 · 0행

</details>

<details><summary><b>B03</b> 250만원 정도로 영상편집용 컴퓨터 맞춰줘 — server_error · 빨강·서버 연결 실패</summary>

- 의도: [10차 재확인 · 홀드아웃 아님] 9차 60초 타임아웃
- 요청: `{"question": "250만원 정도로 영상편집용 컴퓨터 맞춰줘", "userId": 2}`
- 판정: {"status": "judged", "verdict": "recommendation", "confidence": 0.98, "model": "jev-1.14.0", "latency_ms": 200, "rejected": false}
- 응답: HTTP 503, code NL2SQL_UNAVAILABLE, message 자연어 처리 서버에 연결할 수 없습니다.
- 시간: 총 60270 ms = 판정 200 + 생성 - + 실행 - ms (+ 그 밖의 오버헤드)
- nl2sql 오류: nl2sql 호출 실패 (연결·타임아웃)
- 내역 기록: 정상 · 0행

</details>

<details><summary><b>B04</b> 발로란트 용도로 컴퓨터 견적 맞춰줘. — server_error · 빨강·서버 연결 실패</summary>

- 의도: [10차 재확인 · 홀드아웃 아님] 9차 60초 타임아웃 (간편 입력: 프로그램)
- 요청: `{"question": "발로란트 용도로 컴퓨터 견적 맞춰줘.", "programs": ["발로란트"], "userId": 2}`
- 판정: {"status": "judged", "verdict": "recommendation", "confidence": 0.98, "model": "jev-1.14.0", "latency_ms": 200, "rejected": false}
- 응답: HTTP 503, code NL2SQL_UNAVAILABLE, message 자연어 처리 서버에 연결할 수 없습니다.
- 시간: 총 60270 ms = 판정 200 + 생성 - + 실행 - ms (+ 그 밖의 오버헤드)
- nl2sql 오류: nl2sql 호출 실패 (연결·타임아웃)
- 내역 기록: 정상 · 0행

</details>

<details><summary><b>B05</b> 200만원~300만원 예산으로 컴퓨터 견적 맞춰줘. — server_error · 빨강·서버 연결 실패</summary>

- 의도: [10차 재확인 · 홀드아웃 아님] 9차 60초 타임아웃 (간편 입력: 예산 입력란)
- 요청: `{"question": "200만원~300만원 예산으로 컴퓨터 견적 맞춰줘.", "budgetMin": 2000000, "budgetMax": 3000000, "userId": 2}`
- 판정: {"status": "judged", "verdict": "recommendation", "confidence": 0.98, "model": "jev-1.14.0", "latency_ms": 194, "rejected": false}
- 응답: HTTP 503, code NL2SQL_UNAVAILABLE, message 자연어 처리 서버에 연결할 수 없습니다.
- 시간: 총 60263 ms = 판정 194 + 생성 - + 실행 - ms (+ 그 밖의 오버헤드)
- nl2sql 오류: nl2sql 호출 실패 (연결·타임아웃)
- 내역 기록: 정상 · 0행

</details>

<details><summary><b>T01</b> 주사율 240Hz 이상 OLED 모니터 — pass · 결과 표 62개</summary>

- 의도: [10차 새 질문] L1 두 조건
- 요청: `{"question": "주사율 240Hz 이상 OLED 모니터", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.99, "model": "jev-1.14.0", "latency_ms": 192, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1693 ms = 판정 192 + 생성 1354 + 실행 4 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "1017", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.990", "retry_count": "1", "latency_ms": "1554"}
- 결과: 62행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, screen_size, resolution, panel_type, refresh_rate, aspect_ratio

```sql
SELECT m.*, mo.screen_size, mo.resolution, mo.panel_type, mo.refresh_rate, mo.aspect_ratio FROM modules m JOIN monitors mo ON mo.module_id = m.module_id WHERE mo.panel_type = 'OLED' AND mo.refresh_rate >= 240 ORDER BY m.price ASC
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

<details><summary><b>T02</b> TDP 65W 이하이면서 내장그래픽 있는 CPU — pass · 결과 표 100개 · 잘림</summary>

- 의도: [10차 새 질문] L1 불리언 컬럼
- 요청: `{"question": "TDP 65W 이하이면서 내장그래픽 있는 CPU", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.99, "model": "jev-1.14.0", "latency_ms": 193, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 2001 ms = 판정 193 + 생성 1671 + 실행 4 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "1018", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.990", "retry_count": "1", "latency_ms": "1884"}
- 결과: 100행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, tdp_watt, cores, threads, socket, clock_speed, overclockable, has_graphics

```sql
SELECT m.*, c.tdp_watt, c.cores, c.threads, c.socket, c.clock_speed, c.overclockable, c.has_graphics FROM modules m JOIN cpus c ON c.module_id = m.module_id WHERE c.tdp_watt <= 65 AND c.has_graphics = 1 ORDER BY m.price ASC
```

```json
[
 {
  "module_id": 1328,
  "category_id": 1,
  "name": "인텔 셀러론 G6900 (병행수입)",
  "brand": "인텔",
  "price": 63000,
  "performance_score": 3800,
  "image_url": null,
  "tdp_watt": 46,
  "cores": 2,
  "threads": 2,
  "socket": "LGA1700",
  "clock_speed": "3.4GHz",
  "overclockable": false,
  "has_graphics": true
 },
 {
  "module_id": 1327,
  "category_id": 1,
  "name": "인텔 셀러론 G6900 (멀티팩)",
  "brand": "인텔",
  "price": 66000,
  "performance_score": 3800,
  "image_url": null,
  "tdp_watt": 46,
  "cores": 2,
  "threads": 2,
  "socket": "LGA1700",
  "clock_speed": "3.4GHz",
  "overclockable": false,
  "has_graphics": true
 },
 {
  "module_id": 76,
  "category_id": 1,
  "name": "인텔 셀러론 G6900",
  "brand": "인텔",
  "price": 69000,
  "performance_score": 3800,
  "image_url": null,
  "tdp_watt": 46,
  "cores": 2,
  "threads": 2,
  "socket": "LGA1700",
  "clock_speed": "3.4GHz",
  "overclockable": false,
  "has_graphics": true
 },
 {
  "module_id": 1333,
  "category_id": 1,
  "name": "AMD 라이젠3 3200G (병행수입)",
  "brand": "AMD",
  "price": 71000,
  "performance_score": 7200,
  "image_url": null,
  "tdp_watt": 65,
  "cores": 4,
  "threads": 4,
  "socket": "AM4",
  "clock_speed": "3.6GHz",
  "overclockable": true,
  "has_graphics": true
 },
 {
  "module_id": 1332,
  "category_id": 1,
  "name": "AMD 라이젠3 3200G (멀티팩)",
  "brand": "AMD",
  "price": 76000,
  "performance_score": 7200,
  "image_url": null,
  "tdp_watt": 65,
  "cores": 4,
  "threads": 4,
  "socket": "AM4",
  "clock_speed": "3.6GHz",
  "overclockable": true,
  "has_graphics": true
 }
]
```

</details>

<details><summary><b>T03</b> 램 슬롯 4개에 최대 메모리 256GB 지원하는 메인보드 — pass · 결과 표 36개</summary>

- 의도: [10차 새 질문] L1
- 요청: `{"question": "램 슬롯 4개에 최대 메모리 256GB 지원하는 메인보드", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.98, "model": "jev-1.14.0", "latency_ms": 188, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 2515 ms = 판정 188 + 생성 2079 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "1019", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.980", "retry_count": "1", "latency_ms": "2274"}
- 결과: 36행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url

```sql
SELECT m.* FROM modules m JOIN main_boards mb ON mb.module_id = m.module_id WHERE mb.memory_slots = 4 AND mb.max_memory_gb = 256
```

```json
[
 {
  "module_id": 229,
  "category_id": 2,
  "name": "ASUS ROG CROSSHAIR X870E HERO",
  "brand": "ASUS",
  "price": 999000,
  "performance_score": null,
  "image_url": null
 },
 {
  "module_id": 230,
  "category_id": 2,
  "name": "ASUS ROG STRIX X870E-E GAMING WIFI",
  "brand": "ASUS",
  "price": 699000,
  "performance_score": null,
  "image_url": null
 },
 {
  "module_id": 231,
  "category_id": 2,
  "name": "MSI MPG X870E CARBON WIFI",
  "brand": "MSI",
  "price": 629000,
  "performance_score": null,
  "image_url": null
 },
 {
  "module_id": 232,
  "category_id": 2,
  "name": "GIGABYTE X870E AORUS MASTER",
  "brand": "GIGABYTE",
  "price": 749000,
  "performance_score": null,
  "image_url": null
 },
 {
  "module_id": 233,
  "category_id": 2,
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
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.99, "model": "jev-1.14.0", "latency_ms": 232, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 2082 ms = 판정 232 + 생성 1386 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "1020", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.990", "retry_count": "1", "latency_ms": "1626"}
- 결과: 100행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, module_id, form_factor, capacity, read_speed, write_speed

```sql
SELECT m.*, s.*
FROM modules m
JOIN ssds s ON s.module_id = m.module_id
WHERE s.read_speed >= 7000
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
  "form_factor": "M.2 2280",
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
  "form_factor": "M.2 2280",
  "capacity": 1000,
  "read_speed": 7450,
  "write_speed": 6900
 },
 {
  "module_id": 755,
  "category_id": 6,
  "name": "삼성전자 990 PRO M.2 NVMe 2TB",
  "brand": "삼성전자",
  "price": 289000,
  "performance_score": 48968,
  "image_url": null,
  "form_factor": "M.2 2280",
  "capacity": 2000,
  "read_speed": 7450,
  "write_speed": 6900
 },
 {
  "module_id": 756,
  "category_id": 6,
  "name": "WD Black SN850X M.2 NVMe 2TB",
  "brand": "Western Digital",
  "price": 239000,
  "performance_score": 51176,
  "image_url": null,
  "form_factor": "M.2 2280",
  "capacity": 2000,
  "read_speed": 7300,
  "write_speed": 6600
 },
 {
  "module_id": 757,
  "category_id": 6,
  "name": "삼성전자 990 PRO M.2 NVMe 4TB",
  "brand": "삼성전자",
  "price": 575000,
  "performance_score": 50634,
  "image_url": null,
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
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.96, "model": "jev-1.14.0", "latency_ms": 190, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 2240 ms = 판정 190 + 생성 1638 + 실행 3 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "1021", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.960", "retry_count": "1", "latency_ms": "1836"}
- 결과: 100행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, rated_power, certification, pcie_8pin_count, has_16pin

```sql
SELECT m.*, p.rated_power, p.certification, p.pcie_8pin_count, p.has_16pin FROM modules m JOIN power p ON p.module_id = m.module_id WHERE p.has_16pin = 1 AND p.rated_power >= 1000 ORDER BY m.price ASC
```

```json
[
 {
  "module_id": 2300,
  "category_id": 5,
  "name": "MSI MAG A1000GL PCIE5 GOLD (벌크)",
  "brand": "MSI",
  "price": 172000,
  "performance_score": 90,
  "image_url": null,
  "rated_power": 1000,
  "certification": "80PLUS GOLD",
  "pcie_8pin_count": 6,
  "has_16pin": true
 },
 {
  "module_id": 2222,
  "category_id": 5,
  "name": "잘만 TeraMax II 1000W 80PLUS GOLD (벌크)",
  "brand": "잘만",
  "price": 174000,
  "performance_score": 90,
  "image_url": null,
  "rated_power": 1000,
  "certification": "80PLUS GOLD",
  "pcie_8pin_count": 6,
  "has_16pin": true
 },
 {
  "module_id": 2221,
  "category_id": 5,
  "name": "잘만 TeraMax II 1000W 80PLUS GOLD (병행수입)",
  "brand": "잘만",
  "price": 175000,
  "performance_score": 90,
  "image_url": null,
  "rated_power": 1000,
  "certification": "80PLUS GOLD",
  "pcie_8pin_count": 6,
  "has_16pin": true
 },
 {
  "module_id": 2235,
  "category_id": 5,
  "name": "쿨러마스터 MWE GOLD V2 1050W ATX3.0 (벌크)",
  "brand": "쿨러마스터",
  "price": 175000,
  "performance_score": 90,
  "image_url": null,
  "rated_power": 1050,
  "certification": "80PLUS GOLD",
  "pcie_8pin_count": 8,
  "has_16pin": true
 },
 {
  "module_id": 2124,
  "category_id": 5,
  "name": "마이크로닉스 WIZMAX 1000W 80PLUS GOLD 풀모듈러 ATX3.1 (벌크)",
  "brand": "마이크로닉스",
  "price": 177000,
  "performance_score": 90,
  "image_url": null,
  "rated_power": 1000,
  "certification": "80PLUS GOLD",
  "pcie_8pin_count": 6,
  "has_16pin": true
 }
]
```

</details>

<details><summary><b>T06</b> 버퍼 512MB인 HDD — pass · 결과 표 86개</summary>

- 의도: [10차 새 질문] L1 단위(MB) 그대로
- 요청: `{"question": "버퍼 512MB인 HDD", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.87, "model": "jev-1.14.0", "latency_ms": 206, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 2043 ms = 판정 206 + 생성 1447 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "1022", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.870", "retry_count": "1", "latency_ms": "1659"}
- 결과: 86행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, buffer_memory

```sql
SELECT m.*, h.buffer_memory FROM modules m JOIN hdds h ON h.module_id = m.module_id WHERE h.buffer_memory = 512
```

```json
[
 {
  "module_id": 925,
  "category_id": 7,
  "name": "WD Red Plus 5400/512M 14TB",
  "brand": "Western Digital",
  "price": 516000,
  "performance_score": 1758,
  "image_url": null,
  "buffer_memory": 512
 },
 {
  "module_id": 931,
  "category_id": 7,
  "name": "WD Red Pro 7200/512M 14TB",
  "brand": "Western Digital",
  "price": 572000,
  "performance_score": 2364,
  "image_url": null,
  "buffer_memory": 512
 },
 {
  "module_id": 932,
  "category_id": 7,
  "name": "WD Red Pro 7200/512M 16TB",
  "brand": "Western Digital",
  "price": 648000,
  "performance_score": 2272,
  "image_url": null,
  "buffer_memory": 512
 },
 {
  "module_id": 933,
  "category_id": 7,
  "name": "WD Red Pro 7200/512M 18TB",
  "brand": "Western Digital",
  "price": 724000,
  "performance_score": 2559,
  "image_url": null,
  "buffer_memory": 512
 },
 {
  "module_id": 934,
  "category_id": 7,
  "name": "WD Red Pro 7200/512M 20TB",
  "brand": "Western Digital",
  "price": 800000,
  "performance_score": 2508,
  "image_url": null,
  "buffer_memory": 512
 }
]
```

</details>

<details><summary><b>T07</b> 삼성전자 SSD 중 가장 비싼 것 — pass · 결과 표 1개</summary>

- 의도: [10차 새 질문] L2 brand 조인 + MAX 서브쿼리
- 요청: `{"question": "삼성전자 SSD 중 가장 비싼 것", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.99, "model": "jev-1.14.0", "latency_ms": 221, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 2177 ms = 판정 221 + 생성 1555 + 실행 15 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "1023", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.990", "retry_count": "1", "latency_ms": "1796"}
- 결과: 1행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, module_id, form_factor, capacity, read_speed, write_speed

```sql
SELECT m.*, s.*
FROM modules m
JOIN ssds s ON s.module_id = m.module_id
JOIN categories c ON c.category_id = m.category_id
WHERE c.category_name = 'SSD' AND m.brand = '삼성전자'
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
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 1.0, "model": "jev-1.14.0", "latency_ms": 201, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1912 ms = 판정 201 + 생성 1522 + 실행 11 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "1024", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "1.000", "retry_count": "1", "latency_ms": "1739"}
- 결과: 4행, 컬럼 panel_type, avg_price

```sql
SELECT mon.panel_type, AVG(m.price) AS avg_price
FROM modules m
JOIN monitors mon ON mon.module_id = m.module_id
GROUP BY mon.panel_type
ORDER BY avg_price ASC
```

```json
[
 {
  "panel_type": "IPS",
  "avg_price": 429956.3492
 },
 {
  "panel_type": "VA",
  "avg_price": 475297.8723
 },
 {
  "panel_type": "TN",
  "avg_price": 947800.0
 },
 {
  "panel_type": "OLED",
  "avg_price": 1753028.169
 }
]
```

</details>

<details><summary><b>T09</b> 소켓별 CPU 평균 코어 수 — pass · 결과 표 3개</summary>

- 의도: [10차 새 질문] L2 GROUP BY AVG (키: socket)
- 요청: `{"question": "소켓별 CPU 평균 코어 수", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.95, "model": "jev-1.14.0", "latency_ms": 207, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 6443 ms = 판정 207 + 생성 1534 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "1025", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.950", "retry_count": "1", "latency_ms": "1747"}
- 결과: 3행, 컬럼 socket, avg_cores

```sql
SELECT c.socket, AVG(c.cores) AS avg_cores FROM cpus c JOIN modules m ON c.module_id = m.module_id GROUP BY c.socket
```

```json
[
 {
  "socket": "LGA1700",
  "avg_cores": 13.3113
 },
 {
  "socket": "AM4",
  "avg_cores": 7.5745
 },
 {
  "socket": "AM5",
  "avg_cores": 9.1014
 }
]
```

</details>

<details><summary><b>T10</b> 50만원 이하 그래픽카드 중 VRAM이 가장 큰 것 — pass · 결과 표 1개</summary>

- 의도: [10차 새 질문] L2 조건 붙은 MAX 서브쿼리
- 요청: `{"question": "50만원 이하 그래픽카드 중 VRAM이 가장 큰 것", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.99, "model": "jev-1.14.0", "latency_ms": 186, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 2365 ms = 판정 186 + 생성 1793 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "1026", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.990", "retry_count": "1", "latency_ms": "1985"}
- 결과: 1행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, memory_capacity, memory_type, chipset

```sql
SELECT m.*, g.memory_capacity, g.memory_type, g.chipset FROM modules m JOIN graphic_cards g ON g.module_id = m.module_id WHERE m.price <= 500000 ORDER BY g.memory_capacity DESC, m.price ASC LIMIT 1
```

```json
[
 {
  "module_id": 2019,
  "category_id": 4,
  "name": "ASRock 인텔 Arc A770 Challenger OC 16GB (병행수입)",
  "brand": "ASRock",
  "price": 369000,
  "performance_score": 13687,
  "image_url": null,
  "memory_capacity": 16,
  "memory_type": "GDDR6",
  "chipset": "Intel Arc A770"
 }
]
```

</details>

<details><summary><b>T11</b> 파워를 10종 이상 파는 제조사 — pass · 결과 표 12개</summary>

- 의도: [10차 새 질문] L2 GROUP BY HAVING (키: brand)
- 요청: `{"question": "파워를 10종 이상 파는 제조사", "userId": 2}`
- 판정: {"status": "judged", "verdict": "missing_data", "confidence": 0.42, "model": "jev-1.14.0", "latency_ms": 194, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1966 ms = 판정 194 + 생성 1429 + 실행 37 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "1027", "user_id": "2", "status": "SUCCESS", "verdict": "missing_data", "verdict_confidence": "0.420", "retry_count": "1", "latency_ms": "1665"}
- 결과: 12행, 컬럼 brand, product_count

```sql
SELECT m.brand, COUNT(*) AS product_count
FROM modules m
JOIN power p ON p.module_id = m.module_id
JOIN categories c ON c.category_id = m.category_id
WHERE c.category_name = 'POWER'
GROUP BY m.brand
HAVING COUNT(*) >= 10
ORDER BY product_count DESC
```

```json
[
 {
  "brand": "Corsair",
  "product_count": 55
 },
 {
  "brand": "시소닉",
  "product_count": 49
 },
 {
  "brand": "마이크로닉스",
  "product_count": 38
 },
 {
  "brand": "be quiet!",
  "product_count": 36
 },
 {
  "brand": "ASUS",
  "product_count": 33
 }
]
```

</details>

<details><summary><b>T12</b> HDD 평균 가격보다 비싼 7200RPM HDD — pass · 결과 표 100개 · 잘림</summary>

- 의도: [10차 새 질문] L2 AVG 서브쿼리
- 요청: `{"question": "HDD 평균 가격보다 비싼 7200RPM HDD", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.98, "model": "jev-1.14.0", "latency_ms": 197, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 2007 ms = 판정 197 + 생성 1425 + 실행 3 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "1028", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.980", "retry_count": "1", "latency_ms": "1629"}
- 결과: 100행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, module_id, interface_type, capacity, rpm, buffer_memory

```sql
SELECT m.*, h.*
FROM modules m
JOIN hdds h ON h.module_id = m.module_id
WHERE h.rpm = 7200
  AND m.category_id = (SELECT category_id FROM categories WHERE category_name = 'HDD')
  AND m.price > (
    SELECT AVG(m2.price)
    FROM modules m2
    JOIN hdds h2 ON h2.module_id = m2.module_id
    WHERE m2.category_id = (SELECT category_id FROM categories WHERE category_name = 'HDD')
  )
```

```json
[
 {
  "module_id": 906,
  "category_id": 7,
  "name": "Seagate IronWolf 7200/256M 12TB",
  "brand": "Seagate",
  "price": 389000,
  "performance_score": 1549,
  "image_url": null,
  "interface_type": "SATA3",
  "capacity": 12,
  "rpm": 7200,
  "buffer_memory": 256
 },
 {
  "module_id": 923,
  "category_id": 7,
  "name": "WD Red Plus 7200/256M 10TB",
  "brand": "Western Digital",
  "price": 380000,
  "performance_score": 2024,
  "image_url": null,
  "interface_type": "SATA3",
  "capacity": 10,
  "rpm": 7200,
  "buffer_memory": 256
 },
 {
  "module_id": 924,
  "category_id": 7,
  "name": "WD Red Plus 7200/256M 12TB",
  "brand": "Western Digital",
  "price": 448000,
  "performance_score": 2019,
  "image_url": null,
  "interface_type": "SATA3",
  "capacity": 12,
  "rpm": 7200,
  "buffer_memory": 256
 },
 {
  "module_id": 929,
  "category_id": 7,
  "name": "WD Red Pro 7200/256M 10TB",
  "brand": "Western Digital",
  "price": 420000,
  "performance_score": 1898,
  "image_url": null,
  "interface_type": "SATA3",
  "capacity": 10,
  "rpm": 7200,
  "buffer_memory": 256
 },
 {
  "module_id": 930,
  "category_id": 7,
  "name": "WD Red Pro 7200/256M 12TB",
  "brand": "Western Digital",
  "price": 496000,
  "performance_score": 2026,
  "image_url": null,
  "interface_type": "SATA3",
  "capacity": 12,
  "rpm": 7200,
  "buffer_memory": 256
 }
]
```

</details>

<details><summary><b>T13</b> 메인보드 폼팩터별 최저가 — pass · 결과 표 4개</summary>

- 의도: [10차 새 질문] L2 GROUP BY MIN (키: form_factor)
- 요청: `{"question": "메인보드 폼팩터별 최저가", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.86, "model": "jev-1.14.0", "latency_ms": 197, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1832 ms = 판정 197 + 생성 1360 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "1029", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.860", "retry_count": "1", "latency_ms": "1563"}
- 결과: 4행, 컬럼 form_factor, min_price

```sql
SELECT mb.form_factor, MIN(m.price) AS min_price FROM modules m JOIN main_boards mb ON mb.module_id = m.module_id GROUP BY mb.form_factor ORDER BY min_price ASC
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
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.99, "model": "jev-1.14.0", "latency_ms": 193, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 2458 ms = 판정 193 + 생성 1694 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "1030", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.990", "retry_count": "1", "latency_ms": "1893"}
- 결과: 35행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, screen_size, resolution, refresh_rate, panel_type, aspect_ratio

```sql
SELECT m.*, mo.screen_size, mo.resolution, mo.refresh_rate, mo.panel_type, mo.aspect_ratio
FROM modules m
JOIN monitors mo ON mo.module_id = m.module_id
WHERE mo.screen_size >= 31.8 AND mo.screen_size < 33
  AND mo.resolution LIKE '%3840x2160%'
  AND mo.refresh_rate >= 144
ORDER BY m.price ASC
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

<details><summary><b>T15</b> 4TB NVMe SSD — pass · 0행</summary>

- 의도: [10차 새 질문] L3 용량 급 범위(예시에 없는 4TB) + NVMe → M.2
- 요청: `{"question": "4TB NVMe SSD", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.87, "model": "jev-1.14.0", "latency_ms": 193, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 2505 ms = 판정 193 + 생성 1753 + 실행 35 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "1031", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.870", "retry_count": "1", "latency_ms": "1986"}
- 결과: 0행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, module_id, form_factor, capacity, read_speed, write_speed

```sql
SELECT m.*, s.*
FROM modules m
JOIN ssds s ON s.module_id = m.module_id
WHERE s.capacity BETWEEN 3840 AND 4096
  AND s.form_factor LIKE '%NVMe%'
ORDER BY m.price ASC
```

</details>

<details><summary><b>T16</b> 지포스 RTX 40 시리즈 그래픽카드 — pass · 결과 표 100개 · 잘림</summary>

- 의도: [10차 새 질문] L3 칩셋 회사·세대 표현
- 요청: `{"question": "지포스 RTX 40 시리즈 그래픽카드", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.73, "model": "jev-1.14.0", "latency_ms": 189, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 2118 ms = 판정 189 + 생성 1437 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "1032", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.730", "retry_count": "1", "latency_ms": "1632"}
- 결과: 100행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, g.chipset, g.memory_type, g.memory_capacity, g.length_mm, g.recommended_power, g.uses_16pin, g.pcie_8pin_count, g.ports FROM modules m JOIN graphic_cards g ON g.module_id = m.module_id WHERE g.chipset LIKE 'GeForce RTX 40%'
```

```json
[
 {
  "module_id": 451,
  "category_id": 4,
  "name": "MSI 지포스 RTX 4060 벤투스 2X 블랙 OC 8GB",
  "brand": "MSI",
  "price": 419000,
  "performance_score": 19478,
  "image_url": null,
  "chipset": "GeForce RTX 4060",
  "memory_type": "GDDR6",
  "memory_capacity": 8,
  "length_mm": 199,
  "recommended_power": 550,
  "uses_16pin": false,
  "pcie_8pin_count": 1,
  "ports": "HDMI 2.1 x1, DP 1.4a x3"
 },
 {
  "module_id": 452,
  "category_id": 4,
  "name": "GIGABYTE 지포스 RTX 4060 Ti EAGLE OC 8GB",
  "brand": "GIGABYTE",
  "price": 569000,
  "performance_score": 22594,
  "image_url": null,
  "chipset": "GeForce RTX 4060 Ti",
  "memory_type": "GDDR6",
  "memory_capacity": 8,
  "length_mm": 272,
  "recommended_power": 550,
  "uses_16pin": false,
  "pcie_8pin_count": 1,
  "ports": "HDMI 2.1 x2, DP 1.4a x2"
 },
 {
  "module_id": 453,
  "category_id": 4,
  "name": "ASUS TUF Gaming 지포스 RTX 4070 SUPER OC 12GB",
  "brand": "ASUS",
  "price": 949000,
  "performance_score": 29934,
  "image_url": null,
  "chipset": "GeForce RTX 4070 SUPER",
  "memory_type": "GDDR6X",
  "memory_capacity": 12,
  "length_mm": 301,
  "recommended_power": 650,
  "uses_16pin": true,
  "pcie_8pin_count": 2,
  "ports": "HDMI 2.1 x2, DP 1.4a x3"
 },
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
  "module_id": 459,
  "category_id": 4,
  "name": "GIGABYTE 지포스 RTX 4060 AORUS MASTER 8GB",
  "brand": "GIGABYTE",
  "price": 494000,
  "performance_score": 20007,
  "image_url": null,
  "chipset": "GeForce RTX 4060",
  "memory_type": "GDDR6",
  "memory_capacity": 8,
  "length_mm": 247,
  "recommended_power": 550,
  "uses_16pin": false,
  "pcie_8pin_count
```

</details>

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
