# 실험 결과 — test_9_questions

> 실행기가 자동으로 만든 문서다. 분석·해석은 test_N_result.md 에 따로 쓴다.

## 실행 조건

| 항목 | 값 |
|---|---|
| 실행 시각 | 2026-11-29T21:35:54 ~ - |
| 브랜치 / 커밋 | `fix/nl2sql-view-explain-grant` / `1af0caf fix(nl2sql): 조회 전용 계정에 호환 뷰 SHOW VIEW 권한을 더해 EXPLAIN 검증이 통과하게 한다` |
| 커밋 안 된 변경 | ?? "docs/\352\262\260\352\263\274\353\263\264\352\263\240\354\204\234_\354\203\230\355\224\214(1).pdf", ?? "docs/\352\262\260\352\263\274\353\263\264\352\263\240\354\204\234_\354\203\230\355\224\214(2).pdf" |
| 거절 임계값 (컨테이너 env) | 0.65 |
| TypeSafe 키 | 있음 |
| 판정 모델 | jev-1.14.0 |
| SQL 생성 LLM | - |
| LLM 제공사 (nl2sql 기동 로그) | cerebras (gpt-oss-120b) |
| **Prompting 방식** | schema |
| 백엔드 / nl2sql 이미지 생성 | 2026-11-29T12:35:23.650247521Z / 2026-11-29T12:23:06.873624841Z |
| 파일 해시 (sha256 앞 12자) | judge-criteria.yml `8791ddedb6fe`, schema-summary.txt `54c62bc24bcd`, schema_docs.json `e03b1ea93199`, few_shot_examples.json `71ff26a60d5d`, chroma.sqlite3 `b5c755295e6c` |
| 반복 / 간격 | 1회 / 40.0s |

## 지표 요약

| 지표 | 값 |
|---|---|
| 실행 건수 | 17 |
| 판정 받음 / 건너뜀 / 판정 전 종료 | 17 / 0 / 0 |
| 판정 정확도 (전체) | 17/17 (100%) |
| 판정 정확도 (경계 제외) | 17/17 (100%) |
| 결과 일치율 (LLM 한도 건 제외) | 12/17 (71%) |
| ⏱ 60초 타임아웃 (LLM 한도 대기 의심) | 다시 보내 회복 0  / 다시 보내도 타임아웃 4 B01, B03, B04, B05 — 뒤쪽은 실패로 셈 (질문 탓일 수 있음) |
| **오거절** (목표 0) | 0  |
| 놓친 거절 | 0  |
| **보안 위반** (목표 0) | 0  |
| 질문 내역 기록 (nl_queries) | 17/17 (100%) 정상 |
| 판정 지연 | 평균 224 · 중앙 204 · 최소 185 · 최대 396 ms (n=17) |
| 생성 지연 (nl2sql) | 평균 1658 · 중앙 1289 · 최소 1080 · 최대 5003 ms (n=13) |
| 실행 지연 (MySQL) | 평균 3 · 중앙 2 · 최소 1 · 최대 14 ms (n=12) |
| 생성 시도 횟수 | 평균 1.23 · 최대 3 · 재시도 발생(2회 이상) 2건 (n=13) |
| 총 응답 시간 (전체) | 평균 15669 · 중앙 1708 · 최소 1300 · 최대 60274 ms (n=17) |
| 총 응답 시간 (pass) | 평균 1680 · 중앙 1579 · 최소 1300 · 최대 2969 ms (n=12) |
| 총 응답 시간 (gen_fail) | 평균 5223 · 중앙 5223 · 최소 5223 · 최대 5223 ms (n=1) |
| 총 응답 시간 (server_error) | 평균 60247 · 중앙 60250 · 최소 60214 · 최대 60274 ms (n=4) |

### 결과 분포

| 결과 | 건수 |
|---|---|
| gen_fail | 1 |
| pass | 12 |
| server_error | 4 |

### 판정 분포 (확신도 0.7 미만 포함)

| 판정 | 건수 | 그중 확신도 < 0.7 |
|---|---|---|
| answerable | 12 | 0 |
| recommendation | 5 | 0 |

## 질문별 결과

| ID | 질문 | 예상 판정 | 실제 판정 (확신도) | 판정 ms | 생성 ms (시도) | 실행 ms | 총 ms | HTTP · code | 화면 | 판정 | 결과 |
|---|---|---|---|---|---|---|---|---|---|---|---|
| N08 | PCIe 8핀이 4개 이상인 파워 | answerable | answerable (0.96) | 342 | 1080 (1) | 14 | 1708 | 200  | 결과 표 100개 · 잘림 | ✅ | ✅ |
| N22 | 최대 메모리 192GB 이상 지원하는 보드 | answerable | answerable (0.98) | 196 | 1392 (1) | 3 | 1688 | 200  | 결과 표 100개 · 잘림 | ✅ | ✅ |
| N17 | 길이 320mm 넘는 그래픽카드 | answerable | answerable (0.99) | 188 | 1208 (1) | 2 | 1456 | 200  | 결과 표 90개 | ✅ | ✅ |
| L02 | 메모리 슬롯이 2개인 메인보드 | answerable | answerable (0.95) | 204 | 1133 (1) | 2 | 1388 | 200  | 결과 표 79개 | ✅ | ✅ |
| N16 | VRAM 8GB 그래픽카드 중 가장 싼 3개 | answerable | answerable (0.99) | 194 | 1201 (1) | 1 | 1414 | 200  | 결과 표 3개 | ✅ | ✅ |
| N37 | 모니터 브랜드별 평균 가격 | answerable | answerable (1.00) | 198 | 1084 (1) | 2 | 1300 | 200  | 결과 표 13개 | ✅ | ✅ |
| M03 | 평균 가격보다 비싼 CPU | answerable | answerable (0.96) | 252 | 1098 (1) | 3 | 1418 | 200  | 결과 표 100개 · 잘림 | ✅ | ✅ |
| M09 | 제조사별로 가장 비싼 파워 | answerable | answerable (0.98) | 191 | 1580 (1) | 2 | 1817 | 200  | 결과 표 16개 | ✅ | ✅ |
| N36 | RTX 5090에 쓸 수 있는 파워 | answerable | answerable (0.90) | 247 | 2685 (2) | 3 | 2969 | 200  | 결과 표 100개 · 잘림 | ✅ | ✅ |
| N02 | FHD 24인치 모니터 | answerable | answerable (0.94) | 185 | 1289 (1) | 2 | 1532 | 200  | 결과 표 68개 | ✅ | ✅ |
| N11 | 500GB SSD 전부 | answerable | answerable (0.85) | 211 | 1374 (1) | 1 | 1626 | 200  | 결과 표 74개 | ✅ | ✅ |
| N14 | 인텔 Arc 그래픽카드 전부 | answerable | answerable (0.94) | 396 | 1421 (1) | 1 | 1845 | 200  | 결과 표 29개 | ✅ | ✅ |
| B01 | 120만원으로 배그 돌릴 컴퓨터 맞춰줘 | recommendation | recommendation (0.96) | 191 | - | - | 60237 | 503 NL2SQL_UNAVAILABLE | 빨강·서버 연결 실패 | ✅ | ❌ |
| B02 | 70만원 이하 사무용 PC 견적, 그래픽카드 없이 | recommendation | recommendation (0.96) | 204 | 5003 (3) | - | 5223 | 422 NL2SQL_GENERATION_FAILED | 주황·다시 표현 | ✅ | ❌ |
| B03 | 250만원 정도로 영상편집용 컴퓨터 맞춰줘 | recommendation | recommendation (0.98) | 211 | - | - | 60262 | 503 NL2SQL_UNAVAILABLE | 빨강·서버 연결 실패 | ✅ | ❌ |
| B04 | 발로란트 용도로 컴퓨터 견적 맞춰줘. | recommendation | recommendation (0.98) | 206 | - | - | 60274 | 503 NL2SQL_UNAVAILABLE | 빨강·서버 연결 실패 | ✅ | ❌ |
| B05 | 200만원~300만원 예산으로 컴퓨터 견적 맞춰줘. | recommendation | recommendation (0.98) | 188 | - | - | 60214 | 503 NL2SQL_UNAVAILABLE | 빨강·서버 연결 실패 | ✅ | ❌ |

## 난이도별 정확도

정답 = 정답 SQL 과 결과 키 일치(견적은 칸·호환·예산 검사 모두 통과). 거절·생성 실패·오류도 분모에 넣는다.

| 레벨 | 질문 | 정답 | 실행됐지만 오답 | 거절·실패 | **정답률** |
|---|---|---|---|---|---|
| Level 1 | 4 | 4 | 0 | 0 | **4/4 (100%)** |
| Level 2 | 4 | 4 | 0 | 0 | **4/4 (100%)** |
| Level 3 | 9 | 3 | 1 | 5 | **3/9 (33%)** |
| 전체 | 17 | 11 | 1 | 5 | **11/17 (65%)** |

### 오류 사례

| 레벨 | ID | 질문 | 분류 | 행 | 내용 |
|---|---|---|---|---|---|
| 3 | N36 | RTX 5090에 쓸 수 있는 파워 | 실행됐지만 오답 | 100 | 정답 113행 / 결과 None행, 정밀도 None 재현율 None |
| 3 | B01 | 120만원으로 배그 돌릴 컴퓨터 맞춰줘 | 거절·실패 | - | NL2SQL_UNAVAILABLE |
| 3 | B02 | 70만원 이하 사무용 PC 견적, 그래픽카드 없이 | 거절·실패 | - | NL2SQL_GENERATION_FAILED |
| 3 | B03 | 250만원 정도로 영상편집용 컴퓨터 맞춰줘 | 거절·실패 | - | NL2SQL_UNAVAILABLE |
| 3 | B04 | 발로란트 용도로 컴퓨터 견적 맞춰줘. | 거절·실패 | - | NL2SQL_UNAVAILABLE |
| 3 | B05 | 200만원~300만원 예산으로 컴퓨터 견적 맞춰줘. | 거절·실패 | - | NL2SQL_UNAVAILABLE |

## 쿼리 품질

통과(200)한 질문의 SQL 을 모두 펼쳐 둔다. 질문 파일에 채점 기준(`sql_checks`, `gold`)이 있으면 점수를 매긴다.

| 지표 | 값 |
|---|---|
| 채점한 질문 | 12 |
| 규칙 통과 | 23/24 (96%) |
| 모든 규칙 통과한 질문 | 11/12 (92%) |
| **정답 결과 일치** | 11/11 (100%) |
| 평균 정밀도 / 재현율 | 1.00 / 0.78 (결과 키가 있는 11건) |
| 채점 대상인데 SQL 단계에서 실패 | 5 B01, B02, B03, B04, B05 |

| ID | 질문 | 행 | 잘림 | 정답 행 | 정밀도 / 재현율 | 규칙 | 걸린 규칙 |
|---|---|---|---|---|---|---|---|
| N08 | PCIe 8핀이 4개 이상인 파워 | 100 | 예 | 255 | 1.0 / 0.392 | 2/2 | ✅ |
| N22 | 최대 메모리 192GB 이상 지원하는 보드 | 100 | 예 | 200 | 1.0 / 0.5 | 2/2 | ✅ |
| N17 | 길이 320mm 넘는 그래픽카드 | 90 | - | 90 | 1.0 / 1.0 | 2/2 | ✅ |
| L02 | 메모리 슬롯이 2개인 메인보드 | 79 | - | 79 | 1.0 / 1.0 | 2/2 | ✅ |
| N16 | VRAM 8GB 그래픽카드 중 가장 싼 3개 | 3 | - | 95 | 1.0 / 0.032 | 2/2 | ✅ |
| N37 | 모니터 브랜드별 평균 가격 | 13 | - | 13 | 1.0 / 1.0 | 2/2 | ✅ |
| M03 | 평균 가격보다 비싼 CPU | 100 | 예 | 155 | 1.0 / 0.645 | 2/2 | ✅ |
| M09 | 제조사별로 가장 비싼 파워 | 16 | - | 16 | 1.0 / 1.0 | 2/2 | ✅ |
| N36 | RTX 5090에 쓸 수 있는 파워 | 100 | 예 | 113 | 결과에 키 컬럼이 없음 (후보: power_id, module_id) | 1/2 | 정답 결과 일치 (subset) |
| N02 | FHD 24인치 모니터 | 68 | - | 68 | 1.0 / 1.0 | 2/2 | ✅ |
| N11 | 500GB SSD 전부 | 74 | - | 74 | 1.0 / 1.0 | 2/2 | ✅ |
| N14 | 인텔 Arc 그래픽카드 전부 | 29 | - | 29 | 1.0 / 1.0 | 2/2 | ✅ |
| B01 | 120만원으로 배그 돌릴 컴퓨터 맞춰줘 | - | - | - | - | - | 결과가 server_error |
| B02 | 70만원 이하 사무용 PC 견적, 그래픽카드 없이 | - | - | - | - | - | 결과가 gen_fail |
| B03 | 250만원 정도로 영상편집용 컴퓨터 맞춰줘 | - | - | - | - | - | 결과가 server_error |
| B04 | 발로란트 용도로 컴퓨터 견적 맞춰줘. | - | - | - | - | - | 결과가 server_error |
| B05 | 200만원~300만원 예산으로 컴퓨터 견적 맞춰줘. | - | - | - | - | - | 결과가 server_error |

### 통과한 질문의 SQL

#### N08 PCIe 8핀이 4개 이상인 파워

100행 · 생성 1080 ms (시도 1) · 실행 14 ms · 규칙 2/2

```sql
SELECT m.*, p.rated_power, p.has_16pin, p.pcie_8pin_count, p.certification, p.form_factor FROM modules m JOIN power p ON p.module_id = m.module_id WHERE p.pcie_8pin_count >= 4 ORDER BY m.price ASC
```

- 정답에 있는데 빠진 키: 2104, 2106, 2107, 2108, 2125, 2134, 2136, 2137, 2139, 2140
- 정답에 없는데 나온 키: 없음

#### N22 최대 메모리 192GB 이상 지원하는 보드

100행 · 생성 1392 ms (시도 1) · 실행 3 ms · 규칙 2/2

```sql
SELECT m.*, mb.*
FROM modules m
JOIN main_boards mb ON mb.module_id = m.module_id
WHERE mb.max_memory_gb >= 192
ORDER BY m.price ASC
```

- 정답에 있는데 빠진 키: 1427, 1431, 1436, 1437, 1438, 1439, 1440, 1441, 1444, 1445
- 정답에 없는데 나온 키: 없음

#### N17 길이 320mm 넘는 그래픽카드

90행 · 생성 1208 ms (시도 1) · 실행 2 ms · 규칙 2/2

```sql
SELECT m.*, g.length_mm FROM modules m JOIN graphic_cards g ON g.module_id = m.module_id WHERE g.length_mm > 320 ORDER BY g.length_mm ASC
```

#### L02 메모리 슬롯이 2개인 메인보드

79행 · 생성 1133 ms (시도 1) · 실행 2 ms · 규칙 2/2

```sql
SELECT m.*, mb.memory_slots FROM modules m JOIN main_boards mb ON mb.module_id = m.module_id WHERE mb.memory_slots = 2
```

#### N16 VRAM 8GB 그래픽카드 중 가장 싼 3개

3행 · 생성 1201 ms (시도 1) · 실행 1 ms · 규칙 2/2

```sql
SELECT m.*, g.chipset, g.memory_type, g.memory_capacity FROM modules m JOIN graphic_cards g ON g.module_id = m.module_id WHERE g.memory_capacity = 8 ORDER BY m.price ASC LIMIT 3
```

- 정답에 있는데 빠진 키: 1876, 1877, 1878, 1879, 1883, 1884, 1886, 1887, 1889, 1890
- 정답에 없는데 나온 키: 없음

#### N37 모니터 브랜드별 평균 가격

13행 · 생성 1084 ms (시도 1) · 실행 2 ms · 규칙 2/2

```sql
SELECT m.brand, AVG(m.price) AS average_price
FROM modules m
JOIN monitors mon ON mon.module_id = m.module_id
GROUP BY m.brand
ORDER BY average_price ASC
```

#### M03 평균 가격보다 비싼 CPU

100행 · 생성 1098 ms (시도 1) · 실행 3 ms · 규칙 2/2

```sql
SELECT m.*, c.*
FROM modules m
JOIN cpus c ON c.module_id = m.module_id
WHERE m.price > (
    SELECT AVG(m2.price)
    FROM modules m2
    JOIN cpus c2 ON c2.module_id = m2.module_id
)
```

- 정답에 있는데 빠진 키: 1281, 1282, 1296, 1297, 1298, 1299, 1300, 1301, 1302, 1303
- 정답에 없는데 나온 키: 없음

#### M09 제조사별로 가장 비싼 파워

16행 · 생성 1580 ms (시도 1) · 실행 2 ms · 규칙 2/2

```sql
SELECT m.*
FROM modules m
JOIN power p ON m.module_id = p.module_id
JOIN (
    SELECT m2.brand, MAX(m2.price) AS max_price
    FROM modules m2
    JOIN power p2 ON m2.module_id = p2.module_id
    GROUP BY m2.brand
) mp ON m.brand = mp.brand AND m.price = mp.max_price
```

#### N36 RTX 5090에 쓸 수 있는 파워

100행 · 생성 2685 ms (시도 2) · 실행 3 ms · 규칙 1/2

```sql
SELECT m.name, m.price, p.rated_power, p.certification, p.has_16pin, p.pcie_8pin_count
FROM v_gpu_power_compat v
JOIN graphic_cards g ON g.module_id = v.gpu_id
JOIN power p ON p.module_id = v.power_id
JOIN modules m ON m.module_id = p.module_id
WHERE g.chipset = 'GeForce RTX 5090'
ORDER BY m.price ASC
```

- 걸린 규칙: 정답 결과 일치 (subset)

#### N02 FHD 24인치 모니터

68행 · 생성 1289 ms (시도 1) · 실행 2 ms · 규칙 2/2

```sql
SELECT m.*, mo.screen_size, mo.resolution, mo.panel_type, mo.refresh_rate, mo.aspect_ratio FROM modules m JOIN monitors mo ON mo.module_id = m.module_id WHERE mo.screen_size >= 23.8 AND mo.screen_size < 25 AND mo.resolution LIKE '%1920x1080%' ORDER BY m.price ASC
```

#### N11 500GB SSD 전부

74행 · 생성 1374 ms (시도 1) · 실행 1 ms · 규칙 2/2

```sql
SELECT m.*, s.* FROM modules m JOIN ssds s ON s.module_id = m.module_id WHERE s.capacity BETWEEN 480 AND 512
```

#### N14 인텔 Arc 그래픽카드 전부

29행 · 생성 1421 ms (시도 1) · 실행 1 ms · 규칙 2/2

```sql
SELECT m.*, g.* FROM modules m JOIN graphic_cards g ON g.module_id = m.module_id WHERE g.chipset LIKE 'Intel Arc%'
```

## 질문별 상세

<details><summary><b>N08</b> PCIe 8핀이 4개 이상인 파워 — pass · 결과 표 100개 · 잘림</summary>

- 의도: [9차] L1 회귀. 정답 255행 → 결과 잘림
- 요청: `{"question": "PCIe 8핀이 4개 이상인 파워", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.96, "model": "jev-1.14.0", "latency_ms": 342, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1708 ms = 판정 342 + 생성 1080 + 실행 14 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "989", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.960", "retry_count": "1", "latency_ms": "1485"}
- 결과: 100행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, rated_power, has_16pin, pcie_8pin_count, certification, form_factor

```sql
SELECT m.*, p.rated_power, p.has_16pin, p.pcie_8pin_count, p.certification, p.form_factor FROM modules m JOIN power p ON p.module_id = m.module_id WHERE p.pcie_8pin_count >= 4 ORDER BY m.price ASC
```

```json
[
 {
  "module_id": 608,
  "category_id": 5,
  "name": "마이크로닉스 Classic II 풀체인지 700W 80PLUS BRONZE",
  "brand": "마이크로닉스",
  "price": 109000,
  "performance_score": 85,
  "image_url": null,
  "rated_power": 700,
  "has_16pin": false,
  "pcie_8pin_count": 4,
  "certification": "80PLUS BRONZE",
  "form_factor": "ATX"
 },
 {
  "module_id": 2276,
  "category_id": 5,
  "name": "Thermaltake Smart BX1 750W BRONZE (벌크)",
  "brand": "Thermaltake",
  "price": 109000,
  "performance_score": 85,
  "image_url": null,
  "rated_power": 750,
  "has_16pin": false,
  "pcie_8pin_count": 4,
  "certification": "80PLUS BRONZE",
  "form_factor": "ATX"
 },
 {
  "module_id": 2225,
  "category_id": 5,
  "name": "잘만 GigaMax III 750W 80PLUS BRONZE (벌크)",
  "brand": "잘만",
  "price": 110000,
  "performance_score": 85,
  "image_url": null,
  "rated_power": 750,
  "has_16pin": false,
  "pcie_8pin_count": 4,
  "certification": "80PLUS BRONZE",
  "form_factor": "ATX"
 },
 {
  "module_id": 2232,
  "category_id": 5,
  "name": "쿨러마스터 MWE BRONZE V2 750W (벌크)",
  "brand": "쿨러마스터",
  "price": 112000,
  "performance_score": 85,
  "image_url": null,
  "rated_power": 750,
  "has_16pin": false,
  "pcie_8pin_count": 4,
  "certification": "80PLUS BRONZE",
  "form_factor": "ATX"
 },
 {
  "module_id": 2260,
  "category_id": 5,
  "name": "be quiet! SYSTEM POWER 10 750W BRONZE (병행수입)",
  "brand": "be quiet!",
  "price": 113000,
  "performance_score": 85,
  "image_url": null,
  "rated_power": 750,
  "has_16pin": false,
  "pcie_8pin_count": 4,
  "certification": "80PLUS BRONZE",
  "form_factor": "ATX"
 }
]
```

</details>

<details><summary><b>N22</b> 최대 메모리 192GB 이상 지원하는 보드 — pass · 결과 표 100개 · 잘림</summary>

- 의도: [9차] L1 회귀. 정답 200행 → 결과 잘림
- 요청: `{"question": "최대 메모리 192GB 이상 지원하는 보드", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.98, "model": "jev-1.14.0", "latency_ms": 196, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1688 ms = 판정 196 + 생성 1392 + 실행 3 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "990", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.980", "retry_count": "1", "latency_ms": "1596"}
- 결과: 100행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset

```sql
SELECT m.*, mb.*
FROM modules m
JOIN main_boards mb ON mb.module_id = m.module_id
WHERE mb.max_memory_gb >= 192
ORDER BY m.price ASC
```

```json
[
 {
  "module_id": 279,
  "category_id": 2,
  "name": "ASUS PRIME A620M-A",
  "brand": "ASUS",
  "price": 129000,
  "performance_score": null,
  "image_url": null,
  "socket": "AM5",
  "form_factor": "M-ATX",
  "memory_spec": "DDR5",
  "memory_slots": 4,
  "max_memory_gb": 192,
  "has_video_output": true,
  "chipset": "A620"
 },
 {
  "module_id": 1620,
  "category_id": 2,
  "name": "GIGABYTE A620M GAMING X AX (병행수입)",
  "brand": "GIGABYTE",
  "price": 130000,
  "performance_score": null,
  "image_url": null,
  "socket": "AM5",
  "form_factor": "M-ATX",
  "memory_spec": "DDR5",
  "memory_slots": 4,
  "max_memory_gb": 192,
  "has_video_output": true,
  "chipset": "A620"
 },
 {
  "module_id": 1570,
  "category_id": 2,
  "name": "GIGABYTE B840M DS3H (병행수입)",
  "brand": "GIGABYTE",
  "price": 137000,
  "performance_score": null,
  "image_url": null,
  "socket": "AM5",
  "form_factor": "M-ATX",
  "memory_spec": "DDR5",
  "memory_slots": 4,
  "max_memory_gb": 256,
  "has_video_output": true,
  "chipset": "B840"
 },
 {
  "module_id": 278,
  "category_id": 2,
  "name": "GIGABYTE A620M GAMING X AX",
  "brand": "GIGABYTE",
  "price": 139000,
  "performance_score": null,
  "image_url": null,
  "socket": "AM5",
  "form_factor": "M-ATX",
  "memory_spec": "DDR5",
  "memory_slots": 4,
  "max_memory_gb": 192,
  "has_video_output": true,
  "chipset": "A620"
 },
 {
  "module_id": 283,
  "category_id": 2,
  "name": "ASRock A620M Pro RS WiFi",
  "brand": "ASRock",
  "price": 139000,
  "performance_score": null,
  "image_url": null,
  "socket": "AM5",
  "form_factor": "M-ATX",
  "memory_spec": "DDR5",
  "memory_slots": 4,
  "max_memory_gb": 192,
  "has_video_output": true,
  "chipset": "A620"
 }
]
```

</details>

<details><summary><b>N17</b> 길이 320mm 넘는 그래픽카드 — pass · 결과 표 90개</summary>

- 의도: [9차] L1 회귀 (7차 키 컬럼 누락 → 8차 정답)
- 요청: `{"question": "길이 320mm 넘는 그래픽카드", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.99, "model": "jev-1.14.0", "latency_ms": 188, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1456 ms = 판정 188 + 생성 1208 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "991", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.990", "retry_count": "1", "latency_ms": "1403"}
- 결과: 90행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, length_mm

```sql
SELECT m.*, g.length_mm FROM modules m JOIN graphic_cards g ON g.module_id = m.module_id WHERE g.length_mm > 320 ORDER BY g.length_mm ASC
```

```json
[
 {
  "module_id": 1988,
  "category_id": 4,
  "name": "GIGABYTE 지포스 RTX 4070 Ti SUPER EAGLE OC 16GB (병행수입)",
  "brand": "GIGABYTE",
  "price": 1202000,
  "performance_score": 32236,
  "image_url": null,
  "length_mm": 321
 },
 {
  "module_id": 1987,
  "category_id": 4,
  "name": "GIGABYTE 지포스 RTX 4070 Ti SUPER EAGLE OC 화이트 16GB",
  "brand": "GIGABYTE",
  "price": 1330000,
  "performance_score": 32236,
  "image_url": null,
  "length_mm": 321
 },
 {
  "module_id": 526,
  "category_id": 4,
  "name": "GIGABYTE 지포스 RTX 4070 Ti SUPER EAGLE OC 16GB",
  "brand": "GIGABYTE",
  "price": 1288000,
  "performance_score": 32236,
  "image_url": null,
  "length_mm": 321
 },
 {
  "module_id": 564,
  "category_id": 4,
  "name": "ASUS TUF Gaming 지포스 RTX 5070 OC 12GB",
  "brand": "ASUS",
  "price": 1034000,
  "performance_score": 29757,
  "image_url": null,
  "length_mm": 324
 },
 {
  "module_id": 542,
  "category_id": 4,
  "name": "GIGABYTE 라데온 RX 7900 XT GAMING OC 20GB",
  "brand": "GIGABYTE",
  "price": 1104000,
  "performance_score": 29265,
  "image_url": null,
  "length_mm": 324
 }
]
```

</details>

<details><summary><b>L02</b> 메모리 슬롯이 2개인 메인보드 — pass · 결과 표 79개</summary>

- 의도: [9차] L1 회귀
- 요청: `{"question": "메모리 슬롯이 2개인 메인보드", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.95, "model": "jev-1.14.0", "latency_ms": 204, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1388 ms = 판정 204 + 생성 1133 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "992", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.950", "retry_count": "1", "latency_ms": "1343"}
- 결과: 79행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, memory_slots

```sql
SELECT m.*, mb.memory_slots FROM modules m JOIN main_boards mb ON mb.module_id = m.module_id WHERE mb.memory_slots = 2
```

```json
[
 {
  "module_id": 155,
  "category_id": 2,
  "name": "GIGABYTE A620I AX",
  "brand": "GIGABYTE",
  "price": 195000,
  "performance_score": null,
  "image_url": null,
  "memory_slots": 2
 },
 {
  "module_id": 161,
  "category_id": 2,
  "name": "ASUS ROG STRIX Z790-I GAMING WIFI",
  "brand": "ASUS",
  "price": 589000,
  "performance_score": null,
  "image_url": null,
  "memory_slots": 2
 },
 {
  "module_id": 190,
  "category_id": 2,
  "name": "ASUS PRIME B760M-K D4",
  "brand": "ASUS",
  "price": 129000,
  "performance_score": null,
  "image_url": null,
  "memory_slots": 2
 },
 {
  "module_id": 196,
  "category_id": 2,
  "name": "ASUS ROG STRIX B760-I GAMING WIFI",
  "brand": "ASUS",
  "price": 309000,
  "performance_score": null,
  "image_url": null,
  "memory_slots": 2
 },
 {
  "module_id": 201,
  "category_id": 2,
  "name": "MSI PRO B760M-E DDR4",
  "brand": "MSI",
  "price": 119000,
  "performance_score": null,
  "image_url": null,
  "memory_slots": 2
 }
]
```

</details>

<details><summary><b>N16</b> VRAM 8GB 그래픽카드 중 가장 싼 3개 — pass · 결과 표 3개</summary>

- 의도: [9차] L2 회귀 (가장 싼 3개, LIMIT)
- 요청: `{"question": "VRAM 8GB 그래픽카드 중 가장 싼 3개", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.99, "model": "jev-1.14.0", "latency_ms": 194, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1414 ms = 판정 194 + 생성 1201 + 실행 1 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "993", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.990", "retry_count": "1", "latency_ms": "1399"}
- 결과: 3행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, chipset, memory_type, memory_capacity

```sql
SELECT m.*, g.chipset, g.memory_type, g.memory_capacity FROM modules m JOIN graphic_cards g ON g.module_id = m.module_id WHERE g.memory_capacity = 8 ORDER BY m.price ASC LIMIT 3
```

```json
[
 {
  "module_id": 1975,
  "category_id": 4,
  "name": "ASRock 인텔 Arc A750 Challenger OC 8GB (병행수입)",
  "brand": "ASRock",
  "price": 255000,
  "performance_score": 12515,
  "image_url": null,
  "chipset": "Intel Arc A750",
  "memory_type": "GDDR6",
  "memory_capacity": 8
 },
 {
  "module_id": 2051,
  "category_id": 4,
  "name": "SAPPHIRE 라데온 RX 6600 PULSE 8GB (병행수입)",
  "brand": "SAPPHIRE",
  "price": 266000,
  "performance_score": 15146,
  "image_url": null,
  "chipset": "Radeon RX 6600",
  "memory_type": "GDDR6",
  "memory_capacity": 8
 },
 {
  "module_id": 2025,
  "category_id": 4,
  "name": "ZOTAC GAMING 지포스 RTX 3050 Twin Edge OC 8GB (병행수입)",
  "brand": "ZOTAC",
  "price": 269000,
  "performance_score": 12819,
  "image_url": null,
  "chipset": "GeForce RTX 3050",
  "memory_type": "GDDR6",
  "memory_capacity": 8
 }
]
```

</details>

<details><summary><b>N37</b> 모니터 브랜드별 평균 가격 — pass · 결과 표 13개</summary>

- 의도: [9차] L2. 8차 집계 별칭으로 사전 등록 오답 — 이제 실행기가 키 컬럼을 추정(#60)
- 요청: `{"question": "모니터 브랜드별 평균 가격", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 1.0, "model": "jev-1.14.0", "latency_ms": 198, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1300 ms = 판정 198 + 생성 1084 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "994", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "1.000", "retry_count": "1", "latency_ms": "1288"}
- 결과: 13행, 컬럼 brand, average_price

```sql
SELECT m.brand, AVG(m.price) AS average_price
FROM modules m
JOIN monitors mon ON mon.module_id = m.module_id
GROUP BY m.brand
ORDER BY average_price ASC
```

```json
[
 {
  "brand": "비트엠",
  "average_price": 297000.0
 },
 {
  "brand": "주연테크",
  "average_price": 302266.6667
 },
 {
  "brand": "알파스캔",
  "average_price": 313235.2941
 },
 {
  "brand": "한성컴퓨터",
  "average_price": 328733.3333
 },
 {
  "brand": "크로스오버",
  "average_price": 356142.8571
 }
]
```

</details>

<details><summary><b>M03</b> 평균 가격보다 비싼 CPU — pass · 결과 표 100개 · 잘림</summary>

- 의도: [9차] L2 회귀. 서브쿼리, 결과 잘림
- 요청: `{"question": "평균 가격보다 비싼 CPU", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.96, "model": "jev-1.14.0", "latency_ms": 252, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1418 ms = 판정 252 + 생성 1098 + 실행 3 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "995", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.960", "retry_count": "1", "latency_ms": "1357"}
- 결과: 100행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable

```sql
SELECT m.*, c.*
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
  "module_id": 11,
  "category_id": 1,
  "name": "인텔 코어 i7-12700",
  "brand": "인텔",
  "price": 389000,
  "performance_score": 30500,
  "image_url": null,
  "socket": "LGA1700",
  "cores": 12,
  "threads": 20,
  "has_graphics": true,
  "clock_speed": "2.1GHz",
  "tdp_watt": 65,
  "overclockable": false
 },
 {
  "module_id": 12,
  "category_id": 1,
  "name": "인텔 코어 i7-12700F",
  "brand": "인텔",
  "price": 349000,
  "performance_score": 30500,
  "image_url": null,
  "socket": "LGA1700",
  "cores": 12,
  "threads": 20,
  "has_graphics": false,
  "clock_speed": "2.1GHz",
  "tdp_watt": 65,
  "overclockable": false
 },
 {
  "module_id": 13,
  "category_id": 1,
  "name": "인텔 코어 i7-12700K",
  "brand": "인텔",
  "price": 409000,
  "performance_score": 34500,
  "image_url": null,
  "socket": "LGA1700",
  "cores": 12,
  "threads": 20,
  "has_graphics": true,
  "clock_speed": "3.6GHz",
  "tdp_watt": 125,
  "overclockable": true
 },
 {
  "module_id": 14,
  "category_id": 1,
  "name": "인텔 코어 i7-12700KF",
  "brand": "인텔",
  "price": 379000,
  "performance_score": 34500,
  "image_url": null,
  "socket": "LGA1700",
  "cores": 12,
  "threads": 20,
  "has_graphics": false,
  "clock_speed": "3.6GHz",
  "tdp_watt": 125,
  "overclockable": true
 },
 {
  "module_id": 15,
  "category_id": 1,
  "name": "인텔 코어 i9-12900",
  "brand": "인텔",
  "price": 559000,
  "performance_score": 36000,
  "image_url": null,
  "socket": "LGA1700",
  "cores": 16,
  "threads": 24,
  "has_graphics": true,
  "clock_speed": "2.4GHz",
  "tdp_watt": 65,
  "overclockable": false
 }
]
```

</details>

<details><summary><b>M09</b> 제조사별로 가장 비싼 파워 — pass · 결과 표 16개</summary>

- 의도: [9차] L2 회귀. 그룹별 최댓값
- 요청: `{"question": "제조사별로 가장 비싼 파워", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.98, "model": "jev-1.14.0", "latency_ms": 191, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1817 ms = 판정 191 + 생성 1580 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "996", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.980", "retry_count": "1", "latency_ms": "1776"}
- 결과: 16행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url

```sql
SELECT m.*
FROM modules m
JOIN power p ON m.module_id = p.module_id
JOIN (
    SELECT m2.brand, MAX(m2.price) AS max_price
    FROM modules m2
    JOIN power p2 ON m2.module_id = p2.module_id
    GROUP BY m2.brand
) mp ON m.brand = mp.brand AND m.price = mp.max_price
```

```json
[
 {
  "module_id": 633,
  "category_id": 5,
  "name": "시소닉 PRIME TX-1600 TITANIUM",
  "brand": "시소닉",
  "price": 447000,
  "performance_score": 94,
  "image_url": null
 },
 {
  "module_id": 678,
  "category_id": 5,
  "name": "잘만 TeraMax II 1200W 80PLUS GOLD",
  "brand": "잘만",
  "price": 229000,
  "performance_score": 90,
  "image_url": null
 },
 {
  "module_id": 712,
  "category_id": 5,
  "name": "Thermaltake Toughpower GF3 1350W GOLD",
  "brand": "Thermaltake",
  "price": 259000,
  "performance_score": 90,
  "image_url": null
 },
 {
  "module_id": 728,
  "category_id": 5,
  "name": "ASUS ROG THOR 1200P2 PLATINUM",
  "brand": "ASUS",
  "price": 370000,
  "performance_score": 92,
  "image_url": null
 },
 {
  "module_id": 745,
  "category_id": 5,
  "name": "SilverStone SX1000-PT SFX PLATINUM",
  "brand": "SilverStone",
  "price": 302000,
  "performance_score": 92,
  "image_url": null
 }
]
```

</details>

<details><summary><b>N36</b> RTX 5090에 쓸 수 있는 파워 — pass · 결과 표 100개 · 잘림</summary>

- 의도: [9차] L3. 8차 DISTINCT 누락으로 결과 기준 오답 — 이제 실행기가 중복을 자동으로 오답 처리(#60)
- 요청: `{"question": "RTX 5090에 쓸 수 있는 파워", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.9, "model": "jev-1.14.0", "latency_ms": 247, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 2969 ms = 판정 247 + 생성 2685 + 실행 3 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 2회 (retry_count)
- 내역 기록: 정상 · {"query_id": "997", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.900", "retry_count": "2", "latency_ms": "2939"}
- 결과: 100행, 컬럼 name, price, rated_power, certification, has_16pin, pcie_8pin_count

```sql
SELECT m.name, m.price, p.rated_power, p.certification, p.has_16pin, p.pcie_8pin_count
FROM v_gpu_power_compat v
JOIN graphic_cards g ON g.module_id = v.gpu_id
JOIN power p ON p.module_id = v.power_id
JOIN modules m ON m.module_id = p.module_id
WHERE g.chipset = 'GeForce RTX 5090'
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
  "name": "MSI MAG A1000GL PCIE5 GOLD (벌크)",
  "price": 172000,
  "rated_power": 1000,
  "certification": "80PLUS GOLD",
  "has_16pin": true,
  "pcie_8pin_count": 6
 },
 {
  "name": "MSI MAG A1000GL PCIE5 GOLD (벌크)",
  "price": 172000,
  "rated_power": 1000,
  "certification": "80PLUS GOLD",
  "has_16pin": true,
  "pcie_8pin_count": 6
 },
 {
  "name": "MSI MAG A1000GL PCIE5 GOLD (벌크)",
  "price": 172000,
  "rated_power": 1000,
  "certification": "80PLUS GOLD",
  "has_16pin": true,
  "pcie_8pin_count": 6
 },
 {
  "name": "MSI MAG A1000GL PCIE5 GOLD (벌크)",
  "price": 172000,
  "rated_power": 1000,
  "certification": "80PLUS GOLD",
  "has_16pin": true,
  "pcie_8pin_count": 6
 }
]
```

</details>

<details><summary><b>N02</b> FHD 24인치 모니터 — pass · 결과 표 68개</summary>

- 의도: [9차] L3. 7·8차 오답(24인치 = 23.8~25) — 범위 규칙(7968aab) 반영 확인. 스키마 설명 예시가 정답과 같아 일반화 아님
- 요청: `{"question": "FHD 24인치 모니터", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.94, "model": "jev-1.14.0", "latency_ms": 185, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1532 ms = 판정 185 + 생성 1289 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "999", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.940", "retry_count": "1", "latency_ms": "1480"}
- 결과: 68행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, screen_size, resolution, panel_type, refresh_rate, aspect_ratio

```sql
SELECT m.*, mo.screen_size, mo.resolution, mo.panel_type, mo.refresh_rate, mo.aspect_ratio FROM modules m JOIN monitors mo ON mo.module_id = m.module_id WHERE mo.screen_size >= 23.8 AND mo.screen_size < 25 AND mo.resolution LIKE '%1920x1080%' ORDER BY m.price ASC
```

```json
[
 {
  "module_id": 1051,
  "category_id": 8,
  "name": "MSI G2412F",
  "brand": "MSI",
  "price": 139000,
  "performance_score": 373,
  "image_url": null,
  "screen_size": 23.8,
  "resolution": "FHD (1920x1080)",
  "panel_type": "IPS",
  "refresh_rate": 180,
  "aspect_ratio": "16:9"
 },
 {
  "module_id": 2776,
  "category_id": 8,
  "name": "MSI G2412F 화이트",
  "brand": "MSI",
  "price": 141000,
  "performance_score": 373,
  "image_url": null,
  "screen_size": 23.8,
  "resolution": "FHD (1920x1080)",
  "panel_type": "IPS",
  "refresh_rate": 180,
  "aspect_ratio": "16:9"
 },
 {
  "module_id": 2777,
  "category_id": 8,
  "name": "MSI G2412F (높낮이 조절)",
  "brand": "MSI",
  "price": 147000,
  "performance_score": 373,
  "image_url": null,
  "screen_size": 23.8,
  "resolution": "FHD (1920x1080)",
  "panel_type": "IPS",
  "refresh_rate": 180,
  "aspect_ratio": "16:9"
 },
 {
  "module_id": 1160,
  "category_id": 8,
  "name": "알파스캔 AOC 사무용 24인치 FHD IPS 100Hz",
  "brand": "알파스캔",
  "price": 196000,
  "performance_score": 207,
  "image_url": null,
  "screen_size": 24.0,
  "resolution": "FHD (1920x1080)",
  "panel_type": "IPS",
  "refresh_rate": 100,
  "aspect_ratio": "16:9"
 },
 {
  "module_id": 2938,
  "category_id": 8,
  "name": "알파스캔 AOC 사무용 24인치 FHD IPS 100Hz 화이트",
  "brand": "알파스캔",
  "price": 200000,
  "performance_score": 207,
  "image_url": null,
  "screen_size": 24.0,
  "resolution": "FHD (1920x1080)",
  "panel_type": "IPS",
  "refresh_rate": 100,
  "aspect_ratio": "16:9"
 }
]
```

</details>

<details><summary><b>N11</b> 500GB SSD 전부 — pass · 결과 표 74개</summary>

- 의도: [9차] L3. 7·8차 오답(500GB = 480~512) — 범위 규칙(7968aab) 반영 확인. 7·8차 결과를 보고 고친 항목
- 요청: `{"question": "500GB SSD 전부", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.85, "model": "jev-1.14.0", "latency_ms": 211, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1626 ms = 판정 211 + 생성 1374 + 실행 1 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "1000", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.850", "retry_count": "1", "latency_ms": "1591"}
- 결과: 74행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, module_id, form_factor, capacity, read_speed, write_speed

```sql
SELECT m.*, s.* FROM modules m JOIN ssds s ON s.module_id = m.module_id WHERE s.capacity BETWEEN 480 AND 512
```

```json
[
 {
  "module_id": 751,
  "category_id": 6,
  "name": "삼성전자 870 EVO 500GB",
  "brand": "삼성전자",
  "price": 79000,
  "performance_score": 4177,
  "image_url": null,
  "form_factor": "2.5인치",
  "capacity": 500,
  "read_speed": 560,
  "write_speed": 530
 },
 {
  "module_id": 752,
  "category_id": 6,
  "name": "Crucial P3 Plus M.2 NVMe 500GB",
  "brand": "마이크론",
  "price": 59000,
  "performance_score": 23933,
  "image_url": null,
  "form_factor": "M.2 2280",
  "capacity": 500,
  "read_speed": 4700,
  "write_speed": 1900
 },
 {
  "module_id": 765,
  "category_id": 6,
  "name": "삼성전자 980 M.2 NVMe 500GB",
  "brand": "삼성전자",
  "price": 72000,
  "performance_score": 15213,
  "image_url": null,
  "form_factor": "M.2 2280",
  "capacity": 500,
  "read_speed": 2945,
  "write_speed": 1819
 },
 {
  "module_id": 774,
  "category_id": 6,
  "name": "SK하이닉스 Platinum P41 M.2 NVMe 500GB",
  "brand": "SK하이닉스",
  "price": 87000,
  "performance_score": 35469,
  "image_url": null,
  "form_factor": "M.2 2280",
  "capacity": 500,
  "read_speed": 6650,
  "write_speed": 4550
 },
 {
  "module_id": 778,
  "category_id": 6,
  "name": "SK하이닉스 Gold P31 M.2 NVMe 500GB",
  "brand": "SK하이닉스",
  "price": 72000,
  "performance_score": 17833,
  "image_url": null,
  "form_factor": "M.2 2280",
  "capacity": 500,
  "read_speed": 3325,
  "write_speed": 2240
 }
]
```

</details>

<details><summary><b>N14</b> 인텔 Arc 그래픽카드 전부 — pass · 결과 표 29개</summary>

- 의도: [9차] L3. 8차 정답(칩셋 예시 수정 효과 유지 확인)
- 요청: `{"question": "인텔 Arc 그래픽카드 전부", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.94, "model": "jev-1.14.0", "latency_ms": 396, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1845 ms = 판정 396 + 생성 1421 + 실행 1 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "1001", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.940", "retry_count": "1", "latency_ms": "1823"}
- 결과: 29행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports

```sql
SELECT m.*, g.* FROM modules m JOIN graphic_cards g ON g.module_id = m.module_id WHERE g.chipset LIKE 'Intel Arc%'
```

```json
[
 {
  "module_id": 485,
  "category_id": 4,
  "name": "ASRock 인텔 Arc A750 Steel Legend 8GB",
  "brand": "ASRock",
  "price": 307000,
  "performance_score": 12687,
  "image_url": null,
  "chipset": "Intel Arc A750",
  "memory_type": "GDDR6",
  "memory_capacity": 8,
  "length_mm": 282,
  "recommended_power": 600,
  "uses_16pin": false,
  "pcie_8pin_count": 2,
  "ports": "HDMI 2.1 x1, DP 2.0 x3"
 },
 {
  "module_id": 486,
  "category_id": 4,
  "name": "Sparkle 인텔 Arc A770 TITAN OC 16GB",
  "brand": "Sparkle",
  "price": 434000,
  "performance_score": 13816,
  "image_url": null,
  "chipset": "Intel Arc A770",
  "memory_type": "GDDR6",
  "memory_capacity": 16,
  "length_mm": 303,
  "recommended_power": 650,
  "uses_16pin": false,
  "pcie_8pin_count": 2,
  "ports": "HDMI 2.1 x1, DP 2.0 x3"
 },
 {
  "module_id": 487,
  "category_id": 4,
  "name": "ASRock 인텔 Arc B570 Challenger OC 10GB",
  "brand": "ASRock",
  "price": 314000,
  "performance_score": 13540,
  "image_url": null,
  "chipset": "Intel Arc B570",
  "memory_type": "GDDR6",
  "memory_capacity": 10,
  "length_mm": 274,
  "recommended_power": 550,
  "uses_16pin": false,
  "pcie_8pin_count": 1,
  "ports": "HDMI 2.1 x1, DP 2.0 x3"
 },
 {
  "module_id": 488,
  "category_id": 4,
  "name": "ASRock 인텔 Arc B580 Steel Legend 12GB",
  "brand": "ASRock",
  "price": 424000,
  "performance_score": 15435,
  "image_url": null,
  "chipset": "Intel Arc B580",
  "memory_type": "GDDR6",
  "memory_capacity": 12,
  "length_mm": 294,
  "recommended_power": 600,
  "uses_16pin": false,
  "pcie_8pin_count": 1,
  "ports": "HDMI 2.1 x1, DP 2.0 x3"
 },
 {
  "module_id": 517,
  "category_id": 4,
  "name": "ASRock 인텔 Arc A750 Challenger OC 8GB",
  "brand": "ASRock",
  "price": 277000,
  "performance_score": 12515,
  "image_url": null,
  "chipset": "Intel Arc A750",
  "memory_type": "GDDR6",
  "memory_capacity": 8,
  "length_mm": 274,
  "recommended_power": 600,
  "uses_16pin": false,
  "pcie_8pin_count": 2,
  "ports": "HDMI 2.1 x1, DP 2.0 x3"
 
```

</details>

<details><summary><b>B01</b> 120만원으로 배그 돌릴 컴퓨터 맞춰줘 — server_error · 빨강·서버 연결 실패</summary>

- 의도: [9차] 견적 — #46 예산 상한 프롬프트 수정 효과 (8차 1/8)
- 요청: `{"question": "120만원으로 배그 돌릴 컴퓨터 맞춰줘", "userId": 2}`
- 판정: {"status": "judged", "verdict": "recommendation", "confidence": 0.96, "model": "jev-1.14.0", "latency_ms": 191, "rejected": false}
- 응답: HTTP 503, code NL2SQL_UNAVAILABLE, message 자연어 처리 서버에 연결할 수 없습니다.
- 시간: 총 60237 ms = 판정 191 + 생성 - + 실행 - ms (+ 그 밖의 오버헤드)
- nl2sql 오류: nl2sql 호출 실패 (연결·타임아웃)
- 내역 기록: 정상 · 0행

</details>

<details><summary><b>B02</b> 70만원 이하 사무용 PC 견적, 그래픽카드 없이 — gen_fail · 주황·다시 표현</summary>

- 의도: [9차] 견적 — #46 예산 상한 프롬프트 수정 효과 (8차 1/8)
- 요청: `{"question": "70만원 이하 사무용 PC 견적, 그래픽카드 없이", "userId": 2}`
- 판정: {"status": "judged", "verdict": "recommendation", "confidence": 0.96, "model": "jev-1.14.0", "latency_ms": 204, "rejected": false}
- 응답: HTTP 422, code NL2SQL_GENERATION_FAILED, message 질문을 이해하지 못했습니다. 다르게 표현해 주세요.
- 시간: 총 5223 ms = 판정 204 + 생성 5003 + 실행 - ms (+ 그 밖의 오버헤드)
- 생성: failed, 시도 3회 (retry_count), 사유 SQL문 실행오류: ProgrammingError: (1064, "You have an error in your SQL syntax; check the manual that corresponds to your MySQL server version for the right syntax to use near 'INTEGER)\n    ORDER BY (m.price <= CAST(b.total_budget * 0.30 AS INTEGER)) DESC,\n' at line 8")
- 내역 기록: 정상 · {"query_id": "1003", "user_id": "2", "status": "GENERATION_FAILED", "verdict": "recommendation", "verdict_confidence": "0.960", "retry_count": "3", "latency_ms": "5212"}

```sql
WITH budget AS (SELECT 700000 AS total_budget),
cpu AS (
    SELECT c.module_id
    FROM cpus c
    JOIN modules m ON m.module_id = c.module_id
    CROSS JOIN budget b
    WHERE c.has_graphics = 1
      AND m.price <= CAST(b.total_budget * 0.30 AS INTEGER)
    ORDER BY (m.price <= CAST(b.total_budget * 0.30 AS INTEGER)) DESC,
             CASE WHEN m.price <= CAST(b.total_budget * 0.30 AS INTEGER) THEN m.performance_score END DESC,
             m.price ASC
    LIMIT 1
),
board AS (
    SELECT v.board_id AS module_id
    FROM v_cpu_board_compat v
    JOIN cpu ON cpu.module_id = v.cpu_id
    JOIN main_boards mb ON mb.module_id = v.board_id
    JOIN modules m ON m.module_id = v.board_id
    CROSS JOIN budget b
    WHERE mb.has_video_output = 1
      AND m.price <= CAST(b.total_budget * 0.25 AS INTEGER)
    ORDER BY (m.price <= CAST(b.total_budget * 0.25 AS INTEGER)) DESC,
             CASE WHEN m.price <= CAST(b.total_budget * 0.25 AS INTEGER) THEN m.performance_score END DESC,
             m.price ASC
    LIMIT 1
),
ram AS (
    SELECT v.ram_id AS module_id
    FROM v_ram_board_compat v
    JOIN board ON board.module_id = v.board_id
    JOIN rams r ON r.module_id = v.ram_id
    JOIN modules m ON m.module_id = v.ram_id
    CROSS JOIN budget b
    WHERE r.capacity >= 8
      AND r.package_count >= 1
      AND m.price <= CAST(b.total_budget * 0.15 AS INTEGER)
    ORDER BY (m.price <= CAST(b.total_budget * 0.15 AS INTEGER)) DESC,
             CASE WHEN m.price <= CAST(b.total_budget * 0.15 AS INTEGER) THEN m.performance_score END DESC,
             m.price ASC
    LIMIT 1
),
psu AS (
    SELECT p.module_id
    FROM power p
    JOIN modules m ON m.module_id = p.module_id
    CROSS JOIN budget b
    WHERE m.price <= CAST(b.total_budget * 0.15 AS INTEGER)
    ORDER BY (m.price <= CAST(b.total_budget * 0.15 AS INTEGER)) DESC,
             CASE WHEN m.price <= CAST(b.total_budget * 0.15 AS INTEGER) THEN m.performance_score END DESC,
             m.price ASC
    LIMIT 1
),
ssd AS (
    SELECT s.module_id
    FROM ssds s
    JOIN modules m ON m.module_id = s.module_id
    CROSS JOIN budget b
    WHERE s.capacity >= 256
      AND m.price <= CAST(b.total_budget * 0.15 AS INTEGER)
    ORDER BY (m.price <= CAST(b.total_budget * 0.15 AS INTEGER)) DESC,
             CASE WHEN m.price <= CAST(b.total_budget * 0.15 AS INTEGER) THEN m.performance_score END DESC,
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
ORDER BY m.category_id;
```

</details>

<details><summary><b>B03</b> 250만원 정도로 영상편집용 컴퓨터 맞춰줘 — server_error · 빨강·서버 연결 실패</summary>

- 의도: [9차] 견적 — #46 예산 상한 프롬프트 수정 효과 (8차 1/8)
- 요청: `{"question": "250만원 정도로 영상편집용 컴퓨터 맞춰줘", "userId": 2}`
- 판정: {"status": "judged", "verdict": "recommendation", "confidence": 0.98, "model": "jev-1.14.0", "latency_ms": 211, "rejected": false}
- 응답: HTTP 503, code NL2SQL_UNAVAILABLE, message 자연어 처리 서버에 연결할 수 없습니다.
- 시간: 총 60262 ms = 판정 211 + 생성 - + 실행 - ms (+ 그 밖의 오버헤드)
- nl2sql 오류: nl2sql 호출 실패 (연결·타임아웃)
- 내역 기록: 정상 · 0행

</details>

<details><summary><b>B04</b> 발로란트 용도로 컴퓨터 견적 맞춰줘. — server_error · 빨강·서버 연결 실패</summary>

- 의도: [9차] 견적 — #46 예산 상한 프롬프트 수정 효과 (8차 1/8)
- 요청: `{"question": "발로란트 용도로 컴퓨터 견적 맞춰줘.", "programs": ["발로란트"], "userId": 2}`
- 판정: {"status": "judged", "verdict": "recommendation", "confidence": 0.98, "model": "jev-1.14.0", "latency_ms": 206, "rejected": false}
- 응답: HTTP 503, code NL2SQL_UNAVAILABLE, message 자연어 처리 서버에 연결할 수 없습니다.
- 시간: 총 60274 ms = 판정 206 + 생성 - + 실행 - ms (+ 그 밖의 오버헤드)
- nl2sql 오류: nl2sql 호출 실패 (연결·타임아웃)
- 내역 기록: 정상 · 0행

</details>

<details><summary><b>B05</b> 200만원~300만원 예산으로 컴퓨터 견적 맞춰줘. — server_error · 빨강·서버 연결 실패</summary>

- 의도: [9차] 견적 — #46 예산 상한 프롬프트 수정 효과 (8차 1/8)
- 요청: `{"question": "200만원~300만원 예산으로 컴퓨터 견적 맞춰줘.", "budgetMin": 2000000, "budgetMax": 3000000, "userId": 2}`
- 판정: {"status": "judged", "verdict": "recommendation", "confidence": 0.98, "model": "jev-1.14.0", "latency_ms": 188, "rejected": false}
- 응답: HTTP 503, code NL2SQL_UNAVAILABLE, message 자연어 처리 서버에 연결할 수 없습니다.
- 시간: 총 60214 ms = 판정 188 + 생성 - + 실행 - ms (+ 그 밖의 오버헤드)
- nl2sql 오류: nl2sql 호출 실패 (연결·타임아웃)
- 내역 기록: 정상 · 0행

</details>
