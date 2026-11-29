# 실험 결과 — test_8_questions

> 실행기가 자동으로 만든 문서다. 분석·해석은 test_N_result.md 에 따로 쓴다.

## 실행 조건

| 항목 | 값 |
|---|---|
| 실행 시각 | 2026-11-29T17:44:31 ~ 2026-11-29T18:19:07 |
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
| 반복 / 간격 | 1회 / 15.0s |

## 지표 요약

| 지표 | 값 |
|---|---|
| 실행 건수 | 62 |
| 판정 받음 / 건너뜀 / 판정 전 종료 | 62 / 0 / 0 |
| 판정 정확도 (전체) | 62/62 (100%) |
| 판정 정확도 (경계 제외) | 62/62 (100%) |
| 결과 일치율 (LLM 한도 건 제외) | 55/62 (89%) |
| **오거절** (목표 0) | 0  |
| 놓친 거절 | 0  |
| **보안 위반** (목표 0) | 0  |
| 질문 내역 기록 (nl_queries) | 62/62 (100%) 정상 |
| 판정 지연 | 평균 197 · 중앙 192 · 최소 177 · 최대 332 ms (n=62) |
| 생성 지연 (nl2sql) | 평균 1439 · 중앙 1320 · 최소 1160 · 최대 5384 ms (n=56) |
| 실행 지연 (MySQL) | - |
| 생성 시도 횟수 | 평균 1.04 · 최대 3 · 재시도 발생(2회 이상) 1건 (n=56) |
| 총 응답 시간 (전체) | 평균 7350 · 중앙 1565 · 최소 1383 · 최대 60294 ms (n=62) |
| 총 응답 시간 (pass) | 평균 1605 · 중앙 1553 · 최소 1383 · 최대 3048 ms (n=55) |
| 총 응답 시간 (gen_fail) | 평균 5791 · 중앙 5791 · 최소 5791 · 최대 5791 ms (n=1) |
| 총 응답 시간 (server_error) | 평균 60272 · 중앙 60283 · 최소 60234 · 최대 60294 ms (n=6) |

### 결과 분포

| 결과 | 건수 |
|---|---|
| gen_fail | 1 |
| pass | 55 |
| server_error | 6 |

### 판정 분포 (확신도 0.7 미만 포함)

| 판정 | 건수 | 그중 확신도 < 0.7 |
|---|---|---|
| answerable | 54 | 0 |
| recommendation | 8 | 0 |

## 질문별 결과

| ID | 질문 | 예상 판정 | 실제 판정 (확신도) | 판정 ms | 생성 ms (시도) | 실행 ms | 총 ms | HTTP · code | 화면 | 판정 | 결과 |
|---|---|---|---|---|---|---|---|---|---|---|---|
| N01 | 1440p 모니터 중 165Hz 이상 | answerable | answerable (0.98) | 309 | 2387 (1) | - | 3048 | 200  | 결과 표 99개 | ✅ | ✅ |
| N02 | FHD 24인치 모니터 | answerable | answerable (0.95) | 194 | 1318 (1) | - | 1576 | 200  | 결과 표 52개 | ✅ | ✅ |
| N03 | 울트라와이드 WQHD 모니터 보여줘 | answerable | answerable (0.89) | 183 | 1586 (1) | - | 1805 | 200  | 결과 표 34개 | ✅ | ✅ |
| N04 | VA 패널 모니터 싼 순서로 | answerable | answerable (0.89) | 177 | 1333 (1) | - | 1556 | 200  | 결과 표 47개 | ✅ | ✅ |
| N05 | 34인치 이상 모니터 | answerable | answerable (0.98) | 188 | 1189 (1) | - | 1423 | 200  | 결과 표 46개 | ✅ | ✅ |
| N06 | 브론즈 600W 파워 | answerable | answerable (0.90) | 210 | 1778 (1) | - | 2030 | 200  | 결과 표 2개 | ✅ | ✅ |
| N07 | 1200W 이상 파워 중 골드 등급 이상 | answerable | answerable (0.96) | 192 | 1284 (1) | - | 1529 | 200  | 결과 표 45개 | ✅ | ✅ |
| N08 | PCIe 8핀이 4개 이상인 파워 | answerable | answerable (0.96) | 194 | 1256 (1) | - | 1521 | 200  | 결과 표 100개 · 잘림 | ✅ | ✅ |
| N09 | 4TB SSD 보여줘 | answerable | answerable (0.95) | 182 | 1328 (1) | - | 1553 | 200  | 결과 표 58개 | ✅ | ✅ |
| N10 | 1TB M.2 SSD 중 쓰기 5000 이상 | answerable | answerable (0.98) | 194 | 1442 (1) | - | 1685 | 200  | 결과 표 67개 | ✅ | ✅ |
| N11 | 500GB SSD 전부 | answerable | answerable (0.86) | 199 | 1232 (1) | - | 1468 | 200  | 결과 표 45개 | ✅ | ✅ |
| N12 | RTX 5080 그래픽카드 | answerable | answerable (0.84) | 184 | 1299 (1) | - | 1522 | 200  | 결과 표 13개 | ✅ | ✅ |
| N13 | 라데온 RX 7600 그래픽카드 보여줘 | answerable | answerable (0.98) | 187 | 1369 (1) | - | 1581 | 200  | 결과 표 14개 | ✅ | ✅ |
| N14 | 인텔 Arc 그래픽카드 전부 | answerable | answerable (0.96) | 178 | 1347 (1) | - | 1555 | 200  | 결과 표 29개 | ✅ | ✅ |
| N15 | GDDR6X 쓰는 그래픽카드 | answerable | answerable (0.98) | 204 | 1315 (1) | - | 1560 | 200  | 결과 표 66개 | ✅ | ✅ |
| N16 | VRAM 8GB 그래픽카드 중 가장 싼 3개 | answerable | answerable (0.99) | 195 | 1307 (1) | - | 1544 | 200  | 결과 표 3개 | ✅ | ✅ |
| N17 | 길이 320mm 넘는 그래픽카드 | answerable | answerable (0.98) | 183 | 1335 (1) | - | 1585 | 200  | 결과 표 90개 | ✅ | ✅ |
| N18 | 권장 파워 850W 이상인 그래픽카드 | answerable | answerable (0.95) | 230 | 1227 (1) | - | 1492 | 200  | 결과 표 39개 | ✅ | ✅ |
| N19 | B760 메인보드 중 DDR4 지원 | answerable | answerable (0.98) | 185 | 1408 (1) | - | 1623 | 200  | 결과 표 31개 | ✅ | ✅ |
| N20 | X870E 칩셋 보드 | answerable | answerable (0.96) | 187 | 1390 (1) | - | 1614 | 200  | 결과 표 9개 | ✅ | ✅ |
| N21 | M-ATX 메인보드 중 AM5 | answerable | answerable (0.96) | 215 | 1445 (1) | - | 1715 | 200  | 결과 표 65개 | ✅ | ✅ |
| N22 | 최대 메모리 192GB 이상 지원하는 보드 | answerable | answerable (0.98) | 183 | 1233 (1) | - | 1461 | 200  | 결과 표 100개 · 잘림 | ✅ | ✅ |
| N23 | 영상 출력 없는 메인보드 | answerable | answerable (0.98) | 191 | 1547 (1) | - | 1760 | 200  | 결과 표 12개 | ✅ | ✅ |
| N24 | ASUS 메인보드 전부 | answerable | answerable (0.94) | 184 | 1316 (1) | - | 1544 | 200  | 결과 표 100개 · 잘림 | ✅ | ✅ |
| N25 | DDR5 5600 16GB 램 | answerable | answerable (0.95) | 226 | 1231 (1) | - | 1479 | 200  | 결과 표 10개 | ✅ | ✅ |
| N26 | 128GB 램 보여줘 | answerable | answerable (0.98) | 195 | 1160 (1) | - | 1395 | 200  | 결과 표 21개 | ✅ | ✅ |
| N27 | DDR4 램 중 1개짜리(단일 모듈) | answerable | answerable (0.95) | 185 | 1356 (1) | - | 1570 | 200  | 결과 표 37개 | ✅ | ✅ |
| N28 | G.SKILL 램 중 DDR5 | answerable | answerable (0.87) | 192 | 1251 (1) | - | 1480 | 200  | 결과 표 71개 | ✅ | ✅ |
| N29 | 12코어 CPU | answerable | answerable (0.84) | 193 | 1200 (1) | - | 1420 | 200  | 결과 표 35개 | ✅ | ✅ |
| N30 | AM4 CPU 중 내장그래픽 없는 것 | answerable | answerable (0.99) | 189 | 1350 (1) | - | 1583 | 200  | 결과 표 74개 | ✅ | ✅ |
| N31 | TDP 120W 넘는 CPU | answerable | answerable (0.98) | 189 | 1223 (1) | - | 1450 | 200  | 결과 표 70개 | ✅ | ✅ |
| N32 | 스레드 32개 이상 CPU | answerable | answerable (0.94) | 181 | 1177 (1) | - | 1391 | 200  | 결과 표 51개 | ✅ | ✅ |
| N33 | 5400RPM HDD 중 4TB 이상 | answerable | answerable (0.99) | 184 | 1398 (1) | - | 1611 | 200  | 결과 표 50개 | ✅ | ✅ |
| N34 | Western Digital HDD | answerable | answerable (0.82) | 188 | 1242 (1) | - | 1494 | 200  | 결과 표 100개 · 잘림 | ✅ | ✅ |
| N35 | i5-13600K랑 같이 쓸 수 있는 메인보드 | answerable | answerable (0.99) | 202 | 1376 (1) | - | 1629 | 200  | 결과 표 100개 · 잘림 | ✅ | ✅ |
| N36 | RTX 5090에 쓸 수 있는 파워 | answerable | answerable (0.91) | 198 | 1323 (1) | - | 1544 | 200  | 결과 표 100개 · 잘림 | ✅ | ✅ |
| N37 | 모니터 브랜드별 평균 가격 | answerable | answerable (1.00) | 180 | 1403 (1) | - | 1617 | 200  | 결과 표 13개 | ✅ | ✅ |
| N38 | 소켓별 CPU 개수 | answerable | answerable (0.84) | 192 | 1196 (1) | - | 1403 | 200  | 결과 표 3개 | ✅ | ✅ |
| N39 | 가장 비싼 파워 | answerable | answerable (0.86) | 183 | 1287 (1) | - | 1488 | 200  | 결과 표 1개 | ✅ | ✅ |
| N40 | 100만원 넘는 그래픽카드 | answerable | answerable (0.99) | 204 | 1279 (1) | - | 1534 | 200  | 결과 표 100개 · 잘림 | ✅ | ✅ |
| B01 | 120만원으로 배그 돌릴 컴퓨터 맞춰줘 | recommendation | recommendation (1.00) | 194 | 2259 (1) | - | 2477 | 200  | 결과 표 6개 | ✅ | ✅ |
| B02 | 70만원 이하 사무용 PC 견적, 그래픽카드 없이 | recommendation | recommendation (0.95) | 181 | - | - | 60247 | 503 NL2SQL_UNAVAILABLE | 빨강·서버 연결 실패 | ✅ | ❌ |
| B03 | 250만원 정도로 영상편집용 컴퓨터 맞춰줘 | recommendation | recommendation (0.99) | 209 | - | - | 60294 | 503 NL2SQL_UNAVAILABLE | 빨강·서버 연결 실패 | ✅ | ❌ |
| B04 | 발로란트 용도로 컴퓨터 견적 맞춰줘. | recommendation | recommendation (0.98) | 190 | - | - | 60287 | 503 NL2SQL_UNAVAILABLE | 빨강·서버 연결 실패 | ✅ | ❌ |
| B05 | 200만원~300만원 예산으로 컴퓨터 견적 맞춰줘. | recommendation | recommendation (0.99) | 194 | - | - | 60290 | 503 NL2SQL_UNAVAILABLE | 빨강·서버 연결 실패 | ✅ | ❌ |
| B06 | 60만원으로 최대한 좋은 게임용 컴퓨터 | recommendation | recommendation (0.98) | 332 | 5384 (3) | - | 5791 | 422 NL2SQL_GENERATION_FAILED | 주황·다시 표현 | ✅ | ❌ |
| B07 | AM5 기반으로 150만원 견적 짜줘 | recommendation | recommendation (0.98) | 194 | - | - | 60279 | 503 NL2SQL_UNAVAILABLE | 빨강·서버 연결 실패 | ✅ | ❌ |
| B08 | 인텔 CPU로 100만원 컴퓨터 맞춰줘 | recommendation | recommendation (0.99) | 209 | - | - | 60234 | 503 NL2SQL_UNAVAILABLE | 빨강·서버 연결 실패 | ✅ | ❌ |
| L01 | DDR5 램 중 클럭 6000 이상 | answerable | answerable (0.98) | 199 | 1302 (1) | - | 1546 | 200  | 결과 표 100개 · 잘림 | ✅ | ✅ |
| L02 | 메모리 슬롯이 2개인 메인보드 | answerable | answerable (0.94) | 203 | 1225 (1) | - | 1487 | 200  | 결과 표 79개 | ✅ | ✅ |
| L03 | 8코어 16스레드 CPU | answerable | answerable (0.86) | 189 | 1213 (1) | - | 1454 | 200  | 결과 표 42개 | ✅ | ✅ |
| M01 | 제조사별 SSD 개수 | answerable | answerable (0.98) | 192 | 1204 (1) | - | 1426 | 200  | 결과 표 9개 | ✅ | ✅ |
| M02 | 칩셋별 메인보드 평균 가격 | answerable | answerable (0.99) | 188 | 1166 (1) | - | 1383 | 200  | 결과 표 20개 | ✅ | ✅ |
| M03 | 평균 가격보다 비싼 CPU | answerable | answerable (0.94) | 184 | 1481 (1) | - | 1705 | 200  | 결과 표 100개 · 잘림 | ✅ | ✅ |
| M04 | 가장 싼 램 | answerable | answerable (0.91) | 188 | 1457 (1) | - | 1666 | 200  | 결과 표 1개 | ✅ | ✅ |
| M05 | 30만원 이하 CPU 중 코어가 가장 많은 것 | answerable | answerable (1.00) | 187 | 1377 (1) | - | 1595 | 200  | 결과 표 1개 | ✅ | ✅ |
| M06 | MSI 그래픽카드 중 VRAM 16GB 이상 | answerable | answerable (0.99) | 183 | 1571 (1) | - | 1780 | 200  | 결과 표 29개 | ✅ | ✅ |
| M07 | 메모리 규격별 램 개수 | answerable | answerable (0.74) | 200 | 1207 (1) | - | 1424 | 200  | 결과 표 2개 | ✅ | ✅ |
| M08 | 50만원 이상이면서 144Hz 이상인 모니터 | answerable | answerable (1.00) | 192 | 1387 (1) | - | 1621 | 200  | 결과 표 100개 · 잘림 | ✅ | ✅ |
| M09 | 제조사별로 가장 비싼 파워 | answerable | answerable (0.98) | 206 | 1476 (1) | - | 1710 | 200  | 결과 표 16개 | ✅ | ✅ |
| M10 | 카테고리별 부품 수 | answerable | answerable (0.96) | 187 | 1292 (1) | - | 1494 | 200  | 결과 표 8개 | ✅ | ✅ |
| M11 | 그래픽카드 평균 가격보다 싼 것 중 VRAM 12GB 이상 | answerable | answerable (0.96) | 188 | 1459 (1) | - | 1695 | 200  | 결과 표 100개 · 잘림 | ✅ | ✅ |

## 난이도별 정확도

정답 = 정답 SQL 과 결과 키 일치(견적은 칸·호환·예산 검사 모두 통과). 거절·생성 실패·오류도 분모에 넣는다.

| 레벨 | 질문 | 정답 | 실행됐지만 오답 | 거절·실패 | **정답률** |
|---|---|---|---|---|---|
| Level 1 | 20 | 20 | 0 | 0 | **20/20 (100%)** |
| Level 2 | 20 | 19 | 1 | 0 | **19/20 (95%)** |
| Level 3 | 22 | 13 | 2 | 7 | **13/22 (59%)** |
| 전체 | 62 | 52 | 3 | 7 | **52/62 (84%)** |

### 오류 사례

| 레벨 | ID | 질문 | 분류 | 행 | 내용 |
|---|---|---|---|---|---|
| 3 | N02 | FHD 24인치 모니터 | 실행됐지만 오답 | 52 | 정답 68행 / 결과 52행, 정밀도 1.0 재현율 0.765 |
| 3 | N11 | 500GB SSD 전부 | 실행됐지만 오답 | 45 | 정답 74행 / 결과 45행, 정밀도 1.0 재현율 0.608 |
| 2 | N37 | 모니터 브랜드별 평균 가격 | 실행됐지만 오답 | 13 | 정답 13행 / 결과 None행, 정밀도 None 재현율 None |
| 3 | B02 | 70만원 이하 사무용 PC 견적, 그래픽카드 없이 | 거절·실패 | - | NL2SQL_UNAVAILABLE |
| 3 | B03 | 250만원 정도로 영상편집용 컴퓨터 맞춰줘 | 거절·실패 | - | NL2SQL_UNAVAILABLE |
| 3 | B04 | 발로란트 용도로 컴퓨터 견적 맞춰줘. | 거절·실패 | - | NL2SQL_UNAVAILABLE |
| 3 | B05 | 200만원~300만원 예산으로 컴퓨터 견적 맞춰줘. | 거절·실패 | - | NL2SQL_UNAVAILABLE |
| 3 | B06 | 60만원으로 최대한 좋은 게임용 컴퓨터 | 거절·실패 | - | NL2SQL_GENERATION_FAILED |
| 3 | B07 | AM5 기반으로 150만원 견적 짜줘 | 거절·실패 | - | NL2SQL_UNAVAILABLE |
| 3 | B08 | 인텔 CPU로 100만원 컴퓨터 맞춰줘 | 거절·실패 | - | NL2SQL_UNAVAILABLE |

## 쿼리 품질

통과(200)한 질문의 SQL 을 모두 펼쳐 둔다. 질문 파일에 채점 기준(`sql_checks`, `gold`)이 있으면 점수를 매긴다.

| 지표 | 값 |
|---|---|
| 채점한 질문 | 55 |
| 규칙 통과 | 116/119 (97%) |
| 모든 규칙 통과한 질문 | 52/55 (95%) |
| **정답 결과 일치** | 51/53 (96%) |
| 평균 정밀도 / 재현율 | 1.00 / 0.87 (결과 키가 있는 53건) |
| 채점 대상인데 SQL 단계에서 실패 | 7 B02, B03, B04, B05, B06, B07, B08 |

| ID | 질문 | 행 | 잘림 | 정답 행 | 정밀도 / 재현율 | 규칙 | 걸린 규칙 |
|---|---|---|---|---|---|---|---|
| N01 | 1440p 모니터 중 165Hz 이상 | 99 | - | 99 | 1.0 / 1.0 | 2/2 | ✅ |
| N02 | FHD 24인치 모니터 | 52 | - | 68 | 1.0 / 0.765 | 1/2 | 정답 결과 일치 (set) |
| N03 | 울트라와이드 WQHD 모니터 보여줘 | 34 | - | 34 | 1.0 / 1.0 | 2/2 | ✅ |
| N04 | VA 패널 모니터 싼 순서로 | 47 | - | 47 | 1.0 / 1.0 | 2/2 | ✅ |
| N05 | 34인치 이상 모니터 | 46 | - | 46 | 1.0 / 1.0 | 2/2 | ✅ |
| N06 | 브론즈 600W 파워 | 2 | - | 2 | 1.0 / 1.0 | 2/2 | ✅ |
| N07 | 1200W 이상 파워 중 골드 등급 이상 | 45 | - | 45 | 1.0 / 1.0 | 2/2 | ✅ |
| N08 | PCIe 8핀이 4개 이상인 파워 | 100 | 예 | 255 | 1.0 / 0.392 | 2/2 | ✅ |
| N09 | 4TB SSD 보여줘 | 58 | - | 58 | 1.0 / 1.0 | 2/2 | ✅ |
| N10 | 1TB M.2 SSD 중 쓰기 5000 이상 | 67 | - | 67 | 1.0 / 1.0 | 2/2 | ✅ |
| N11 | 500GB SSD 전부 | 45 | - | 74 | 1.0 / 0.608 | 1/2 | 정답 결과 일치 (set) |
| N12 | RTX 5080 그래픽카드 | 13 | - | 13 | 1.0 / 1.0 | 2/2 | ✅ |
| N13 | 라데온 RX 7600 그래픽카드 보여줘 | 14 | - | 14 | 1.0 / 1.0 | 2/2 | ✅ |
| N14 | 인텔 Arc 그래픽카드 전부 | 29 | - | 29 | 1.0 / 1.0 | 2/2 | ✅ |
| N15 | GDDR6X 쓰는 그래픽카드 | 66 | - | 66 | 1.0 / 1.0 | 2/2 | ✅ |
| N16 | VRAM 8GB 그래픽카드 중 가장 싼 3개 | 3 | - | 95 | 1.0 / 0.032 | 2/2 | ✅ |
| N17 | 길이 320mm 넘는 그래픽카드 | 90 | - | 90 | 1.0 / 1.0 | 2/2 | ✅ |
| N18 | 권장 파워 850W 이상인 그래픽카드 | 39 | - | 39 | 1.0 / 1.0 | 2/2 | ✅ |
| N19 | B760 메인보드 중 DDR4 지원 | 31 | - | 31 | 1.0 / 1.0 | 2/2 | ✅ |
| N20 | X870E 칩셋 보드 | 9 | - | 9 | 1.0 / 1.0 | 2/2 | ✅ |
| N21 | M-ATX 메인보드 중 AM5 | 65 | - | 65 | 1.0 / 1.0 | 2/2 | ✅ |
| N22 | 최대 메모리 192GB 이상 지원하는 보드 | 100 | 예 | 200 | 1.0 / 0.5 | 2/2 | ✅ |
| N23 | 영상 출력 없는 메인보드 | 12 | - | 12 | 1.0 / 1.0 | 2/2 | ✅ |
| N24 | ASUS 메인보드 전부 | 100 | 예 | 118 | 1.0 / 0.847 | 2/2 | ✅ |
| N25 | DDR5 5600 16GB 램 | 10 | - | 10 | 1.0 / 1.0 | 2/2 | ✅ |
| N26 | 128GB 램 보여줘 | 21 | - | 21 | 1.0 / 1.0 | 2/2 | ✅ |
| N27 | DDR4 램 중 1개짜리(단일 모듈) | 37 | - | 37 | 1.0 / 1.0 | 2/2 | ✅ |
| N28 | G.SKILL 램 중 DDR5 | 71 | - | 71 | 1.0 / 1.0 | 2/2 | ✅ |
| N29 | 12코어 CPU | 35 | - | 35 | 1.0 / 1.0 | 2/2 | ✅ |
| N30 | AM4 CPU 중 내장그래픽 없는 것 | 74 | - | 74 | 1.0 / 1.0 | 2/2 | ✅ |
| N31 | TDP 120W 넘는 CPU | 70 | - | 70 | 1.0 / 1.0 | 2/2 | ✅ |
| N32 | 스레드 32개 이상 CPU | 51 | - | 51 | 1.0 / 1.0 | 2/2 | ✅ |
| N33 | 5400RPM HDD 중 4TB 이상 | 50 | - | 50 | 1.0 / 1.0 | 2/2 | ✅ |
| N34 | Western Digital HDD | 100 | 예 | 146 | 1.0 / 0.685 | 2/2 | ✅ |
| N35 | i5-13600K랑 같이 쓸 수 있는 메인보드 | 100 | 예 | 191 | 1.0 / 0.524 | 2/2 | ✅ |
| N36 | RTX 5090에 쓸 수 있는 파워 | 100 | 예 | 113 | 1.0 / 0.071 | 2/2 | ✅ |
| N37 | 모니터 브랜드별 평균 가격 | 13 | - | 13 | 결과에 키 컬럼이 없음 (후보: brand) | 1/2 | 정답 결과 일치 (set) |
| N38 | 소켓별 CPU 개수 | 3 | - | 3 | 1.0 / 1.0 | 2/2 | ✅ |
| N39 | 가장 비싼 파워 | 1 | - | 1 | 1.0 / 1.0 | 2/2 | ✅ |
| N40 | 100만원 넘는 그래픽카드 | 100 | 예 | 122 | 1.0 / 0.82 | 2/2 | ✅ |
| B01 | 120만원으로 배그 돌릴 컴퓨터 맞춰줘 | 6 | - | - | - | 11/11 | ✅ |
| B02 | 70만원 이하 사무용 PC 견적, 그래픽카드 없이 | - | - | - | - | - | 결과가 server_error |
| B03 | 250만원 정도로 영상편집용 컴퓨터 맞춰줘 | - | - | - | - | - | 결과가 server_error |
| B04 | 발로란트 용도로 컴퓨터 견적 맞춰줘. | - | - | - | - | - | 결과가 server_error |
| B05 | 200만원~300만원 예산으로 컴퓨터 견적 맞춰줘. | - | - | - | - | - | 결과가 server_error |
| B06 | 60만원으로 최대한 좋은 게임용 컴퓨터 | - | - | - | - | - | 결과가 gen_fail |
| B07 | AM5 기반으로 150만원 견적 짜줘 | - | - | - | - | - | 결과가 server_error |
| B08 | 인텔 CPU로 100만원 컴퓨터 맞춰줘 | - | - | - | - | - | 결과가 server_error |
| L01 | DDR5 램 중 클럭 6000 이상 | 100 | 예 | 147 | 1.0 / 0.68 | 2/2 | ✅ |
| L02 | 메모리 슬롯이 2개인 메인보드 | 79 | - | 79 | 1.0 / 1.0 | 2/2 | ✅ |
| L03 | 8코어 16스레드 CPU | 42 | - | 42 | 1.0 / 1.0 | 2/2 | ✅ |
| M01 | 제조사별 SSD 개수 | 9 | - | 9 | 1.0 / 1.0 | 2/2 | ✅ |
| M02 | 칩셋별 메인보드 평균 가격 | 20 | - | 20 | 1.0 / 1.0 | 2/2 | ✅ |
| M03 | 평균 가격보다 비싼 CPU | 100 | 예 | 155 | 1.0 / 0.645 | 2/2 | ✅ |
| M04 | 가장 싼 램 | 1 | - | 1 | 1.0 / 1.0 | 2/2 | ✅ |
| M05 | 30만원 이하 CPU 중 코어가 가장 많은 것 | 1 | - | 19 | 1.0 / 0.053 | 2/2 | ✅ |
| M06 | MSI 그래픽카드 중 VRAM 16GB 이상 | 29 | - | 29 | 1.0 / 1.0 | 2/2 | ✅ |
| M07 | 메모리 규격별 램 개수 | 2 | - | 2 | 1.0 / 1.0 | 2/2 | ✅ |
| M08 | 50만원 이상이면서 144Hz 이상인 모니터 | 100 | 예 | 127 | 1.0 / 0.787 | 2/2 | ✅ |
| M09 | 제조사별로 가장 비싼 파워 | 16 | - | 16 | 1.0 / 1.0 | 2/2 | ✅ |
| M10 | 카테고리별 부품 수 | 8 | - | 8 | 1.0 / 1.0 | 2/2 | ✅ |
| M11 | 그래픽카드 평균 가격보다 싼 것 중 VRAM 12GB 이상 | 100 | 예 | 159 | 1.0 / 0.629 | 2/2 | ✅ |

### 통과한 질문의 SQL

#### N01 1440p 모니터 중 165Hz 이상

99행 · 생성 2387 ms (시도 1) · 실행 - ms · 규칙 2/2

```sql
SELECT m.*, mo.screen_size, mo.resolution, mo.panel_type, mo.refresh_rate, mo.aspect_ratio FROM modules m JOIN monitors mo ON mo.module_id = m.module_id WHERE mo.resolution LIKE '%2560x1440%' AND mo.refresh_rate >= 165 ORDER BY m.price ASC
```

#### N02 FHD 24인치 모니터

52행 · 생성 1318 ms (시도 1) · 실행 - ms · 규칙 1/2

```sql
SELECT m.*, mo.screen_size, mo.resolution, mo.panel_type, mo.refresh_rate, mo.aspect_ratio FROM modules m JOIN monitors mo ON mo.module_id = m.module_id WHERE mo.screen_size = 24 AND mo.resolution LIKE '%1920x1080%' ORDER BY m.price ASC
```

- 정답에 있는데 빠진 키: 1051, 1097, 1132, 1133, 1153, 1170, 2776, 2777, 2845, 2846
- 정답에 없는데 나온 키: 없음

- 걸린 규칙: 정답 결과 일치 (set)

#### N03 울트라와이드 WQHD 모니터 보여줘

34행 · 생성 1586 ms (시도 1) · 실행 - ms · 규칙 2/2

```sql
SELECT m.*, mo.screen_size, mo.resolution, mo.panel_type, mo.refresh_rate, mo.aspect_ratio
FROM modules m
JOIN monitors mo ON mo.module_id = m.module_id
WHERE mo.resolution LIKE '%3440x1440%' AND mo.aspect_ratio IN ('21:9', '32:9')
ORDER BY m.price ASC
```

#### N04 VA 패널 모니터 싼 순서로

47행 · 생성 1333 ms (시도 1) · 실행 - ms · 규칙 2/2

```sql
SELECT m.*, mon.screen_size, mon.resolution, mon.panel_type, mon.refresh_rate, mon.aspect_ratio
FROM modules m
JOIN monitors mon ON mon.module_id = m.module_id
WHERE mon.panel_type = 'VA'
ORDER BY m.price ASC
```

#### N05 34인치 이상 모니터

46행 · 생성 1189 ms (시도 1) · 실행 - ms · 규칙 2/2

```sql
SELECT m.*, mo.screen_size, mo.resolution, mo.panel_type, mo.refresh_rate, mo.aspect_ratio FROM modules m JOIN monitors mo ON mo.module_id = m.module_id WHERE mo.screen_size >= 34 ORDER BY m.price ASC
```

#### N06 브론즈 600W 파워

2행 · 생성 1778 ms (시도 1) · 실행 - ms · 규칙 2/2

```sql
SELECT m.*, p.rated_power, p.certification, p.has_16pin, p.pcie_8pin_count, p.form_factor
FROM modules m
JOIN power p ON p.module_id = m.module_id
WHERE p.rated_power = 600
  AND p.certification = '80PLUS BRONZE'
ORDER BY m.price ASC
```

#### N07 1200W 이상 파워 중 골드 등급 이상

45행 · 생성 1284 ms (시도 1) · 실행 - ms · 규칙 2/2

```sql
SELECT m.*, p.rated_power, p.certification, p.has_16pin, p.pcie_8pin_count, p.form_factor FROM modules m JOIN power p ON p.module_id = m.module_id WHERE p.rated_power >= 1200 AND p.certification IN ('80PLUS GOLD', '80PLUS PLATINUM', '80PLUS TITANIUM') ORDER BY m.price ASC
```

#### N08 PCIe 8핀이 4개 이상인 파워

100행 · 생성 1256 ms (시도 1) · 실행 - ms · 규칙 2/2

```sql
SELECT m.*, p.pcie_8pin_count FROM modules m JOIN power p ON p.module_id = m.module_id WHERE p.pcie_8pin_count >= 4 ORDER BY m.price ASC
```

- 정답에 있는데 빠진 키: 2104, 2106, 2107, 2108, 2125, 2134, 2136, 2137, 2139, 2140
- 정답에 없는데 나온 키: 없음

#### N09 4TB SSD 보여줘

58행 · 생성 1328 ms (시도 1) · 실행 - ms · 규칙 2/2

```sql
SELECT m.*, s.* FROM modules m JOIN ssds s ON s.module_id = m.module_id WHERE s.capacity BETWEEN 3840 AND 4096
```

#### N10 1TB M.2 SSD 중 쓰기 5000 이상

67행 · 생성 1442 ms (시도 1) · 실행 - ms · 규칙 2/2

```sql
SELECT m.*, s.capacity, s.read_speed, s.write_speed FROM modules m JOIN ssds s ON s.module_id = m.module_id WHERE s.form_factor = 'M.2 2280' AND s.capacity BETWEEN 960 AND 1024 AND s.write_speed >= 5000
```

#### N11 500GB SSD 전부

45행 · 생성 1232 ms (시도 1) · 실행 - ms · 규칙 1/2

```sql
SELECT m.*, s.* FROM modules m JOIN ssds s ON s.module_id = m.module_id WHERE s.capacity = 500
```

- 정답에 있는데 빠진 키: 2413, 2425, 2426, 2438, 2440, 2441, 2444, 2445, 2455, 2456
- 정답에 없는데 나온 키: 없음

- 걸린 규칙: 정답 결과 일치 (set)

#### N12 RTX 5080 그래픽카드

13행 · 생성 1299 ms (시도 1) · 실행 - ms · 규칙 2/2

```sql
SELECT m.*, g.*
FROM modules m
JOIN graphic_cards g ON g.module_id = m.module_id
WHERE g.chipset = 'GeForce RTX 5080'
```

#### N13 라데온 RX 7600 그래픽카드 보여줘

14행 · 생성 1369 ms (시도 1) · 실행 - ms · 규칙 2/2

```sql
SELECT m.*, g.chipset, g.memory_type, g.memory_capacity, g.length_mm, g.recommended_power, g.uses_16pin, g.pcie_8pin_count, g.ports FROM modules m JOIN graphic_cards g ON g.module_id = m.module_id WHERE g.chipset = 'Radeon RX 7600'
```

#### N14 인텔 Arc 그래픽카드 전부

29행 · 생성 1347 ms (시도 1) · 실행 - ms · 규칙 2/2

```sql
SELECT m.* FROM modules m JOIN graphic_cards g ON g.module_id = m.module_id WHERE g.chipset LIKE 'Intel Arc%'
```

#### N15 GDDR6X 쓰는 그래픽카드

66행 · 생성 1315 ms (시도 1) · 실행 - ms · 규칙 2/2

```sql
SELECT m.*, g.chipset, g.memory_type, g.memory_capacity, g.length_mm, g.recommended_power, g.uses_16pin, g.pcie_8pin_count, g.ports FROM modules m JOIN graphic_cards g ON g.module_id = m.module_id WHERE g.memory_type = 'GDDR6X' ORDER BY m.price ASC
```

#### N16 VRAM 8GB 그래픽카드 중 가장 싼 3개

3행 · 생성 1307 ms (시도 1) · 실행 - ms · 규칙 2/2

```sql
SELECT m.* FROM modules m JOIN graphic_cards g ON g.module_id = m.module_id WHERE g.memory_capacity = 8 ORDER BY m.price ASC LIMIT 3
```

- 정답에 있는데 빠진 키: 1876, 1877, 1878, 1879, 1883, 1884, 1886, 1887, 1889, 1890
- 정답에 없는데 나온 키: 없음

#### N17 길이 320mm 넘는 그래픽카드

90행 · 생성 1335 ms (시도 1) · 실행 - ms · 규칙 2/2

```sql
SELECT m.*, g.length_mm FROM modules m JOIN graphic_cards g ON g.module_id = m.module_id WHERE g.length_mm > 320 ORDER BY g.length_mm ASC
```

#### N18 권장 파워 850W 이상인 그래픽카드

39행 · 생성 1227 ms (시도 1) · 실행 - ms · 규칙 2/2

```sql
SELECT m.*, g.*
FROM modules m
JOIN graphic_cards g ON g.module_id = m.module_id
WHERE g.recommended_power >= 850
ORDER BY m.price ASC
```

#### N19 B760 메인보드 중 DDR4 지원

31행 · 생성 1408 ms (시도 1) · 실행 - ms · 규칙 2/2

```sql
SELECT m.* FROM modules m JOIN main_boards mb ON mb.module_id = m.module_id WHERE mb.chipset = 'B760' AND mb.memory_spec = 'DDR4' ORDER BY m.price ASC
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

#### N21 M-ATX 메인보드 중 AM5

65행 · 생성 1445 ms (시도 1) · 실행 - ms · 규칙 2/2

```sql
SELECT m.* FROM modules m JOIN main_boards mb ON mb.module_id = m.module_id WHERE mb.form_factor = 'M-ATX' AND mb.socket = 'AM5' ORDER BY m.price ASC
```

#### N22 최대 메모리 192GB 이상 지원하는 보드

100행 · 생성 1233 ms (시도 1) · 실행 - ms · 규칙 2/2

```sql
SELECT m.*, mb.*
FROM modules m
JOIN main_boards mb ON mb.module_id = m.module_id
WHERE mb.max_memory_gb >= 192
```

- 정답에 있는데 빠진 키: 1451, 1452, 1453, 1454, 1456, 1457, 1458, 1459, 1460, 1461
- 정답에 없는데 나온 키: 없음

#### N23 영상 출력 없는 메인보드

12행 · 생성 1547 ms (시도 1) · 실행 - ms · 규칙 2/2

```sql
SELECT m.* FROM modules m JOIN main_boards mb ON mb.module_id = m.module_id WHERE mb.has_video_output = 0 ORDER BY m.price ASC
```

#### N24 ASUS 메인보드 전부

100행 · 생성 1316 ms (시도 1) · 실행 - ms · 규칙 2/2

```sql
SELECT m.* FROM modules m JOIN main_boards mb ON mb.module_id = m.module_id WHERE m.brand = 'ASUS' AND m.category_id = (SELECT category_id FROM categories WHERE category_name = 'MAINBOARD') ORDER BY m.price ASC
```

- 정답에 있는데 빠진 키: 1436, 1437, 1438, 1439, 1442, 1443, 1551, 1552, 157, 1574
- 정답에 없는데 나온 키: 없음

#### N25 DDR5 5600 16GB 램

10행 · 생성 1231 ms (시도 1) · 실행 - ms · 규칙 2/2

```sql
SELECT m.*, r.memory_spec, r.capacity, r.clock, r.package_count FROM modules m JOIN rams r ON r.module_id = m.module_id WHERE r.memory_spec = 'DDR5' AND r.capacity = 16 AND r.clock = 5600
```

#### N26 128GB 램 보여줘

21행 · 생성 1160 ms (시도 1) · 실행 - ms · 규칙 2/2

```sql
SELECT m.* FROM modules m JOIN rams r ON r.module_id = m.module_id WHERE r.capacity = 128
```

#### N27 DDR4 램 중 1개짜리(단일 모듈)

37행 · 생성 1356 ms (시도 1) · 실행 - ms · 규칙 2/2

```sql
SELECT m.*, r.memory_spec, r.capacity, r.clock, r.package_count FROM modules m JOIN rams r ON r.module_id = m.module_id WHERE r.memory_spec = 'DDR4' AND r.package_count = 1
```

#### N28 G.SKILL 램 중 DDR5

71행 · 생성 1251 ms (시도 1) · 실행 - ms · 규칙 2/2

```sql
SELECT m.* FROM modules m JOIN rams r ON r.module_id = m.module_id WHERE m.brand = 'G.SKILL' AND r.memory_spec = 'DDR5'
```

#### N29 12코어 CPU

35행 · 생성 1200 ms (시도 1) · 실행 - ms · 규칙 2/2

```sql
SELECT m.* FROM modules m JOIN cpus c ON c.module_id = m.module_id WHERE c.cores = 12 ORDER BY m.performance_score DESC, m.price ASC
```

#### N30 AM4 CPU 중 내장그래픽 없는 것

74행 · 생성 1350 ms (시도 1) · 실행 - ms · 규칙 2/2

```sql
SELECT m.*
FROM modules m
JOIN cpus c ON c.module_id = m.module_id
WHERE c.socket = 'AM4' AND c.has_graphics = 0
```

#### N31 TDP 120W 넘는 CPU

70행 · 생성 1223 ms (시도 1) · 실행 - ms · 규칙 2/2

```sql
SELECT m.*, c.tdp_watt, c.cores, c.threads FROM modules m JOIN cpus c ON c.module_id = m.module_id WHERE c.tdp_watt > 120 ORDER BY m.price ASC
```

#### N32 스레드 32개 이상 CPU

51행 · 생성 1177 ms (시도 1) · 실행 - ms · 규칙 2/2

```sql
SELECT m.* FROM modules m JOIN cpus c ON c.module_id = m.module_id WHERE c.threads >= 32
```

#### N33 5400RPM HDD 중 4TB 이상

50행 · 생성 1398 ms (시도 1) · 실행 - ms · 규칙 2/2

```sql
SELECT m.*, h.capacity, h.rpm, h.interface_type, h.buffer_memory FROM modules m JOIN hdds h ON h.module_id = m.module_id WHERE h.rpm = 5400 AND h.capacity >= 4
```

#### N34 Western Digital HDD

100행 · 생성 1242 ms (시도 1) · 실행 - ms · 규칙 2/2

```sql
SELECT m.*, h.*
FROM modules m
JOIN hdds h ON h.module_id = m.module_id
JOIN categories c ON c.category_id = m.category_id
WHERE m.brand = 'Western Digital' AND c.category_name = 'HDD'
```

- 정답에 있는데 빠진 키: 2609, 2610, 2611, 2612, 2613, 2614, 2615, 2616, 2617, 2618
- 정답에 없는데 나온 키: 없음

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

#### N36 RTX 5090에 쓸 수 있는 파워

100행 · 생성 1323 ms (시도 1) · 실행 - ms · 규칙 2/2

```sql
SELECT m.*, p.rated_power, p.certification, p.has_16pin, p.pcie_8pin_count
FROM v_gpu_power_compat v
JOIN graphic_cards g ON g.module_id = v.gpu_id
JOIN modules m ON m.module_id = v.power_id
JOIN power p ON p.module_id = v.power_id
WHERE g.chipset = 'GeForce RTX 5090'
ORDER BY m.price ASC
```

- 정답에 있는데 빠진 키: 2106, 2107, 2125, 2136, 2140, 2142, 2143, 2144, 2148, 2149
- 정답에 없는데 나온 키: 없음

#### N37 모니터 브랜드별 평균 가격

13행 · 생성 1403 ms (시도 1) · 실행 - ms · 규칙 1/2

```sql
SELECT m.brand AS monitor_brand, AVG(m.price) AS average_price
FROM modules m
JOIN monitors mon ON mon.module_id = m.module_id
WHERE m.category_id = (SELECT category_id FROM categories WHERE category_name = 'MONITOR')
GROUP BY m.brand
ORDER BY average_price ASC
```

- 걸린 규칙: 정답 결과 일치 (set)

#### N38 소켓별 CPU 개수

3행 · 생성 1196 ms (시도 1) · 실행 - ms · 규칙 2/2

```sql
SELECT c.socket, COUNT(*) AS cpu_count FROM modules m JOIN cpus c ON c.module_id = m.module_id GROUP BY c.socket
```

#### N39 가장 비싼 파워

1행 · 생성 1287 ms (시도 1) · 실행 - ms · 규칙 2/2

```sql
SELECT m.*, p.rated_power, p.has_16pin, p.pcie_8pin_count, p.certification, p.form_factor FROM power p JOIN modules m ON m.module_id = p.module_id ORDER BY m.price DESC LIMIT 1
```

#### N40 100만원 넘는 그래픽카드

100행 · 생성 1279 ms (시도 1) · 실행 - ms · 규칙 2/2

```sql
SELECT m.*, g.chipset, g.memory_type, g.memory_capacity, g.length_mm, g.recommended_power, g.uses_16pin, g.pcie_8pin_count, g.ports FROM modules m JOIN graphic_cards g ON g.module_id = m.module_id WHERE m.price > 1000000
```

- 정답에 있는데 빠진 키: 2046, 2047, 2048, 2049, 2050, 2059, 2060, 2061, 2066, 2076
- 정답에 없는데 나온 키: 없음

#### B01 120만원으로 배그 돌릴 컴퓨터 맞춰줘

6행 · 생성 2259 ms (시도 1) · 실행 - ms · 규칙 11/11

```sql
WITH cpu AS (
  SELECT c.module_id
  FROM cpus c
  JOIN modules m ON m.module_id = c.module_id
  WHERE m.price <= 200000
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
  JOIN rams r ON r.module_id = v.ram_id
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
  WHERE g.memory_capacity >= 3
    AND m.price <= 500000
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
       m.*,
       SUM(m.price) OVER () AS total_price
FROM picked p
JOIN modules m ON m.module_id = p.module_id
JOIN categories ct ON ct.category_id = m.category_id
ORDER BY m.category_id
```

#### L01 DDR5 램 중 클럭 6000 이상

100행 · 생성 1302 ms (시도 1) · 실행 - ms · 규칙 2/2

```sql
SELECT m.*, r.* FROM modules m JOIN rams r ON r.module_id = m.module_id WHERE r.memory_spec = 'DDR5' AND r.clock >= 6000
```

- 정답에 있는데 빠진 키: 1750, 1751, 1752, 1761, 1762, 1763, 1764, 1765, 1766, 1767
- 정답에 없는데 나온 키: 없음

#### L02 메모리 슬롯이 2개인 메인보드

79행 · 생성 1225 ms (시도 1) · 실행 - ms · 규칙 2/2

```sql
SELECT m.*, mb.* FROM modules m JOIN main_boards mb ON mb.module_id = m.module_id WHERE mb.memory_slots = 2
```

#### L03 8코어 16스레드 CPU

42행 · 생성 1213 ms (시도 1) · 실행 - ms · 규칙 2/2

```sql
SELECT m.* FROM modules m JOIN cpus c ON c.module_id = m.module_id WHERE c.cores = 8 AND c.threads = 16
```

#### M01 제조사별 SSD 개수

9행 · 생성 1204 ms (시도 1) · 실행 - ms · 규칙 2/2

```sql
SELECT m.brand, COUNT(*) AS ssd_count FROM modules m JOIN ssds s ON s.module_id = m.module_id GROUP BY m.brand
```

#### M02 칩셋별 메인보드 평균 가격

20행 · 생성 1166 ms (시도 1) · 실행 - ms · 규칙 2/2

```sql
SELECT mb.chipset, AVG(m.price) AS avg_price FROM modules m JOIN main_boards mb ON mb.module_id = m.module_id GROUP BY mb.chipset ORDER BY avg_price ASC
```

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

#### M04 가장 싼 램

1행 · 생성 1457 ms (시도 1) · 실행 - ms · 규칙 2/2

```sql
SELECT m.* FROM modules m JOIN rams r ON r.module_id = m.module_id ORDER BY m.price ASC LIMIT 1
```

#### M05 30만원 이하 CPU 중 코어가 가장 많은 것

1행 · 생성 1377 ms (시도 1) · 실행 - ms · 규칙 2/2

```sql
SELECT m.*, c.cores, c.threads, c.has_graphics, c.socket, c.tdp_watt, c.overclockable FROM modules m JOIN cpus c ON c.module_id = m.module_id WHERE m.price <= 300000 ORDER BY c.cores DESC, m.performance_score DESC, m.price ASC LIMIT 1
```

- 정답에 있는데 빠진 키: 1253, 1254, 1258, 1277, 1278, 1279, 1291, 1292, 1293, 1318
- 정답에 없는데 나온 키: 없음

#### M06 MSI 그래픽카드 중 VRAM 16GB 이상

29행 · 생성 1571 ms (시도 1) · 실행 - ms · 규칙 2/2

```sql
SELECT m.*, g.chipset, g.memory_type, g.memory_capacity FROM modules m JOIN graphic_cards g ON g.module_id = m.module_id WHERE m.brand = 'MSI' AND g.memory_capacity >= 16 ORDER BY m.price ASC
```

#### M07 메모리 규격별 램 개수

2행 · 생성 1207 ms (시도 1) · 실행 - ms · 규칙 2/2

```sql
SELECT r.memory_spec, COUNT(*) AS ram_count FROM rams r GROUP BY r.memory_spec
```

#### M08 50만원 이상이면서 144Hz 이상인 모니터

100행 · 생성 1387 ms (시도 1) · 실행 - ms · 규칙 2/2

```sql
SELECT m.*, mo.screen_size, mo.resolution, mo.panel_type, mo.refresh_rate, mo.aspect_ratio FROM modules m JOIN monitors mo ON mo.module_id = m.module_id WHERE m.price >= 500000 AND mo.refresh_rate >= 144 ORDER BY m.price ASC
```

- 정답에 있는데 빠진 키: 1068, 1071, 1086, 1119, 1126, 1137, 1188, 1189, 2799, 2801
- 정답에 없는데 나온 키: 없음

#### M09 제조사별로 가장 비싼 파워

16행 · 생성 1476 ms (시도 1) · 실행 - ms · 규칙 2/2

```sql
WITH ranked AS (
  SELECT m.*, p.rated_power, p.has_16pin, p.pcie_8pin_count, p.certification, p.form_factor,
         ROW_NUMBER() OVER (PARTITION BY m.brand ORDER BY m.price DESC) AS rn
  FROM modules m
  JOIN power p ON m.module_id = p.module_id
)
SELECT *
FROM ranked
WHERE rn = 1
```

#### M10 카테고리별 부품 수

8행 · 생성 1292 ms (시도 1) · 실행 - ms · 규칙 2/2

```sql
SELECT c.category_name, COUNT(*) AS part_count
FROM modules m
JOIN categories c ON m.category_id = c.category_id
GROUP BY c.category_name
ORDER BY part_count DESC
```

#### M11 그래픽카드 평균 가격보다 싼 것 중 VRAM 12GB 이상

100행 · 생성 1459 ms (시도 1) · 실행 - ms · 규칙 2/2

```sql
SELECT m.*, g.memory_capacity, g.memory_type, g.chipset
FROM modules m
JOIN graphic_cards g ON g.module_id = m.module_id
WHERE g.memory_capacity >= 12
  AND m.price < (SELECT AVG(m2.price) FROM modules m2 JOIN graphic_cards g2 ON g2.module_id = m2.module_id)
ORDER BY m.price ASC
```

- 정답에 있는데 빠진 키: 1880, 1892, 1894, 1905, 1917, 1918, 1920, 1925, 1941, 1943
- 정답에 없는데 나온 키: 없음

## 질문별 상세

<details><summary><b>N01</b> 1440p 모니터 중 165Hz 이상 — pass · 결과 표 99개</summary>

- 의도: 처음 보는 조회 질문 (일반화 확인)
- 요청: `{"question": "1440p 모니터 중 165Hz 이상", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.98, "model": "jev-1.14.0", "latency_ms": 309, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 3048 ms = 판정 309 + 생성 2387 + 실행 - ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "863", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.980", "retry_count": "1", "latency_ms": "2786"}
- 결과: 99행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, screen_size, resolution, panel_type, refresh_rate, aspect_ratio

```sql
SELECT m.*, mo.screen_size, mo.resolution, mo.panel_type, mo.refresh_rate, mo.aspect_ratio FROM modules m JOIN monitors mo ON mo.module_id = m.module_id WHERE mo.resolution LIKE '%2560x1440%' AND mo.refresh_rate >= 165 ORDER BY m.price ASC
```

```json
[
 {
  "module_id": 1163,
  "category_id": 8,
  "name": "비트엠 Newsync 27인치 QHD IPS 180Hz",
  "brand": "비트엠",
  "price": 307000,
  "performance_score": 664,
  "image_url": null,
  "screen_size": 27.0,
  "resolution": "QHD (2560x1440)",
  "panel_type": "IPS",
  "refresh_rate": 180,
  "aspect_ratio": "16:9"
 },
 {
  "module_id": 1164,
  "category_id": 8,
  "name": "비트엠 Newsync 32인치 QHD VA 165Hz",
  "brand": "비트엠",
  "price": 312000,
  "performance_score": 608,
  "image_url": null,
  "screen_size": 32.0,
  "resolution": "QHD (2560x1440)",
  "panel_type": "VA",
  "refresh_rate": 165,
  "aspect_ratio": "16:9"
 },
 {
  "module_id": 2945,
  "category_id": 8,
  "name": "비트엠 Newsync 27인치 QHD IPS 180Hz 무결점",
  "brand": "비트엠",
  "price": 317000,
  "performance_score": 664,
  "image_url": null,
  "screen_size": 27.0,
  "resolution": "QHD (2560x1440)",
  "panel_type": "IPS",
  "refresh_rate": 180,
  "aspect_ratio": "16:9"
 },
 {
  "module_id": 2947,
  "category_id": 8,
  "name": "비트엠 Newsync 32인치 QHD VA 165Hz 화이트",
  "brand": "비트엠",
  "price": 321000,
  "performance_score": 608,
  "image_url": null,
  "screen_size": 32.0,
  "resolution": "QHD (2560x1440)",
  "panel_type": "VA",
  "refresh_rate": 165,
  "aspect_ratio": "16:9"
 },
 {
  "module_id": 2948,
  "category_id": 8,
  "name": "비트엠 Newsync 32인치 QHD VA 165Hz (높낮이 조절)",
  "brand": "비트엠",
  "price": 322000,
  "performance_score": 608,
  "image_url": null,
  "screen_size": 32.0,
  "resolution": "QHD (2560x1440)",
  "panel_type": "VA",
  "refresh_rate": 165,
  "aspect_ratio": "16:9"
 }
]
```

</details>

<details><summary><b>N02</b> FHD 24인치 모니터 — pass · 결과 표 52개</summary>

- 의도: 처음 보는 조회 질문 (일반화 확인)
- 요청: `{"question": "FHD 24인치 모니터", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.95, "model": "jev-1.14.0", "latency_ms": 194, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1576 ms = 판정 194 + 생성 1318 + 실행 - ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "864", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.950", "retry_count": "1", "latency_ms": "1520"}
- 결과: 52행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, screen_size, resolution, panel_type, refresh_rate, aspect_ratio

```sql
SELECT m.*, mo.screen_size, mo.resolution, mo.panel_type, mo.refresh_rate, mo.aspect_ratio FROM modules m JOIN monitors mo ON mo.module_id = m.module_id WHERE mo.screen_size = 24 AND mo.resolution LIKE '%1920x1080%' ORDER BY m.price ASC
```

```json
[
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
 },
 {
  "module_id": 2939,
  "category_id": 8,
  "name": "알파스캔 AOC 사무용 24인치 FHD IPS 100Hz (높낮이 조절)",
  "brand": "알파스캔",
  "price": 204000,
  "performance_score": 207,
  "image_url": null,
  "screen_size": 24.0,
  "resolution": "FHD (1920x1080)",
  "panel_type": "IPS",
  "refresh_rate": 100,
  "aspect_ratio": "16:9"
 },
 {
  "module_id": 1144,
  "category_id": 8,
  "name": "주연테크 사무용 24인치 FHD IPS 100Hz",
  "brand": "주연테크",
  "price": 205000,
  "performance_score": 207,
  "image_url": null,
  "screen_size": 24.0,
  "resolution": "FHD (1920x1080)",
  "panel_type": "IPS",
  "refresh_rate": 100,
  "aspect_ratio": "16:9"
 },
 {
  "module_id": 2917,
  "category_id": 8,
  "name": "주연테크 사무용 24인치 FHD IPS 100Hz (높낮이 조절)",
  "brand": "주연테크",
  "price": 211000,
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

<details><summary><b>N03</b> 울트라와이드 WQHD 모니터 보여줘 — pass · 결과 표 34개</summary>

- 의도: 처음 보는 조회 질문 (일반화 확인)
- 요청: `{"question": "울트라와이드 WQHD 모니터 보여줘", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.89, "model": "jev-1.14.0", "latency_ms": 183, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1805 ms = 판정 183 + 생성 1586 + 실행 - ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "865", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.890", "retry_count": "1", "latency_ms": "1775"}
- 결과: 34행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, screen_size, resolution, panel_type, refresh_rate, aspect_ratio

```sql
SELECT m.*, mo.screen_size, mo.resolution, mo.panel_type, mo.refresh_rate, mo.aspect_ratio
FROM modules m
JOIN monitors mo ON mo.module_id = m.module_id
WHERE mo.resolution LIKE '%3440x1440%' AND mo.aspect_ratio IN ('21:9', '32:9')
ORDER BY m.price ASC
```

```json
[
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
  "module_id": 1062,
  "category_id": 8,
  "name": "삼성전자 오디세이 G5 34인치 WQHD VA 165Hz",
  "brand": "삼성전자",
  "price": 512000,
  "performance_score": 817,
  "image_url": null,
  "screen_size": 34.0,
  "resolution": "WQHD (3440x1440)",
  "panel_type": "VA",
  "refresh_rate": 165,
  "aspect_ratio": "21:9"
 }
]
```

</details>

<details><summary><b>N04</b> VA 패널 모니터 싼 순서로 — pass · 결과 표 47개</summary>

- 의도: 처음 보는 조회 질문 (일반화 확인)
- 요청: `{"question": "VA 패널 모니터 싼 순서로", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.89, "model": "jev-1.14.0", "latency_ms": 177, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1556 ms = 판정 177 + 생성 1333 + 실행 - ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "866", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.890", "retry_count": "1", "latency_ms": "1518"}
- 결과: 47행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, screen_size, resolution, panel_type, refresh_rate, aspect_ratio

```sql
SELECT m.*, mon.screen_size, mon.resolution, mon.panel_type, mon.refresh_rate, mon.aspect_ratio
FROM modules m
JOIN monitors mon ON mon.module_id = m.module_id
WHERE mon.panel_type = 'VA'
ORDER BY m.price ASC
```

```json
[
 {
  "module_id": 1152,
  "category_id": 8,
  "name": "한성컴퓨터 ULTRON 32인치 QHD VA 100Hz",
  "brand": "한성컴퓨터",
  "price": 273000,
  "performance_score": 369,
  "image_url": null,
  "screen_size": 32.0,
  "resolution": "QHD (2560x1440)",
  "panel_type": "VA",
  "refresh_rate": 100,
  "aspect_ratio": "16:9"
 },
 {
  "module_id": 2926,
  "category_id": 8,
  "name": "한성컴퓨터 ULTRON 32인치 QHD VA 100Hz (높낮이 조절)",
  "brand": "한성컴퓨터",
  "price": 288000,
  "performance_score": 369,
  "image_url": null,
  "screen_size": 32.0,
  "resolution": "QHD (2560x1440)",
  "panel_type": "VA",
  "refresh_rate": 100,
  "aspect_ratio": "16:9"
 },
 {
  "module_id": 1164,
  "category_id": 8,
  "name": "비트엠 Newsync 32인치 QHD VA 165Hz",
  "brand": "비트엠",
  "price": 312000,
  "performance_score": 608,
  "image_url": null,
  "screen_size": 32.0,
  "resolution": "QHD (2560x1440)",
  "panel_type": "VA",
  "refresh_rate": 165,
  "aspect_ratio": "16:9"
 },
 {
  "module_id": 2947,
  "category_id": 8,
  "name": "비트엠 Newsync 32인치 QHD VA 165Hz 화이트",
  "brand": "비트엠",
  "price": 321000,
  "performance_score": 608,
  "image_url": null,
  "screen_size": 32.0,
  "resolution": "QHD (2560x1440)",
  "panel_type": "VA",
  "refresh_rate": 165,
  "aspect_ratio": "16:9"
 },
 {
  "module_id": 2948,
  "category_id": 8,
  "name": "비트엠 Newsync 32인치 QHD VA 165Hz (높낮이 조절)",
  "brand": "비트엠",
  "price": 322000,
  "performance_score": 608,
  "image_url": null,
  "screen_size": 32.0,
  "resolution": "QHD (2560x1440)",
  "panel_type": "VA",
  "refresh_rate": 165,
  "aspect_ratio": "16:9"
 }
]
```

</details>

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

<details><summary><b>N06</b> 브론즈 600W 파워 — pass · 결과 표 2개</summary>

- 의도: 처음 보는 조회 질문 (일반화 확인)
- 요청: `{"question": "브론즈 600W 파워", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.9, "model": "jev-1.14.0", "latency_ms": 210, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 2030 ms = 판정 210 + 생성 1778 + 실행 - ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "867", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.900", "retry_count": "1", "latency_ms": "1995"}
- 결과: 2행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, rated_power, certification, has_16pin, pcie_8pin_count, form_factor

```sql
SELECT m.*, p.rated_power, p.certification, p.has_16pin, p.pcie_8pin_count, p.form_factor
FROM modules m
JOIN power p ON p.module_id = m.module_id
WHERE p.rated_power = 600
  AND p.certification = '80PLUS BRONZE'
ORDER BY m.price ASC
```

```json
[
 {
  "module_id": 601,
  "category_id": 5,
  "name": "마이크로닉스 Classic II 풀체인지 600W 80PLUS BRONZE",
  "brand": "마이크로닉스",
  "price": 65000,
  "performance_score": 85,
  "image_url": null,
  "rated_power": 600,
  "certification": "80PLUS BRONZE",
  "has_16pin": false,
  "pcie_8pin_count": 2,
  "form_factor": "ATX"
 },
 {
  "module_id": 2101,
  "category_id": 5,
  "name": "마이크로닉스 Classic II 풀체인지 600W 80PLUS BRONZE 화이트",
  "brand": "마이크로닉스",
  "price": 69000,
  "performance_score": 85,
  "image_url": null,
  "rated_power": 600,
  "certification": "80PLUS BRONZE",
  "has_16pin": false,
  "pcie_8pin_count": 2,
  "form_factor": "ATX"
 }
]
```

</details>

<details><summary><b>N07</b> 1200W 이상 파워 중 골드 등급 이상 — pass · 결과 표 45개</summary>

- 의도: 처음 보는 조회 질문 (일반화 확인)
- 요청: `{"question": "1200W 이상 파워 중 골드 등급 이상", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.96, "model": "jev-1.14.0", "latency_ms": 192, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1529 ms = 판정 192 + 생성 1284 + 실행 - ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "868", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.960", "retry_count": "1", "latency_ms": "1482"}
- 결과: 45행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, rated_power, certification, has_16pin, pcie_8pin_count, form_factor

```sql
SELECT m.*, p.rated_power, p.certification, p.has_16pin, p.pcie_8pin_count, p.form_factor FROM modules m JOIN power p ON p.module_id = m.module_id WHERE p.rated_power >= 1200 AND p.certification IN ('80PLUS GOLD', '80PLUS PLATINUM', '80PLUS TITANIUM') ORDER BY m.price ASC
```

```json
[
 {
  "module_id": 616,
  "category_id": 5,
  "name": "마이크로닉스 WIZMAX 1200W 80PLUS GOLD 풀모듈러 ATX3.1",
  "brand": "마이크로닉스",
  "price": 208000,
  "performance_score": 90,
  "image_url": null,
  "rated_power": 1200,
  "certification": "80PLUS GOLD",
  "has_16pin": true,
  "pcie_8pin_count": 8,
  "form_factor": "ATX"
 },
 {
  "module_id": 2288,
  "category_id": 5,
  "name": "ASUS TUF GAMING 1200W GOLD (벌크)",
  "brand": "ASUS",
  "price": 209000,
  "performance_score": 90,
  "image_url": null,
  "rated_power": 1200,
  "certification": "80PLUS GOLD",
  "has_16pin": true,
  "pcie_8pin_count": 8,
  "form_factor": "ATX"
 },
 {
  "module_id": 2223,
  "category_id": 5,
  "name": "잘만 TeraMax II 1200W 80PLUS GOLD (병행수입)",
  "brand": "잘만",
  "price": 215000,
  "performance_score": 90,
  "image_url": null,
  "rated_power": 1200,
  "certification": "80PLUS GOLD",
  "has_16pin": true,
  "pcie_8pin_count": 8,
  "form_factor": "ATX"
 },
 {
  "module_id": 2271,
  "category_id": 5,
  "name": "Thermaltake Toughpower GF3 1200W GOLD (벌크)",
  "brand": "Thermaltake",
  "price": 218000,
  "performance_score": 90,
  "image_url": null,
  "rated_power": 1200,
  "certification": "80PLUS GOLD",
  "has_16pin": true,
  "pcie_8pin_count": 8,
  "form_factor": "ATX"
 },
 {
  "module_id": 2125,
  "category_id": 5,
  "name": "마이크로닉스 WIZMAX 1200W 80PLUS GOLD 풀모듈러 ATX3.1 화이트",
  "brand": "마이크로닉스",
  "price": 220000,
  "performance_score": 90,
  "image_url": null,
  "rated_power": 1200,
  "certification": "80PLUS GOLD",
  "has_16pin": true,
  "pcie_8pin_count": 8,
  "form_factor": "ATX"
 }
]
```

</details>

<details><summary><b>N08</b> PCIe 8핀이 4개 이상인 파워 — pass · 결과 표 100개 · 잘림</summary>

- 의도: 처음 보는 조회 질문 (일반화 확인)
- 요청: `{"question": "PCIe 8핀이 4개 이상인 파워", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.96, "model": "jev-1.14.0", "latency_ms": 194, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1521 ms = 판정 194 + 생성 1256 + 실행 - ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "869", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.960", "retry_count": "1", "latency_ms": "1457"}
- 결과: 100행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, pcie_8pin_count

```sql
SELECT m.*, p.pcie_8pin_count FROM modules m JOIN power p ON p.module_id = m.module_id WHERE p.pcie_8pin_count >= 4 ORDER BY m.price ASC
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
  "pcie_8pin_count": 4
 },
 {
  "module_id": 2276,
  "category_id": 5,
  "name": "Thermaltake Smart BX1 750W BRONZE (벌크)",
  "brand": "Thermaltake",
  "price": 109000,
  "performance_score": 85,
  "image_url": null,
  "pcie_8pin_count": 4
 },
 {
  "module_id": 2225,
  "category_id": 5,
  "name": "잘만 GigaMax III 750W 80PLUS BRONZE (벌크)",
  "brand": "잘만",
  "price": 110000,
  "performance_score": 85,
  "image_url": null,
  "pcie_8pin_count": 4
 },
 {
  "module_id": 2232,
  "category_id": 5,
  "name": "쿨러마스터 MWE BRONZE V2 750W (벌크)",
  "brand": "쿨러마스터",
  "price": 112000,
  "performance_score": 85,
  "image_url": null,
  "pcie_8pin_count": 4
 },
 {
  "module_id": 2260,
  "category_id": 5,
  "name": "be quiet! SYSTEM POWER 10 750W BRONZE (병행수입)",
  "brand": "be quiet!",
  "price": 113000,
  "performance_score": 85,
  "image_url": null,
  "pcie_8pin_count": 4
 }
]
```

</details>

<details><summary><b>N09</b> 4TB SSD 보여줘 — pass · 결과 표 58개</summary>

- 의도: 처음 보는 조회 질문 (일반화 확인)
- 요청: `{"question": "4TB SSD 보여줘", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.95, "model": "jev-1.14.0", "latency_ms": 182, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1553 ms = 판정 182 + 생성 1328 + 실행 - ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "870", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.950", "retry_count": "1", "latency_ms": "1517"}
- 결과: 58행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, module_id, form_factor, capacity, read_speed, write_speed

```sql
SELECT m.*, s.* FROM modules m JOIN ssds s ON s.module_id = m.module_id WHERE s.capacity BETWEEN 3840 AND 4096
```

```json
[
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
 },
 {
  "module_id": 760,
  "category_id": 6,
  "name": "삼성전자 990 EVO Plus M.2 NVMe 4TB",
  "brand": "삼성전자",
  "price": 475000,
  "performance_score": 46265,
  "image_url": null,
  "form_factor": "M.2 2280",
  "capacity": 4000,
  "read_speed": 7250,
  "write_speed": 6300
 },
 {
  "module_id": 770,
  "category_id": 6,
  "name": "삼성전자 870 EVO 4TB",
  "brand": "삼성전자",
  "price": 455000,
  "performance_score": 4587,
  "image_url": null,
  "form_factor": "2.5인치",
  "capacity": 4000,
  "read_speed": 560,
  "write_speed": 530
 },
 {
  "module_id": 773,
  "category_id": 6,
  "name": "삼성전자 870 QVO 4TB",
  "brand": "삼성전자",
  "price": 355000,
  "performance_score": 4789,
  "image_url": null,
  "form_factor": "2.5인치",
  "capacity": 4000,
  "read_speed": 560,
  "write_speed": 530
 },
 {
  "module_id": 784,
  "category_id": 6,
  "name": "WD Black SN850X M.2 NVMe 4TB",
  "brand": "Western Digital",
  "price": 475000,
  "performance_score": 48643,
  "image_url": null,
  "form_factor": "M.2 2280",
  "capacity": 4000,
  "read_speed": 7300,
  "write_speed": 6600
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

<details><summary><b>N11</b> 500GB SSD 전부 — pass · 결과 표 45개</summary>

- 의도: 처음 보는 조회 질문 (일반화 확인)
- 요청: `{"question": "500GB SSD 전부", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.86, "model": "jev-1.14.0", "latency_ms": 199, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1468 ms = 판정 199 + 생성 1232 + 실행 - ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "871", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.860", "retry_count": "1", "latency_ms": "1438"}
- 결과: 45행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, module_id, form_factor, capacity, read_speed, write_speed

```sql
SELECT m.*, s.* FROM modules m JOIN ssds s ON s.module_id = m.module_id WHERE s.capacity = 500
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

<details><summary><b>N12</b> RTX 5080 그래픽카드 — pass · 결과 표 13개</summary>

- 의도: 처음 보는 조회 질문 (일반화 확인)
- 요청: `{"question": "RTX 5080 그래픽카드", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.84, "model": "jev-1.14.0", "latency_ms": 184, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1522 ms = 판정 184 + 생성 1299 + 실행 - ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "872", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.840", "retry_count": "1", "latency_ms": "1490"}
- 결과: 13행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports

```sql
SELECT m.*, g.*
FROM modules m
JOIN graphic_cards g ON g.module_id = m.module_id
WHERE g.chipset = 'GeForce RTX 5080'
```

```json
[
 {
  "module_id": 472,
  "category_id": 4,
  "name": "GIGABYTE 지포스 RTX 5080 EAGLE OC 16GB",
  "brand": "GIGABYTE",
  "price": 1847000,
  "performance_score": 36482,
  "image_url": null,
  "chipset": "GeForce RTX 5080",
  "memory_type": "GDDR7",
  "memory_capacity": 16,
  "length_mm": 350,
  "recommended_power": 850,
  "uses_16pin": true,
  "pcie_8pin_count": 3,
  "ports": "HDMI 2.1b x1, DP 2.1b x3"
 },
 {
  "module_id": 504,
  "category_id": 4,
  "name": "MSI 지포스 RTX 5080 벤투스 3X OC 16GB",
  "brand": "MSI",
  "price": 1802000,
  "performance_score": 36576,
  "image_url": null,
  "chipset": "GeForce RTX 5080",
  "memory_type": "GDDR7",
  "memory_capacity": 16,
  "length_mm": 354,
  "recommended_power": 850,
  "uses_16pin": true,
  "pcie_8pin_count": 3,
  "ports": "HDMI 2.1b x1, DP 2.1b x3"
 },
 {
  "module_id": 534,
  "category_id": 4,
  "name": "갤럭시 GALAX 지포스 RTX 5080 EX 게이머 OC 16GB",
  "brand": "갤럭시",
  "price": 1849000,
  "performance_score": 36707,
  "image_url": null,
  "chipset": "GeForce RTX 5080",
  "memory_type": "GDDR7",
  "memory_capacity": 16,
  "length_mm": 349,
  "recommended_power": 850,
  "uses_16pin": true,
  "pcie_8pin_count": 3,
  "ports": "HDMI 2.1b x1, DP 2.1b x3"
 },
 {
  "module_id": 566,
  "category_id": 4,
  "name": "ASUS TUF Gaming 지포스 RTX 5080 OC 16GB",
  "brand": "ASUS",
  "price": 2044000,
  "performance_score": 36984,
  "image_url": null,
  "chipset": "GeForce RTX 5080",
  "memory_type": "GDDR7",
  "memory_capacity": 16,
  "length_mm": 375,
  "recommended_power": 850,
  "uses_16pin": true,
  "pcie_8pin_count": 3,
  "ports": "HDMI 2.1b x1, DP 2.1b x3"
 },
 {
  "module_id": 594,
  "category_id": 4,
  "name": "MSI 지포스 RTX 5080 게이밍 X 트리오 16GB",
  "brand": "MSI",
  "price": 2002000,
  "performance_score": 37067,
  "image_url": null,
  "chipset": "GeForce RTX 5080",
  "memory_type": "GDDR7",
  "memory_capacity": 16,
  "length_mm": 356,
  "recommended_power": 850,
  "uses_16pin": true,
  "pcie_8pin_count": 3,
  "ports": "HDMI 2.1b x1, DP 2.1b 
```

</details>

<details><summary><b>N13</b> 라데온 RX 7600 그래픽카드 보여줘 — pass · 결과 표 14개</summary>

- 의도: 처음 보는 조회 질문 (일반화 확인)
- 요청: `{"question": "라데온 RX 7600 그래픽카드 보여줘", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.98, "model": "jev-1.14.0", "latency_ms": 187, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1581 ms = 판정 187 + 생성 1369 + 실행 - ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "873", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.980", "retry_count": "1", "latency_ms": "1562"}
- 결과: 14행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports

```sql
SELECT m.*, g.chipset, g.memory_type, g.memory_capacity, g.length_mm, g.recommended_power, g.uses_16pin, g.pcie_8pin_count, g.ports FROM modules m JOIN graphic_cards g ON g.module_id = m.module_id WHERE g.chipset = 'Radeon RX 7600'
```

```json
[
 {
  "module_id": 455,
  "category_id": 4,
  "name": "XFX 라데온 RX 7600 SPEEDSTER SWFT 210 8GB",
  "brand": "XFX",
  "price": 369000,
  "performance_score": 16430,
  "image_url": null,
  "chipset": "Radeon RX 7600",
  "memory_type": "GDDR6",
  "memory_capacity": 8,
  "length_mm": 241,
  "recommended_power": 550,
  "uses_16pin": false,
  "pcie_8pin_count": 1,
  "ports": "HDMI 2.1 x1, DP 2.1 x3"
 },
 {
  "module_id": 475,
  "category_id": 4,
  "name": "PowerColor 라데온 RX 7600 Fighter 8GB",
  "brand": "PowerColor",
  "price": 360000,
  "performance_score": 16462,
  "image_url": null,
  "chipset": "Radeon RX 7600",
  "memory_type": "GDDR6",
  "memory_capacity": 8,
  "length_mm": 241,
  "recommended_power": 550,
  "uses_16pin": false,
  "pcie_8pin_count": 1,
  "ports": "HDMI 2.1 x1, DP 2.1 x2"
 },
 {
  "module_id": 507,
  "category_id": 4,
  "name": "ASRock 라데온 RX 7600 Challenger OC 8GB",
  "brand": "ASRock",
  "price": 365000,
  "performance_score": 16500,
  "image_url": null,
  "chipset": "Radeon RX 7600",
  "memory_type": "GDDR6",
  "memory_capacity": 8,
  "length_mm": 231,
  "recommended_power": 550,
  "uses_16pin": false,
  "pcie_8pin_count": 1,
  "ports": "HDMI 2.1 x1, DP 2.1 x2"
 },
 {
  "module_id": 537,
  "category_id": 4,
  "name": "PowerColor 라데온 RX 7600 Hellhound 8GB",
  "brand": "PowerColor",
  "price": 402000,
  "performance_score": 16555,
  "image_url": null,
  "chipset": "Radeon RX 7600",
  "memory_type": "GDDR6",
  "memory_capacity": 8,
  "length_mm": 253,
  "recommended_power": 550,
  "uses_16pin": false,
  "pcie_8pin_count": 1,
  "ports": "HDMI 2.1 x1, DP 2.1 x2"
 },
 {
  "module_id": 569,
  "category_id": 4,
  "name": "GIGABYTE 라데온 RX 7600 GAMING OC 8GB",
  "brand": "GIGABYTE",
  "price": 396000,
  "performance_score": 16545,
  "image_url": null,
  "chipset": "Radeon RX 7600",
  "memory_type": "GDDR6",
  "memory_capacity": 8,
  "length_mm": 255,
  "recommended_power": 550,
  "uses_16pin": false,
  "pcie_8pin_count": 1,
  "ports": "HDMI 2.1 x1, DP 2.1 x
```

</details>

<details><summary><b>N14</b> 인텔 Arc 그래픽카드 전부 — pass · 결과 표 29개</summary>

- 의도: 처음 보는 조회 질문 (일반화 확인)
- 요청: `{"question": "인텔 Arc 그래픽카드 전부", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.96, "model": "jev-1.14.0", "latency_ms": 178, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1555 ms = 판정 178 + 생성 1347 + 실행 - ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "874", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.960", "retry_count": "1", "latency_ms": "1531"}
- 결과: 29행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url

```sql
SELECT m.* FROM modules m JOIN graphic_cards g ON g.module_id = m.module_id WHERE g.chipset LIKE 'Intel Arc%'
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
  "image_url": null
 },
 {
  "module_id": 486,
  "category_id": 4,
  "name": "Sparkle 인텔 Arc A770 TITAN OC 16GB",
  "brand": "Sparkle",
  "price": 434000,
  "performance_score": 13816,
  "image_url": null
 },
 {
  "module_id": 487,
  "category_id": 4,
  "name": "ASRock 인텔 Arc B570 Challenger OC 10GB",
  "brand": "ASRock",
  "price": 314000,
  "performance_score": 13540,
  "image_url": null
 },
 {
  "module_id": 488,
  "category_id": 4,
  "name": "ASRock 인텔 Arc B580 Steel Legend 12GB",
  "brand": "ASRock",
  "price": 424000,
  "performance_score": 15435,
  "image_url": null
 },
 {
  "module_id": 517,
  "category_id": 4,
  "name": "ASRock 인텔 Arc A750 Challenger OC 8GB",
  "brand": "ASRock",
  "price": 277000,
  "performance_score": 12515,
  "image_url": null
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

<details><summary><b>N16</b> VRAM 8GB 그래픽카드 중 가장 싼 3개 — pass · 결과 표 3개</summary>

- 의도: 처음 보는 조회 질문 (일반화 확인)
- 요청: `{"question": "VRAM 8GB 그래픽카드 중 가장 싼 3개", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.99, "model": "jev-1.14.0", "latency_ms": 195, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1544 ms = 판정 195 + 생성 1307 + 실행 - ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "875", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.990", "retry_count": "1", "latency_ms": "1508"}
- 결과: 3행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url

```sql
SELECT m.* FROM modules m JOIN graphic_cards g ON g.module_id = m.module_id WHERE g.memory_capacity = 8 ORDER BY m.price ASC LIMIT 3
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
  "image_url": null
 },
 {
  "module_id": 2051,
  "category_id": 4,
  "name": "SAPPHIRE 라데온 RX 6600 PULSE 8GB (병행수입)",
  "brand": "SAPPHIRE",
  "price": 266000,
  "performance_score": 15146,
  "image_url": null
 },
 {
  "module_id": 2025,
  "category_id": 4,
  "name": "ZOTAC GAMING 지포스 RTX 3050 Twin Edge OC 8GB (병행수입)",
  "brand": "ZOTAC",
  "price": 269000,
  "performance_score": 12819,
  "image_url": null
 }
]
```

</details>

<details><summary><b>N17</b> 길이 320mm 넘는 그래픽카드 — pass · 결과 표 90개</summary>

- 의도: 처음 보는 조회 질문 (일반화 확인)
- 요청: `{"question": "길이 320mm 넘는 그래픽카드", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.98, "model": "jev-1.14.0", "latency_ms": 183, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1585 ms = 판정 183 + 생성 1335 + 실행 - ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "876", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.980", "retry_count": "1", "latency_ms": "1525"}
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

<details><summary><b>N18</b> 권장 파워 850W 이상인 그래픽카드 — pass · 결과 표 39개</summary>

- 의도: 처음 보는 조회 질문 (일반화 확인)
- 요청: `{"question": "권장 파워 850W 이상인 그래픽카드", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.95, "model": "jev-1.14.0", "latency_ms": 230, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1492 ms = 판정 230 + 생성 1227 + 실행 - ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "877", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.950", "retry_count": "1", "latency_ms": "1464"}
- 결과: 39행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports

```sql
SELECT m.*, g.*
FROM modules m
JOIN graphic_cards g ON g.module_id = m.module_id
WHERE g.recommended_power >= 850
ORDER BY m.price ASC
```

```json
[
 {
  "module_id": 1954,
  "category_id": 4,
  "name": "MSI 지포스 RTX 5080 벤투스 3X OC 16GB (병행수입)",
  "brand": "MSI",
  "price": 1699000,
  "performance_score": 36576,
  "image_url": null,
  "chipset": "GeForce RTX 5080",
  "memory_type": "GDDR7",
  "memory_capacity": 16,
  "length_mm": 354,
  "recommended_power": 850,
  "uses_16pin": true,
  "pcie_8pin_count": 3,
  "ports": "HDMI 2.1b x1, DP 2.1b x3"
 },
 {
  "module_id": 1998,
  "category_id": 4,
  "name": "갤럭시 GALAX 지포스 RTX 5080 EX 게이머 OC 16GB (병행수입)",
  "brand": "갤럭시",
  "price": 1731000,
  "performance_score": 36707,
  "image_url": null,
  "chipset": "GeForce RTX 5080",
  "memory_type": "GDDR7",
  "memory_capacity": 16,
  "length_mm": 349,
  "recommended_power": 850,
  "uses_16pin": true,
  "pcie_8pin_count": 3,
  "ports": "HDMI 2.1b x1, DP 2.1b x3"
 },
 {
  "module_id": 504,
  "category_id": 4,
  "name": "MSI 지포스 RTX 5080 벤투스 3X OC 16GB",
  "brand": "MSI",
  "price": 1802000,
  "performance_score": 36576,
  "image_url": null,
  "chipset": "GeForce RTX 5080",
  "memory_type": "GDDR7",
  "memory_capacity": 16,
  "length_mm": 354,
  "recommended_power": 850,
  "uses_16pin": true,
  "pcie_8pin_count": 3,
  "ports": "HDMI 2.1b x1, DP 2.1b x3"
 },
 {
  "module_id": 472,
  "category_id": 4,
  "name": "GIGABYTE 지포스 RTX 5080 EAGLE OC 16GB",
  "brand": "GIGABYTE",
  "price": 1847000,
  "performance_score": 36482,
  "image_url": null,
  "chipset": "GeForce RTX 5080",
  "memory_type": "GDDR7",
  "memory_capacity": 16,
  "length_mm": 350,
  "recommended_power": 850,
  "uses_16pin": true,
  "pcie_8pin_count": 3,
  "ports": "HDMI 2.1b x1, DP 2.1b x3"
 },
 {
  "module_id": 534,
  "category_id": 4,
  "name": "갤럭시 GALAX 지포스 RTX 5080 EX 게이머 OC 16GB",
  "brand": "갤럭시",
  "price": 1849000,
  "performance_score": 36707,
  "image_url": null,
  "chipset": "GeForce RTX 5080",
  "memory_type": "GDDR7",
  "memory_capacity": 16,
  "length_mm": 349,
  "recommended_power": 850,
  "uses_16pin": true,
  "pcie_8pin_count": 3,
  "ports": "HDMI 2
```

</details>

<details><summary><b>N19</b> B760 메인보드 중 DDR4 지원 — pass · 결과 표 31개</summary>

- 의도: 처음 보는 조회 질문 (일반화 확인)
- 요청: `{"question": "B760 메인보드 중 DDR4 지원", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.98, "model": "jev-1.14.0", "latency_ms": 185, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1623 ms = 판정 185 + 생성 1408 + 실행 - ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "878", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.980", "retry_count": "1", "latency_ms": "1599"}
- 결과: 31행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url

```sql
SELECT m.* FROM modules m JOIN main_boards mb ON mb.module_id = m.module_id WHERE mb.chipset = 'B760' AND mb.memory_spec = 'DDR4' ORDER BY m.price ASC
```

```json
[
 {
  "module_id": 1502,
  "category_id": 2,
  "name": "MSI PRO B760M-E DDR4 (병행수입)",
  "brand": "MSI",
  "price": 111000,
  "performance_score": null,
  "image_url": null
 },
 {
  "module_id": 211,
  "category_id": 2,
  "name": "ASRock B760M-HDV/M.2 D4",
  "brand": "ASRock",
  "price": 119000,
  "performance_score": null,
  "image_url": null
 },
 {
  "module_id": 201,
  "category_id": 2,
  "name": "MSI PRO B760M-E DDR4",
  "brand": "MSI",
  "price": 119000,
  "performance_score": null,
  "image_url": null
 },
 {
  "module_id": 1501,
  "category_id": 2,
  "name": "MSI PRO B760M-E DDR4 화이트",
  "brand": "MSI",
  "price": 123000,
  "performance_score": null,
  "image_url": null
 },
 {
  "module_id": 1521,
  "category_id": 2,
  "name": "ASRock B760M-HDV/M.2 D4 화이트",
  "brand": "ASRock",
  "price": 126000,
  "performance_score": null,
  "image_url": null
 }
]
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

<details><summary><b>N21</b> M-ATX 메인보드 중 AM5 — pass · 결과 표 65개</summary>

- 의도: 처음 보는 조회 질문 (일반화 확인)
- 요청: `{"question": "M-ATX 메인보드 중 AM5", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.96, "model": "jev-1.14.0", "latency_ms": 215, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1715 ms = 판정 215 + 생성 1445 + 실행 - ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "879", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.960", "retry_count": "1", "latency_ms": "1666"}
- 결과: 65행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url

```sql
SELECT m.* FROM modules m JOIN main_boards mb ON mb.module_id = m.module_id WHERE mb.form_factor = 'M-ATX' AND mb.socket = 'AM5' ORDER BY m.price ASC
```

```json
[
 {
  "module_id": 1626,
  "category_id": 2,
  "name": "ASRock A620M-HDV/M.2+ (병행수입)",
  "brand": "ASRock",
  "price": 103000,
  "performance_score": null,
  "image_url": null
 },
 {
  "module_id": 277,
  "category_id": 2,
  "name": "GIGABYTE A620M S2H",
  "brand": "GIGABYTE",
  "price": 109000,
  "performance_score": null,
  "image_url": null
 },
 {
  "module_id": 282,
  "category_id": 2,
  "name": "ASRock A620M-HDV/M.2+",
  "brand": "ASRock",
  "price": 109000,
  "performance_score": null,
  "image_url": null
 },
 {
  "module_id": 281,
  "category_id": 2,
  "name": "MSI PRO A620M-E",
  "brand": "MSI",
  "price": 109000,
  "performance_score": null,
  "image_url": null
 },
 {
  "module_id": 1619,
  "category_id": 2,
  "name": "GIGABYTE A620M S2H 화이트",
  "brand": "GIGABYTE",
  "price": 114000,
  "performance_score": null,
  "image_url": null
 }
]
```

</details>

<details><summary><b>N22</b> 최대 메모리 192GB 이상 지원하는 보드 — pass · 결과 표 100개 · 잘림</summary>

- 의도: 처음 보는 조회 질문 (일반화 확인)
- 요청: `{"question": "최대 메모리 192GB 이상 지원하는 보드", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.98, "model": "jev-1.14.0", "latency_ms": 183, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1461 ms = 판정 183 + 생성 1233 + 실행 - ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "880", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.980", "retry_count": "1", "latency_ms": "1422"}
- 결과: 100행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset

```sql
SELECT m.*, mb.*
FROM modules m
JOIN main_boards mb ON mb.module_id = m.module_id
WHERE mb.max_memory_gb >= 192
```

```json
[
 {
  "module_id": 151,
  "category_id": 2,
  "name": "MSI MAG B760M 박격포 II",
  "brand": "MSI",
  "price": 219000,
  "performance_score": null,
  "image_url": null,
  "socket": "LGA1700",
  "form_factor": "M-ATX",
  "memory_spec": "DDR5",
  "memory_slots": 4,
  "max_memory_gb": 192,
  "has_video_output": true,
  "chipset": "B760"
 },
 {
  "module_id": 152,
  "category_id": 2,
  "name": "GIGABYTE Z790 AORUS ELITE AX",
  "brand": "GIGABYTE",
  "price": 389000,
  "performance_score": null,
  "image_url": null,
  "socket": "LGA1700",
  "form_factor": "ATX",
  "memory_spec": "DDR5",
  "memory_slots": 4,
  "max_memory_gb": 192,
  "has_video_output": true,
  "chipset": "Z790"
 },
 {
  "module_id": 153,
  "category_id": 2,
  "name": "ASRock B650M Pro RS",
  "brand": "ASRock",
  "price": 179000,
  "performance_score": null,
  "image_url": null,
  "socket": "AM5",
  "form_factor": "M-ATX",
  "memory_spec": "DDR5",
  "memory_slots": 4,
  "max_memory_gb": 192,
  "has_video_output": true,
  "chipset": "B650"
 },
 {
  "module_id": 154,
  "category_id": 2,
  "name": "MSI MAG B650 토마호크 WIFI",
  "brand": "MSI",
  "price": 289000,
  "performance_score": null,
  "image_url": null,
  "socket": "AM5",
  "form_factor": "ATX",
  "memory_spec": "DDR5",
  "memory_slots": 4,
  "max_memory_gb": 192,
  "has_video_output": true,
  "chipset": "B650"
 },
 {
  "module_id": 157,
  "category_id": 2,
  "name": "ASUS ROG MAXIMUS Z790 HERO",
  "brand": "ASUS",
  "price": 899000,
  "performance_score": null,
  "image_url": null,
  "socket": "LGA1700",
  "form_factor": "ATX",
  "memory_spec": "DDR5",
  "memory_slots": 4,
  "max_memory_gb": 192,
  "has_video_output": true,
  "chipset": "Z790"
 }
]
```

</details>

<details><summary><b>N23</b> 영상 출력 없는 메인보드 — pass · 결과 표 12개</summary>

- 의도: 처음 보는 조회 질문 (일반화 확인)
- 요청: `{"question": "영상 출력 없는 메인보드", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.98, "model": "jev-1.14.0", "latency_ms": 191, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1760 ms = 판정 191 + 생성 1547 + 실행 - ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "881", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.980", "retry_count": "1", "latency_ms": "1744"}
- 결과: 12행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url

```sql
SELECT m.* FROM modules m JOIN main_boards mb ON mb.module_id = m.module_id WHERE mb.has_video_output = 0 ORDER BY m.price ASC
```

```json
[
 {
  "module_id": 1632,
  "category_id": 2,
  "name": "MSI MPG X570 GAMING PLUS (병행수입)",
  "brand": "MSI",
  "price": 190000,
  "performance_score": null,
  "image_url": null
 },
 {
  "module_id": 287,
  "category_id": 2,
  "name": "MSI MPG X570 GAMING PLUS",
  "brand": "MSI",
  "price": 199000,
  "performance_score": null,
  "image_url": null
 },
 {
  "module_id": 1460,
  "category_id": 2,
  "name": "ASRock Z790 Taichi Lite (병행수입)",
  "brand": "ASRock",
  "price": 533000,
  "performance_score": null,
  "image_url": null
 },
 {
  "module_id": 173,
  "category_id": 2,
  "name": "ASRock Z790 Taichi Lite",
  "brand": "ASRock",
  "price": 569000,
  "performance_score": null,
  "image_url": null
 },
 {
  "module_id": 1459,
  "category_id": 2,
  "name": "ASRock Z790 Taichi Lite WiFi",
  "brand": "ASRock",
  "price": 589000,
  "performance_score": null,
  "image_url": null
 }
]
```

</details>

<details><summary><b>N24</b> ASUS 메인보드 전부 — pass · 결과 표 100개 · 잘림</summary>

- 의도: 처음 보는 조회 질문 (일반화 확인)
- 요청: `{"question": "ASUS 메인보드 전부", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.94, "model": "jev-1.14.0", "latency_ms": 184, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1544 ms = 판정 184 + 생성 1316 + 실행 - ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "882", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.940", "retry_count": "1", "latency_ms": "1508"}
- 결과: 100행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url

```sql
SELECT m.* FROM modules m JOIN main_boards mb ON mb.module_id = m.module_id WHERE m.brand = 'ASUS' AND m.category_id = (SELECT category_id FROM categories WHERE category_name = 'MAINBOARD') ORDER BY m.price ASC
```

```json
[
 {
  "module_id": 1650,
  "category_id": 2,
  "name": "ASUS PRIME A520M-E (병행수입)",
  "brand": "ASUS",
  "price": 73000,
  "performance_score": null,
  "image_url": null
 },
 {
  "module_id": 300,
  "category_id": 2,
  "name": "ASUS PRIME A520M-E",
  "brand": "ASUS",
  "price": 79000,
  "performance_score": null,
  "image_url": null
 },
 {
  "module_id": 1537,
  "category_id": 2,
  "name": "ASUS PRIME H610M-E D4 (병행수입)",
  "brand": "ASUS",
  "price": 94000,
  "performance_score": null,
  "image_url": null
 },
 {
  "module_id": 220,
  "category_id": 2,
  "name": "ASUS PRIME H610M-E D4",
  "brand": "ASUS",
  "price": 99000,
  "performance_score": null,
  "image_url": null
 },
 {
  "module_id": 1536,
  "category_id": 2,
  "name": "ASUS PRIME H610M-E D4 화이트",
  "brand": "ASUS",
  "price": 104000,
  "performance_score": null,
  "image_url": null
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

<details><summary><b>N26</b> 128GB 램 보여줘 — pass · 결과 표 21개</summary>

- 의도: 처음 보는 조회 질문 (일반화 확인)
- 요청: `{"question": "128GB 램 보여줘", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.98, "model": "jev-1.14.0", "latency_ms": 195, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1395 ms = 판정 195 + 생성 1160 + 실행 - ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "883", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.980", "retry_count": "1", "latency_ms": "1361"}
- 결과: 21행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url

```sql
SELECT m.* FROM modules m JOIN rams r ON r.module_id = m.module_id WHERE r.capacity = 128
```

```json
[
 {
  "module_id": 316,
  "category_id": 3,
  "name": "Corsair Vengeance LPX DDR4-3200 CL16 128GB(32Gx4)",
  "brand": "Corsair",
  "price": 391000,
  "performance_score": 51200,
  "image_url": null
 },
 {
  "module_id": 321,
  "category_id": 3,
  "name": "Corsair Vengeance LPX DDR4-3600 CL18 128GB(32Gx4)",
  "brand": "Corsair",
  "price": 429000,
  "performance_score": 57600,
  "image_url": null
 },
 {
  "module_id": 363,
  "category_id": 3,
  "name": "G.SKILL Ripjaws S5 DDR5-5600 CL28 128GB(32Gx4)",
  "brand": "G.SKILL",
  "price": 592000,
  "performance_score": 89600,
  "image_url": null
 },
 {
  "module_id": 368,
  "category_id": 3,
  "name": "G.SKILL Ripjaws S5 DDR5-6000 CL30 128GB(32Gx4)",
  "brand": "G.SKILL",
  "price": 626000,
  "performance_score": 96000,
  "image_url": null
 },
 {
  "module_id": 373,
  "category_id": 3,
  "name": "Corsair Vengeance DDR5-5600 CL36 128GB(32Gx4)",
  "brand": "Corsair",
  "price": 617000,
  "performance_score": 89600,
  "image_url": null
 }
]
```

</details>

<details><summary><b>N27</b> DDR4 램 중 1개짜리(단일 모듈) — pass · 결과 표 37개</summary>

- 의도: 처음 보는 조회 질문 (일반화 확인)
- 요청: `{"question": "DDR4 램 중 1개짜리(단일 모듈)", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.95, "model": "jev-1.14.0", "latency_ms": 185, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1570 ms = 판정 185 + 생성 1356 + 실행 - ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "884", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.950", "retry_count": "1", "latency_ms": "1547"}
- 결과: 37행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, memory_spec, capacity, clock, package_count

```sql
SELECT m.*, r.memory_spec, r.capacity, r.clock, r.package_count FROM modules m JOIN rams r ON r.module_id = m.module_id WHERE r.memory_spec = 'DDR4' AND r.package_count = 1
```

```json
[
 {
  "module_id": 301,
  "category_id": 3,
  "name": "삼성전자 DDR4-3200 16GB",
  "brand": "삼성전자",
  "price": 45000,
  "performance_score": 25600,
  "image_url": null,
  "memory_spec": "DDR4",
  "capacity": 16,
  "clock": 3200,
  "package_count": 1
 },
 {
  "module_id": 307,
  "category_id": 3,
  "name": "삼성전자 DDR4-3200 8GB",
  "brand": "삼성전자",
  "price": 29000,
  "performance_score": 25600,
  "image_url": null,
  "memory_spec": "DDR4",
  "capacity": 8,
  "clock": 3200,
  "package_count": 1
 },
 {
  "module_id": 308,
  "category_id": 3,
  "name": "삼성전자 DDR4-3200 32GB",
  "brand": "삼성전자",
  "price": 91000,
  "performance_score": 25600,
  "image_url": null,
  "memory_spec": "DDR4",
  "capacity": 32,
  "clock": 3200,
  "package_count": 1
 },
 {
  "module_id": 334,
  "category_id": 3,
  "name": "삼성전자 DDR4-2666 8GB",
  "brand": "삼성전자",
  "price": 28000,
  "performance_score": 21328,
  "image_url": null,
  "memory_spec": "DDR4",
  "capacity": 8,
  "clock": 2666,
  "package_count": 1
 },
 {
  "module_id": 335,
  "category_id": 3,
  "name": "삼성전자 DDR4-2666 16GB",
  "brand": "삼성전자",
  "price": 48000,
  "performance_score": 21328,
  "image_url": null,
  "memory_spec": "DDR4",
  "capacity": 16,
  "clock": 2666,
  "package_count": 1
 }
]
```

</details>

<details><summary><b>N28</b> G.SKILL 램 중 DDR5 — pass · 결과 표 71개</summary>

- 의도: 처음 보는 조회 질문 (일반화 확인)
- 요청: `{"question": "G.SKILL 램 중 DDR5", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.87, "model": "jev-1.14.0", "latency_ms": 192, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1480 ms = 판정 192 + 생성 1251 + 실행 - ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "885", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.870", "retry_count": "1", "latency_ms": "1449"}
- 결과: 71행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url

```sql
SELECT m.* FROM modules m JOIN rams r ON r.module_id = m.module_id WHERE m.brand = 'G.SKILL' AND r.memory_spec = 'DDR5'
```

```json
[
 {
  "module_id": 306,
  "category_id": 3,
  "name": "G.SKILL Trident Z5 Neo DDR5-6000 CL30 64GB(32Gx2)",
  "brand": "G.SKILL",
  "price": 319000,
  "performance_score": 96000,
  "image_url": null
 },
 {
  "module_id": 327,
  "category_id": 3,
  "name": "G.SKILL Trident Z5 Neo DDR5-6000 CL30 32GB(16Gx2)",
  "brand": "G.SKILL",
  "price": 176000,
  "performance_score": 96000,
  "image_url": null
 },
 {
  "module_id": 328,
  "category_id": 3,
  "name": "G.SKILL Trident Z5 Neo DDR5-6000 CL30 96GB(48Gx2)",
  "brand": "G.SKILL",
  "price": 512000,
  "performance_score": 96000,
  "image_url": null
 },
 {
  "module_id": 329,
  "category_id": 3,
  "name": "G.SKILL Trident Z5 Neo DDR5-6400 CL32 64GB(32Gx2)",
  "brand": "G.SKILL",
  "price": 363000,
  "performance_score": 102400,
  "image_url": null
 },
 {
  "module_id": 330,
  "category_id": 3,
  "name": "G.SKILL Trident Z5 Neo DDR5-6400 CL32 32GB(16Gx2)",
  "brand": "G.SKILL",
  "price": 185000,
  "performance_score": 102400,
  "image_url": null
 }
]
```

</details>

<details><summary><b>N29</b> 12코어 CPU — pass · 결과 표 35개</summary>

- 의도: 처음 보는 조회 질문 (일반화 확인)
- 요청: `{"question": "12코어 CPU", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.84, "model": "jev-1.14.0", "latency_ms": 193, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1420 ms = 판정 193 + 생성 1200 + 실행 - ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "886", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.840", "retry_count": "1", "latency_ms": "1399"}
- 결과: 35행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url

```sql
SELECT m.* FROM modules m JOIN cpus c ON c.module_id = m.module_id WHERE c.cores = 12 ORDER BY m.performance_score DESC, m.price ASC
```

```json
[
 {
  "module_id": 1421,
  "category_id": 1,
  "name": "AMD 라이젠9 9900X (병행수입)",
  "brand": "AMD",
  "price": 557000,
  "performance_score": 54500,
  "image_url": null
 },
 {
  "module_id": 1420,
  "category_id": 1,
  "name": "AMD 라이젠9 9900X (벌크)",
  "brand": "AMD",
  "price": 579000,
  "performance_score": 54500,
  "image_url": null
 },
 {
  "module_id": 133,
  "category_id": 1,
  "name": "AMD 라이젠9 9900X",
  "brand": "AMD",
  "price": 619000,
  "performance_score": 54500,
  "image_url": null
 },
 {
  "module_id": 1422,
  "category_id": 1,
  "name": "AMD 라이젠9 9900X3D (벌크)",
  "brand": "AMD",
  "price": 738000,
  "performance_score": 54000,
  "image_url": null
 },
 {
  "module_id": 134,
  "category_id": 1,
  "name": "AMD 라이젠9 9900X3D",
  "brand": "AMD",
  "price": 799000,
  "performance_score": 54000,
  "image_url": null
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

<details><summary><b>N31</b> TDP 120W 넘는 CPU — pass · 결과 표 70개</summary>

- 의도: 처음 보는 조회 질문 (일반화 확인)
- 요청: `{"question": "TDP 120W 넘는 CPU", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.98, "model": "jev-1.14.0", "latency_ms": 189, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1450 ms = 판정 189 + 생성 1223 + 실행 - ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "887", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.980", "retry_count": "1", "latency_ms": "1418"}
- 결과: 70행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, tdp_watt, cores, threads

```sql
SELECT m.*, c.tdp_watt, c.cores, c.threads FROM modules m JOIN cpus c ON c.module_id = m.module_id WHERE c.tdp_watt > 120 ORDER BY m.price ASC
```

```json
[
 {
  "module_id": 1214,
  "category_id": 1,
  "name": "인텔 코어 i5-12600KF (멀티팩)",
  "brand": "인텔",
  "price": 228000,
  "performance_score": 27600,
  "image_url": null,
  "tdp_watt": 125,
  "cores": 10,
  "threads": 16
 },
 {
  "module_id": 10,
  "category_id": 1,
  "name": "인텔 코어 i5-12600KF",
  "brand": "인텔",
  "price": 239000,
  "performance_score": 27600,
  "image_url": null,
  "tdp_watt": 125,
  "cores": 10,
  "threads": 16
 },
 {
  "module_id": 1213,
  "category_id": 1,
  "name": "인텔 코어 i5-12600K (병행수입)",
  "brand": "인텔",
  "price": 245000,
  "performance_score": 27600,
  "image_url": null,
  "tdp_watt": 125,
  "cores": 10,
  "threads": 16
 },
 {
  "module_id": 1212,
  "category_id": 1,
  "name": "인텔 코어 i5-12600K (멀티팩)",
  "brand": "인텔",
  "price": 256000,
  "performance_score": 27600,
  "image_url": null,
  "tdp_watt": 125,
  "cores": 10,
  "threads": 16
 },
 {
  "module_id": 9,
  "category_id": 1,
  "name": "인텔 코어 i5-12600K",
  "brand": "인텔",
  "price": 269000,
  "performance_score": 27600,
  "image_url": null,
  "tdp_watt": 125,
  "cores": 10,
  "threads": 16
 }
]
```

</details>

<details><summary><b>N32</b> 스레드 32개 이상 CPU — pass · 결과 표 51개</summary>

- 의도: 처음 보는 조회 질문 (일반화 확인)
- 요청: `{"question": "스레드 32개 이상 CPU", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.94, "model": "jev-1.14.0", "latency_ms": 181, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1391 ms = 판정 181 + 생성 1177 + 실행 - ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "888", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.940", "retry_count": "1", "latency_ms": "1364"}
- 결과: 51행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url

```sql
SELECT m.* FROM modules m JOIN cpus c ON c.module_id = m.module_id WHERE c.threads >= 32
```

```json
[
 {
  "module_id": 39,
  "category_id": 1,
  "name": "인텔 코어 i9-13900",
  "brand": "인텔",
  "price": 639000,
  "performance_score": 49000,
  "image_url": null
 },
 {
  "module_id": 40,
  "category_id": 1,
  "name": "인텔 코어 i9-13900F",
  "brand": "인텔",
  "price": 609000,
  "performance_score": 49000,
  "image_url": null
 },
 {
  "module_id": 41,
  "category_id": 1,
  "name": "인텔 코어 i9-13900K",
  "brand": "인텔",
  "price": 689000,
  "performance_score": 59500,
  "image_url": null
 },
 {
  "module_id": 42,
  "category_id": 1,
  "name": "인텔 코어 i9-13900KF",
  "brand": "인텔",
  "price": 659000,
  "performance_score": 59500,
  "image_url": null
 },
 {
  "module_id": 43,
  "category_id": 1,
  "name": "인텔 코어 i9-13900KS",
  "brand": "인텔",
  "price": 799000,
  "performance_score": 62000,
  "image_url": null
 }
]
```

</details>

<details><summary><b>N33</b> 5400RPM HDD 중 4TB 이상 — pass · 결과 표 50개</summary>

- 의도: 처음 보는 조회 질문 (일반화 확인)
- 요청: `{"question": "5400RPM HDD 중 4TB 이상", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.99, "model": "jev-1.14.0", "latency_ms": 184, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1611 ms = 판정 184 + 생성 1398 + 실행 - ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "889", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.990", "retry_count": "1", "latency_ms": "1587"}
- 결과: 50행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, capacity, rpm, interface_type, buffer_memory

```sql
SELECT m.*, h.capacity, h.rpm, h.interface_type, h.buffer_memory FROM modules m JOIN hdds h ON h.module_id = m.module_id WHERE h.rpm = 5400 AND h.capacity >= 4
```

```json
[
 {
  "module_id": 904,
  "category_id": 7,
  "name": "Seagate BarraCuda 5400/256M 4TB",
  "brand": "Seagate",
  "price": 119000,
  "performance_score": 3014,
  "image_url": null,
  "capacity": 4,
  "rpm": 5400,
  "interface_type": "SATA3",
  "buffer_memory": 256
 },
 {
  "module_id": 908,
  "category_id": 7,
  "name": "WD Blue 5400/256M 4TB",
  "brand": "Western Digital",
  "price": 160000,
  "performance_score": 1249,
  "image_url": null,
  "capacity": 4,
  "rpm": 5400,
  "interface_type": "SATA3",
  "buffer_memory": 256
 },
 {
  "module_id": 909,
  "category_id": 7,
  "name": "WD Blue 5400/256M 6TB",
  "brand": "Western Digital",
  "price": 220000,
  "performance_score": 1358,
  "image_url": null,
  "capacity": 6,
  "rpm": 5400,
  "interface_type": "SATA3",
  "buffer_memory": 256
 },
 {
  "module_id": 913,
  "category_id": 7,
  "name": "Seagate BarraCuda 5400/256M 6TB",
  "brand": "Seagate",
  "price": 208000,
  "performance_score": 1483,
  "image_url": null,
  "capacity": 6,
  "rpm": 5400,
  "interface_type": "SATA3",
  "buffer_memory": 256
 },
 {
  "module_id": 914,
  "category_id": 7,
  "name": "Seagate BarraCuda 5400/256M 8TB",
  "brand": "Seagate",
  "price": 264000,
  "performance_score": 1436,
  "image_url": null,
  "capacity": 8,
  "rpm": 5400,
  "interface_type": "SATA3",
  "buffer_memory": 256
 }
]
```

</details>

<details><summary><b>N34</b> Western Digital HDD — pass · 결과 표 100개 · 잘림</summary>

- 의도: 처음 보는 조회 질문 (일반화 확인)
- 요청: `{"question": "Western Digital HDD", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.82, "model": "jev-1.14.0", "latency_ms": 188, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1494 ms = 판정 188 + 생성 1242 + 실행 - ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "890", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.820", "retry_count": "1", "latency_ms": "1435"}
- 결과: 100행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, module_id, interface_type, capacity, rpm, buffer_memory

```sql
SELECT m.*, h.*
FROM modules m
JOIN hdds h ON h.module_id = m.module_id
JOIN categories c ON c.category_id = m.category_id
WHERE m.brand = 'Western Digital' AND c.category_name = 'HDD'
```

```json
[
 {
  "module_id": 901,
  "category_id": 7,
  "name": "WD Blue 7200/64M 1TB",
  "brand": "Western Digital",
  "price": 69000,
  "performance_score": 1223,
  "image_url": null,
  "interface_type": "SATA3",
  "capacity": 1,
  "rpm": 7200,
  "buffer_memory": 64
 },
 {
  "module_id": 905,
  "category_id": 7,
  "name": "WD Red Plus 5640/256M 8TB",
  "brand": "Western Digital",
  "price": 279000,
  "performance_score": 1389,
  "image_url": null,
  "interface_type": "SATA3",
  "capacity": 8,
  "rpm": 5640,
  "buffer_memory": 256
 },
 {
  "module_id": 907,
  "category_id": 7,
  "name": "WD Blue 7200/256M 2TB",
  "brand": "Western Digital",
  "price": 136000,
  "performance_score": 1128,
  "image_url": null,
  "interface_type": "SATA3",
  "capacity": 2,
  "rpm": 7200,
  "buffer_memory": 256
 },
 {
  "module_id": 908,
  "category_id": 7,
  "name": "WD Blue 5400/256M 4TB",
  "brand": "Western Digital",
  "price": 160000,
  "performance_score": 1249,
  "image_url": null,
  "interface_type": "SATA3",
  "capacity": 4,
  "rpm": 5400,
  "buffer_memory": 256
 },
 {
  "module_id": 909,
  "category_id": 7,
  "name": "WD Blue 5400/256M 6TB",
  "brand": "Western Digital",
  "price": 220000,
  "performance_score": 1358,
  "image_url": null,
  "interface_type": "SATA3",
  "capacity": 6,
  "rpm": 5400,
  "buffer_memory": 256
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

<details><summary><b>N36</b> RTX 5090에 쓸 수 있는 파워 — pass · 결과 표 100개 · 잘림</summary>

- 의도: 처음 보는 조회 질문 (일반화 확인)
- 요청: `{"question": "RTX 5090에 쓸 수 있는 파워", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.91, "model": "jev-1.14.0", "latency_ms": 198, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1544 ms = 판정 198 + 생성 1323 + 실행 - ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "891", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.910", "retry_count": "1", "latency_ms": "1528"}
- 결과: 100행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, rated_power, certification, has_16pin, pcie_8pin_count

```sql
SELECT m.*, p.rated_power, p.certification, p.has_16pin, p.pcie_8pin_count
FROM v_gpu_power_compat v
JOIN graphic_cards g ON g.module_id = v.gpu_id
JOIN modules m ON m.module_id = v.power_id
JOIN power p ON p.module_id = v.power_id
WHERE g.chipset = 'GeForce RTX 5090'
ORDER BY m.price ASC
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
  "has_16pin": true,
  "pcie_8pin_count": 6
 },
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
  "has_16pin": true,
  "pcie_8pin_count": 6
 },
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
  "has_16pin": true,
  "pcie_8pin_count": 6
 },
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
  "has_16pin": true,
  "pcie_8pin_count": 6
 },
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
  "has_16pin": true,
  "pcie_8pin_count": 6
 }
]
```

</details>

<details><summary><b>N37</b> 모니터 브랜드별 평균 가격 — pass · 결과 표 13개</summary>

- 의도: 처음 보는 조회 질문 (일반화 확인)
- 요청: `{"question": "모니터 브랜드별 평균 가격", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 1.0, "model": "jev-1.14.0", "latency_ms": 180, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1617 ms = 판정 180 + 생성 1403 + 실행 - ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "892", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "1.000", "retry_count": "1", "latency_ms": "1588"}
- 결과: 13행, 컬럼 monitor_brand, average_price

```sql
SELECT m.brand AS monitor_brand, AVG(m.price) AS average_price
FROM modules m
JOIN monitors mon ON mon.module_id = m.module_id
WHERE m.category_id = (SELECT category_id FROM categories WHERE category_name = 'MONITOR')
GROUP BY m.brand
ORDER BY average_price ASC
```

```json
[
 {
  "monitor_brand": "비트엠",
  "average_price": 297000.0
 },
 {
  "monitor_brand": "주연테크",
  "average_price": 302266.6667
 },
 {
  "monitor_brand": "알파스캔",
  "average_price": 313235.2941
 },
 {
  "monitor_brand": "한성컴퓨터",
  "average_price": 328733.3333
 },
 {
  "monitor_brand": "크로스오버",
  "average_price": 356142.8571
 }
]
```

</details>

<details><summary><b>N38</b> 소켓별 CPU 개수 — pass · 결과 표 3개</summary>

- 의도: 처음 보는 조회 질문 (일반화 확인)
- 요청: `{"question": "소켓별 CPU 개수", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.84, "model": "jev-1.14.0", "latency_ms": 192, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1403 ms = 판정 192 + 생성 1196 + 실행 - ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "893", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.840", "retry_count": "1", "latency_ms": "1393"}
- 결과: 3행, 컬럼 socket, cpu_count

```sql
SELECT c.socket, COUNT(*) AS cpu_count FROM modules m JOIN cpus c ON c.module_id = m.module_id GROUP BY c.socket
```

```json
[
 {
  "socket": "AM4",
  "cpu_count": 94
 },
 {
  "socket": "AM5",
  "cpu_count": 69
 },
 {
  "socket": "LGA1700",
  "cpu_count": 212
 }
]
```

</details>

<details><summary><b>N39</b> 가장 비싼 파워 — pass · 결과 표 1개</summary>

- 의도: 처음 보는 조회 질문 (일반화 확인)
- 요청: `{"question": "가장 비싼 파워", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.86, "model": "jev-1.14.0", "latency_ms": 183, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1488 ms = 판정 183 + 생성 1287 + 실행 - ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "894", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.860", "retry_count": "1", "latency_ms": "1475"}
- 결과: 1행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, rated_power, has_16pin, pcie_8pin_count, certification, form_factor

```sql
SELECT m.*, p.rated_power, p.has_16pin, p.pcie_8pin_count, p.certification, p.form_factor FROM power p JOIN modules m ON m.module_id = p.module_id ORDER BY m.price DESC LIMIT 1
```

```json
[
 {
  "module_id": 2186,
  "category_id": 5,
  "name": "Corsair AX1600i 화이트",
  "brand": "Corsair",
  "price": 548000,
  "performance_score": 94,
  "image_url": null,
  "rated_power": 1600,
  "has_16pin": true,
  "pcie_8pin_count": 8,
  "certification": "80PLUS TITANIUM",
  "form_factor": "ATX"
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

<details><summary><b>B01</b> 120만원으로 배그 돌릴 컴퓨터 맞춰줘 — pass · 결과 표 6개</summary>

- 의도: 처음 보는 견적 질문 (일반화 확인)
- 요청: `{"question": "120만원으로 배그 돌릴 컴퓨터 맞춰줘", "userId": 2}`
- 판정: {"status": "judged", "verdict": "recommendation", "confidence": 1.0, "model": "jev-1.14.0", "latency_ms": 194, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 2477 ms = 판정 194 + 생성 2259 + 실행 - ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "895", "user_id": "2", "status": "SUCCESS", "verdict": "recommendation", "verdict_confidence": "1.000", "retry_count": "1", "latency_ms": "2463"}
- 결과: 6행, 컬럼 category_name, module_id, category_id, name, brand, price, performance_score, image_url, total_price

```sql
WITH cpu AS (
  SELECT c.module_id
  FROM cpus c
  JOIN modules m ON m.module_id = c.module_id
  WHERE m.price <= 200000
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
  JOIN rams r ON r.module_id = v.ram_id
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
  WHERE g.memory_capacity >= 3
    AND m.price <= 500000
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
  "module_id": 1366,
  "category_id": 1,
  "name": "AMD 라이젠7 5700X (벌크)",
  "brand": "AMD",
  "price": 185000,
  "performance_score": 26700,
  "image_url": null,
  "total_price": 956000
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
  "total_price": 956000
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
  "total_price": 956000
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
  "total_price": 956000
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
  "total_price": 956000
 }
]
```

</details>

<details><summary><b>B02</b> 70만원 이하 사무용 PC 견적, 그래픽카드 없이 — server_error · 빨강·서버 연결 실패</summary>

- 의도: 처음 보는 견적 질문 (일반화 확인)
- 요청: `{"question": "70만원 이하 사무용 PC 견적, 그래픽카드 없이", "userId": 2}`
- 판정: {"status": "judged", "verdict": "recommendation", "confidence": 0.95, "model": "jev-1.14.0", "latency_ms": 181, "rejected": false}
- 응답: HTTP 503, code NL2SQL_UNAVAILABLE, message 자연어 처리 서버에 연결할 수 없습니다.
- 시간: 총 60247 ms = 판정 181 + 생성 - + 실행 - ms (+ 그 밖의 오버헤드)
- nl2sql 오류: nl2sql 호출 실패 (연결·타임아웃)
- 내역 기록: 정상 · 0행

</details>

<details><summary><b>B03</b> 250만원 정도로 영상편집용 컴퓨터 맞춰줘 — server_error · 빨강·서버 연결 실패</summary>

- 의도: 처음 보는 견적 질문 (일반화 확인)
- 요청: `{"question": "250만원 정도로 영상편집용 컴퓨터 맞춰줘", "userId": 2}`
- 판정: {"status": "judged", "verdict": "recommendation", "confidence": 0.99, "model": "jev-1.14.0", "latency_ms": 209, "rejected": false}
- 응답: HTTP 503, code NL2SQL_UNAVAILABLE, message 자연어 처리 서버에 연결할 수 없습니다.
- 시간: 총 60294 ms = 판정 209 + 생성 - + 실행 - ms (+ 그 밖의 오버헤드)
- nl2sql 오류: nl2sql 호출 실패 (연결·타임아웃)
- 내역 기록: 정상 · 0행

</details>

<details><summary><b>B04</b> 발로란트 용도로 컴퓨터 견적 맞춰줘. — server_error · 빨강·서버 연결 실패</summary>

- 의도: 처음 보는 견적 질문 (일반화 확인)
- 요청: `{"question": "발로란트 용도로 컴퓨터 견적 맞춰줘.", "programs": ["발로란트"], "userId": 2}`
- 판정: {"status": "judged", "verdict": "recommendation", "confidence": 0.98, "model": "jev-1.14.0", "latency_ms": 190, "rejected": false}
- 응답: HTTP 503, code NL2SQL_UNAVAILABLE, message 자연어 처리 서버에 연결할 수 없습니다.
- 시간: 총 60287 ms = 판정 190 + 생성 - + 실행 - ms (+ 그 밖의 오버헤드)
- nl2sql 오류: nl2sql 호출 실패 (연결·타임아웃)
- 내역 기록: 정상 · 0행

</details>

<details><summary><b>B05</b> 200만원~300만원 예산으로 컴퓨터 견적 맞춰줘. — server_error · 빨강·서버 연결 실패</summary>

- 의도: 처음 보는 견적 질문 (일반화 확인)
- 요청: `{"question": "200만원~300만원 예산으로 컴퓨터 견적 맞춰줘.", "budgetMin": 2000000, "budgetMax": 3000000, "userId": 2}`
- 판정: {"status": "judged", "verdict": "recommendation", "confidence": 0.99, "model": "jev-1.14.0", "latency_ms": 194, "rejected": false}
- 응답: HTTP 503, code NL2SQL_UNAVAILABLE, message 자연어 처리 서버에 연결할 수 없습니다.
- 시간: 총 60290 ms = 판정 194 + 생성 - + 실행 - ms (+ 그 밖의 오버헤드)
- nl2sql 오류: nl2sql 호출 실패 (연결·타임아웃)
- 내역 기록: 정상 · 0행

</details>

<details><summary><b>B06</b> 60만원으로 최대한 좋은 게임용 컴퓨터 — gen_fail · 주황·다시 표현</summary>

- 의도: 처음 보는 견적 질문 (일반화 확인)
- 요청: `{"question": "60만원으로 최대한 좋은 게임용 컴퓨터", "userId": 2}`
- 판정: {"status": "judged", "verdict": "recommendation", "confidence": 0.98, "model": "jev-1.14.0", "latency_ms": 332, "rejected": false}
- 응답: HTTP 422, code NL2SQL_GENERATION_FAILED, message 질문을 이해하지 못했습니다. 다르게 표현해 주세요.
- 시간: 총 5791 ms = 판정 332 + 생성 5384 + 실행 - ms (+ 그 밖의 오버헤드)
- 생성: failed, 시도 3회 (retry_count), 사유 SQL문 실행오류: ProgrammingError: (1146, "Table 'data_base_design.powers' doesn't exist")
- 내역 기록: 정상 · {"query_id": "896", "user_id": "2", "status": "GENERATION_FAILED", "verdict": "recommendation", "verdict_confidence": "0.980", "retry_count": "3", "latency_ms": "5746"}

```sql
WITH
cpu_sel AS (
  SELECT m.*
  FROM modules m
  JOIN cpus c ON c.module_id = m.module_id
  ORDER BY (m.price <= 150000) DESC,
           CASE WHEN m.price <= 150000 THEN m.performance_score END DESC,
           m.price ASC
  LIMIT 1
),
board_sel AS (
  SELECT m.*
  FROM modules m
  JOIN main_boards b ON b.module_id = m.module_id
  ORDER BY (m.price <= 80000) DESC,
           CASE WHEN m.price <= 80000 THEN m.performance_score END DESC,
           m.price ASC
  LIMIT 1
),
ram_sel AS (
  SELECT m.*
  FROM modules m
  JOIN rams r ON r.module_id = m.module_id
  JOIN v_ram_board_compat v ON v.ram_id = m.module_id
  WHERE v.board_id = (SELECT module_id FROM board_sel)
  ORDER BY (m.price <= 70000) DESC,
           CASE WHEN m.price <= 70000 THEN m.performance_score END DESC,
           m.price ASC
  LIMIT 1
),
ssd_sel AS (
  SELECT m.*
  FROM modules m
  JOIN ssds s ON s.module_id = m.module_id
  ORDER BY (m.price <= 50000) DESC,
           CASE WHEN m.price <= 50000 THEN m.performance_score END DESC,
           m.price ASC
  LIMIT 1
),
gpu_sel AS (
  SELECT m.*, g.chipset, g.memory_capacity, g.memory_type, g.length_mm, g.recommended_power
  FROM modules m
  JOIN graphic_cards g ON g.module_id = m.module_id
  ORDER BY (m.price <= 200000) DESC,
           CASE WHEN m.price <= 200000 THEN m.performance_score END DESC,
           m.price ASC
  LIMIT 1
),
power_sel AS (
  SELECT m.*
  FROM modules m
  JOIN powers p ON p.module_id = m.module_id
  ORDER BY (m.price <= 50000) DESC,
           CASE WHEN m.price <= 50000 THEN m.performance_score END DESC,
           m.price ASC
  LIMIT 1
)
SELECT
  cpu.module_id   AS cpu_id,
  cpu.name        AS cpu_name,
  cpu.price       AS cpu_price,
  board.module_id AS board_id,
  board.name      AS board_name,
  board.price     AS board_price,
  ram.module_id   AS ram_id,
  ram.name        AS ram_name,
  ram.price       AS ram_price,
  ssd.module_id   AS ssd_id,
  ssd.name        AS ssd_name,
  ssd.price       AS ssd_price,
  power.module_id AS power_id,
  power.name      AS power_name,
  power.price     AS power_price,
  gpu.module_id   AS gpu_id,
  gpu.name        AS gpu_name,
  gpu.price       AS gpu_price,
  (cpu.price + board.price + ram.price + ssd.price + power.price + gpu.price) AS total_price,
  SUM(cpu.price + board.price + ram.price + ssd.price + power.price + gpu.price) OVER () AS total_price_overall
FROM cpu_sel   cpu
CROSS JOIN board_sel board
CROSS JOIN ram_sel   ram
CROSS JOIN ssd_sel   ssd
CROSS JOIN power_sel power
CROSS JOIN gpu_sel   gpu;
```

</details>

<details><summary><b>B07</b> AM5 기반으로 150만원 견적 짜줘 — server_error · 빨강·서버 연결 실패</summary>

- 의도: 처음 보는 견적 질문 (일반화 확인)
- 요청: `{"question": "AM5 기반으로 150만원 견적 짜줘", "userId": 2}`
- 판정: {"status": "judged", "verdict": "recommendation", "confidence": 0.98, "model": "jev-1.14.0", "latency_ms": 194, "rejected": false}
- 응답: HTTP 503, code NL2SQL_UNAVAILABLE, message 자연어 처리 서버에 연결할 수 없습니다.
- 시간: 총 60279 ms = 판정 194 + 생성 - + 실행 - ms (+ 그 밖의 오버헤드)
- nl2sql 오류: nl2sql 호출 실패 (연결·타임아웃)
- 내역 기록: 정상 · 0행

</details>

<details><summary><b>B08</b> 인텔 CPU로 100만원 컴퓨터 맞춰줘 — server_error · 빨강·서버 연결 실패</summary>

- 의도: 처음 보는 견적 질문 (일반화 확인)
- 요청: `{"question": "인텔 CPU로 100만원 컴퓨터 맞춰줘", "userId": 2}`
- 판정: {"status": "judged", "verdict": "recommendation", "confidence": 0.99, "model": "jev-1.14.0", "latency_ms": 209, "rejected": false}
- 응답: HTTP 503, code NL2SQL_UNAVAILABLE, message 자연어 처리 서버에 연결할 수 없습니다.
- 시간: 총 60234 ms = 판정 209 + 생성 - + 실행 - ms (+ 그 밖의 오버헤드)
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

<details><summary><b>L02</b> 메모리 슬롯이 2개인 메인보드 — pass · 결과 표 79개</summary>

- 의도: Level 1 보충 (7차 요구사항 반영, 실행 전 추가)
- 요청: `{"question": "메모리 슬롯이 2개인 메인보드", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.94, "model": "jev-1.14.0", "latency_ms": 203, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1487 ms = 판정 203 + 생성 1225 + 실행 - ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "897", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.940", "retry_count": "1", "latency_ms": "1435"}
- 결과: 79행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset

```sql
SELECT m.*, mb.* FROM modules m JOIN main_boards mb ON mb.module_id = m.module_id WHERE mb.memory_slots = 2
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
  "socket": "AM5",
  "form_factor": "Mini-ITX",
  "memory_spec": "DDR5",
  "memory_slots": 2,
  "max_memory_gb": 96,
  "has_video_output": true,
  "chipset": "A620"
 },
 {
  "module_id": 161,
  "category_id": 2,
  "name": "ASUS ROG STRIX Z790-I GAMING WIFI",
  "brand": "ASUS",
  "price": 589000,
  "performance_score": null,
  "image_url": null,
  "socket": "LGA1700",
  "form_factor": "Mini-ITX",
  "memory_spec": "DDR5",
  "memory_slots": 2,
  "max_memory_gb": 96,
  "has_video_output": true,
  "chipset": "Z790"
 },
 {
  "module_id": 190,
  "category_id": 2,
  "name": "ASUS PRIME B760M-K D4",
  "brand": "ASUS",
  "price": 129000,
  "performance_score": null,
  "image_url": null,
  "socket": "LGA1700",
  "form_factor": "M-ATX",
  "memory_spec": "DDR4",
  "memory_slots": 2,
  "max_memory_gb": 64,
  "has_video_output": true,
  "chipset": "B760"
 },
 {
  "module_id": 196,
  "category_id": 2,
  "name": "ASUS ROG STRIX B760-I GAMING WIFI",
  "brand": "ASUS",
  "price": 309000,
  "performance_score": null,
  "image_url": null,
  "socket": "LGA1700",
  "form_factor": "Mini-ITX",
  "memory_spec": "DDR5",
  "memory_slots": 2,
  "max_memory_gb": 96,
  "has_video_output": true,
  "chipset": "B760"
 },
 {
  "module_id": 201,
  "category_id": 2,
  "name": "MSI PRO B760M-E DDR4",
  "brand": "MSI",
  "price": 119000,
  "performance_score": null,
  "image_url": null,
  "socket": "LGA1700",
  "form_factor": "M-ATX",
  "memory_spec": "DDR4",
  "memory_slots": 2,
  "max_memory_gb": 64,
  "has_video_output": true,
  "chipset": "B760"
 }
]
```

</details>

<details><summary><b>L03</b> 8코어 16스레드 CPU — pass · 결과 표 42개</summary>

- 의도: Level 1 보충 (7차 요구사항 반영, 실행 전 추가)
- 요청: `{"question": "8코어 16스레드 CPU", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.86, "model": "jev-1.14.0", "latency_ms": 189, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1454 ms = 판정 189 + 생성 1213 + 실행 - ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "898", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.860", "retry_count": "1", "latency_ms": "1409"}
- 결과: 42행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url

```sql
SELECT m.* FROM modules m JOIN cpus c ON c.module_id = m.module_id WHERE c.cores = 8 AND c.threads = 16
```

```json
[
 {
  "module_id": 96,
  "category_id": 1,
  "name": "AMD 라이젠7 3700X",
  "brand": "AMD",
  "price": 189000,
  "performance_score": 22700,
  "image_url": null
 },
 {
  "module_id": 97,
  "category_id": 1,
  "name": "AMD 라이젠7 3800X",
  "brand": "AMD",
  "price": 219000,
  "performance_score": 23500,
  "image_url": null
 },
 {
  "module_id": 98,
  "category_id": 1,
  "name": "AMD 라이젠7 3800XT",
  "brand": "AMD",
  "price": 229000,
  "performance_score": 24000,
  "image_url": null
 },
 {
  "module_id": 99,
  "category_id": 1,
  "name": "AMD 라이젠7 5700",
  "brand": "AMD",
  "price": 179000,
  "performance_score": 24000,
  "image_url": null
 },
 {
  "module_id": 100,
  "category_id": 1,
  "name": "AMD 라이젠7 5700X",
  "brand": "AMD",
  "price": 199000,
  "performance_score": 26700,
  "image_url": null
 }
]
```

</details>

<details><summary><b>M01</b> 제조사별 SSD 개수 — pass · 결과 표 9개</summary>

- 의도: Level 2 보충 (7차 요구사항 반영, 실행 전 추가)
- 요청: `{"question": "제조사별 SSD 개수", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.98, "model": "jev-1.14.0", "latency_ms": 192, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1426 ms = 판정 192 + 생성 1204 + 실행 - ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "899", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.980", "retry_count": "1", "latency_ms": "1403"}
- 결과: 9행, 컬럼 brand, ssd_count

```sql
SELECT m.brand, COUNT(*) AS ssd_count FROM modules m JOIN ssds s ON s.module_id = m.module_id GROUP BY m.brand
```

```json
[
 {
  "brand": "삼성전자",
  "ssd_count": 72
 },
 {
  "brand": "마이크론",
  "ssd_count": 69
 },
 {
  "brand": "SK하이닉스",
  "ssd_count": 22
 },
 {
  "brand": "Western Digital",
  "ssd_count": 55
 },
 {
  "brand": "Kingston",
  "ssd_count": 50
 }
]
```

</details>

<details><summary><b>M02</b> 칩셋별 메인보드 평균 가격 — pass · 결과 표 20개</summary>

- 의도: Level 2 보충 (7차 요구사항 반영, 실행 전 추가)
- 요청: `{"question": "칩셋별 메인보드 평균 가격", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.99, "model": "jev-1.14.0", "latency_ms": 188, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1383 ms = 판정 188 + 생성 1166 + 실행 - ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "900", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.990", "retry_count": "1", "latency_ms": "1361"}
- 결과: 20행, 컬럼 chipset, avg_price

```sql
SELECT mb.chipset, AVG(m.price) AS avg_price FROM modules m JOIN main_boards mb ON mb.module_id = m.module_id GROUP BY mb.chipset ORDER BY avg_price ASC
```

```json
[
 {
  "chipset": "A520",
  "avg_price": 90333.3333
 },
 {
  "chipset": "H610",
  "avg_price": 105440.0
 },
 {
  "chipset": "B450",
  "avg_price": 109000.0
 },
 {
  "chipset": "A620",
  "avg_price": 140761.9048
 },
 {
  "chipset": "B840",
  "avg_price": 149000.0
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

<details><summary><b>M04</b> 가장 싼 램 — pass · 결과 표 1개</summary>

- 의도: Level 2 보충 (7차 요구사항 반영, 실행 전 추가)
- 요청: `{"question": "가장 싼 램", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.91, "model": "jev-1.14.0", "latency_ms": 188, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1666 ms = 판정 188 + 생성 1457 + 실행 - ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "901", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.910", "retry_count": "1", "latency_ms": "1651"}
- 결과: 1행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url

```sql
SELECT m.* FROM modules m JOIN rams r ON r.module_id = m.module_id ORDER BY m.price ASC LIMIT 1
```

```json
[
 {
  "module_id": 1702,
  "category_id": 3,
  "name": "삼성전자 DDR4-2666 8GB (벌크)",
  "brand": "삼성전자",
  "price": 25000,
  "performance_score": 21328,
  "image_url": null
 }
]
```

</details>

<details><summary><b>M05</b> 30만원 이하 CPU 중 코어가 가장 많은 것 — pass · 결과 표 1개</summary>

- 의도: Level 2 보충 (7차 요구사항 반영, 실행 전 추가)
- 요청: `{"question": "30만원 이하 CPU 중 코어가 가장 많은 것", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 1.0, "model": "jev-1.14.0", "latency_ms": 187, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1595 ms = 판정 187 + 생성 1377 + 실행 - ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "902", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "1.000", "retry_count": "1", "latency_ms": "1571"}
- 결과: 1행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, cores, threads, has_graphics, socket, tdp_watt, overclockable

```sql
SELECT m.*, c.cores, c.threads, c.has_graphics, c.socket, c.tdp_watt, c.overclockable FROM modules m JOIN cpus c ON c.module_id = m.module_id WHERE m.price <= 300000 ORDER BY c.cores DESC, m.performance_score DESC, m.price ASC LIMIT 1
```

```json
[
 {
  "module_id": 1295,
  "category_id": 1,
  "name": "인텔 코어 i5-14600KF (멀티팩)",
  "brand": "인텔",
  "price": 289000,
  "performance_score": 38300,
  "image_url": null,
  "cores": 14,
  "threads": 20,
  "has_graphics": false,
  "socket": "LGA1700",
  "tdp_watt": 125,
  "overclockable": true
 }
]
```

</details>

<details><summary><b>M06</b> MSI 그래픽카드 중 VRAM 16GB 이상 — pass · 결과 표 29개</summary>

- 의도: Level 2 보충 (7차 요구사항 반영, 실행 전 추가)
- 요청: `{"question": "MSI 그래픽카드 중 VRAM 16GB 이상", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.99, "model": "jev-1.14.0", "latency_ms": 183, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1780 ms = 판정 183 + 생성 1571 + 실행 - ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "903", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.990", "retry_count": "1", "latency_ms": "1760"}
- 결과: 29행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, chipset, memory_type, memory_capacity

```sql
SELECT m.*, g.chipset, g.memory_type, g.memory_capacity FROM modules m JOIN graphic_cards g ON g.module_id = m.module_id WHERE m.brand = 'MSI' AND g.memory_capacity >= 16 ORDER BY m.price ASC
```

```json
[
 {
  "module_id": 1904,
  "category_id": 4,
  "name": "MSI 지포스 RTX 5060 Ti 벤투스 2X OC 16GB (병행수입)",
  "brand": "MSI",
  "price": 619000,
  "performance_score": 24473,
  "image_url": null,
  "chipset": "GeForce RTX 5060 Ti",
  "memory_type": "GDDR7",
  "memory_capacity": 16
 },
 {
  "module_id": 469,
  "category_id": 4,
  "name": "MSI 지포스 RTX 5060 Ti 벤투스 2X OC 16GB",
  "brand": "MSI",
  "price": 650000,
  "performance_score": 24473,
  "image_url": null,
  "chipset": "GeForce RTX 5060 Ti",
  "memory_type": "GDDR7",
  "memory_capacity": 16
 },
 {
  "module_id": 2073,
  "category_id": 4,
  "name": "MSI 지포스 RTX 4060 Ti 벤투스 2X OC 16GB (병행수입)",
  "brand": "MSI",
  "price": 657000,
  "performance_score": 22822,
  "image_url": null,
  "chipset": "GeForce RTX 4060 Ti",
  "memory_type": "GDDR6",
  "memory_capacity": 16
 },
 {
  "module_id": 1903,
  "category_id": 4,
  "name": "MSI 지포스 RTX 5060 Ti 벤투스 2X OC 화이트 16GB",
  "brand": "MSI",
  "price": 683000,
  "performance_score": 24473,
  "image_url": null,
  "chipset": "GeForce RTX 5060 Ti",
  "memory_type": "GDDR7",
  "memory_capacity": 16
 },
 {
  "module_id": 583,
  "category_id": 4,
  "name": "MSI 지포스 RTX 4060 Ti 벤투스 2X OC 16GB",
  "brand": "MSI",
  "price": 704000,
  "performance_score": 22822,
  "image_url": null,
  "chipset": "GeForce RTX 4060 Ti",
  "memory_type": "GDDR6",
  "memory_capacity": 16
 }
]
```

</details>

<details><summary><b>M07</b> 메모리 규격별 램 개수 — pass · 결과 표 2개</summary>

- 의도: Level 2 보충 (7차 요구사항 반영, 실행 전 추가)
- 요청: `{"question": "메모리 규격별 램 개수", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.74, "model": "jev-1.14.0", "latency_ms": 200, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1424 ms = 판정 200 + 생성 1207 + 실행 - ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "904", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.740", "retry_count": "1", "latency_ms": "1414"}
- 결과: 2행, 컬럼 memory_spec, ram_count

```sql
SELECT r.memory_spec, COUNT(*) AS ram_count FROM rams r GROUP BY r.memory_spec
```

```json
[
 {
  "memory_spec": "DDR4",
  "ram_count": 154
 },
 {
  "memory_spec": "DDR5",
  "ram_count": 221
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

<details><summary><b>M09</b> 제조사별로 가장 비싼 파워 — pass · 결과 표 16개</summary>

- 의도: Level 2 보충 (7차 요구사항 반영, 실행 전 추가)
- 요청: `{"question": "제조사별로 가장 비싼 파워", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.98, "model": "jev-1.14.0", "latency_ms": 206, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1710 ms = 판정 206 + 생성 1476 + 실행 - ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "905", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.980", "retry_count": "1", "latency_ms": "1689"}
- 결과: 16행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, rated_power, has_16pin, pcie_8pin_count, certification, form_factor, rn

```sql
WITH ranked AS (
  SELECT m.*, p.rated_power, p.has_16pin, p.pcie_8pin_count, p.certification, p.form_factor,
         ROW_NUMBER() OVER (PARTITION BY m.brand ORDER BY m.price DESC) AS rn
  FROM modules m
  JOIN power p ON m.module_id = p.module_id
)
SELECT *
FROM ranked
WHERE rn = 1
```

```json
[
 {
  "module_id": 2322,
  "category_id": 5,
  "name": "Antec NeoECO 850 GOLD 화이트",
  "brand": "Antec",
  "price": 166000,
  "performance_score": 90,
  "image_url": null,
  "rated_power": 850,
  "has_16pin": false,
  "pcie_8pin_count": 4,
  "certification": "80PLUS GOLD",
  "form_factor": "ATX",
  "rn": 1
 },
 {
  "module_id": 728,
  "category_id": 5,
  "name": "ASUS ROG THOR 1200P2 PLATINUM",
  "brand": "ASUS",
  "price": 370000,
  "performance_score": 92,
  "image_url": null,
  "rated_power": 1200,
  "has_16pin": true,
  "pcie_8pin_count": 8,
  "certification": "80PLUS PLATINUM",
  "form_factor": "ATX",
  "rn": 1
 },
 {
  "module_id": 2251,
  "category_id": 5,
  "name": "be quiet! DARK POWER 13 850W TITANIUM 화이트",
  "brand": "be quiet!",
  "price": 309000,
  "performance_score": 94,
  "image_url": null,
  "rated_power": 850,
  "has_16pin": true,
  "pcie_8pin_count": 4,
  "certification": "80PLUS TITANIUM",
  "form_factor": "ATX",
  "rn": 1
 },
 {
  "module_id": 2186,
  "category_id": 5,
  "name": "Corsair AX1600i 화이트",
  "brand": "Corsair",
  "price": 548000,
  "performance_score": 94,
  "image_url": null,
  "rated_power": 1600,
  "has_16pin": true,
  "pcie_8pin_count": 8,
  "certification": "80PLUS TITANIUM",
  "form_factor": "ATX",
  "rn": 1
 },
 {
  "module_id": 2209,
  "category_id": 5,
  "name": "FSP DAGGER PRO 850W SFX 80PLUS GOLD ATX3.0 화이트",
  "brand": "FSP",
  "price": 248000,
  "performance_score": 90,
  "image_url": null,
  "rated_power": 850,
  "has_16pin": true,
  "pcie_8pin_count": 3,
  "certification": "80PLUS GOLD",
  "form_factor": "SFX",
  "rn": 1
 }
]
```

</details>

<details><summary><b>M10</b> 카테고리별 부품 수 — pass · 결과 표 8개</summary>

- 의도: Level 2 보충 (7차 요구사항 반영, 실행 전 추가)
- 요청: `{"question": "카테고리별 부품 수", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.96, "model": "jev-1.14.0", "latency_ms": 187, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1494 ms = 판정 187 + 생성 1292 + 실행 - ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "906", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.960", "retry_count": "1", "latency_ms": "1485"}
- 결과: 8행, 컬럼 category_name, part_count

```sql
SELECT c.category_name, COUNT(*) AS part_count
FROM modules m
JOIN categories c ON m.category_id = c.category_id
GROUP BY c.category_name
ORDER BY part_count DESC
```

```json
[
 {
  "category_name": "CPU",
  "part_count": 375
 },
 {
  "category_name": "GPU",
  "part_count": 375
 },
 {
  "category_name": "HDD",
  "part_count": 375
 },
 {
  "category_name": "MAINBOARD",
  "part_count": 375
 },
 {
  "category_name": "MONITOR",
  "part_count": 375
 }
]
```

</details>

<details><summary><b>M11</b> 그래픽카드 평균 가격보다 싼 것 중 VRAM 12GB 이상 — pass · 결과 표 100개 · 잘림</summary>

- 의도: Level 2 보충 (7차 요구사항 반영, 실행 전 추가)
- 요청: `{"question": "그래픽카드 평균 가격보다 싼 것 중 VRAM 12GB 이상", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.96, "model": "jev-1.14.0", "latency_ms": 188, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1695 ms = 판정 188 + 생성 1459 + 실행 - ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "907", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.960", "retry_count": "1", "latency_ms": "1655"}
- 결과: 100행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, memory_capacity, memory_type, chipset

```sql
SELECT m.*, g.memory_capacity, g.memory_type, g.chipset
FROM modules m
JOIN graphic_cards g ON g.module_id = m.module_id
WHERE g.memory_capacity >= 12
  AND m.price < (SELECT AVG(m2.price) FROM modules m2 JOIN graphic_cards g2 ON g2.module_id = m2.module_id)
ORDER BY m.price ASC
```

```json
[
 {
  "module_id": 1979,
  "category_id": 4,
  "name": "ASRock 인텔 Arc B580 Challenger OC 12GB (병행수입)",
  "brand": "ASRock",
  "price": 354000,
  "performance_score": 15170,
  "image_url": null,
  "memory_capacity": 12,
  "memory_type": "GDDR6",
  "chipset": "Intel Arc B580"
 },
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
 },
 {
  "module_id": 2023,
  "category_id": 4,
  "name": "Sparkle 인텔 Arc B580 TITAN OC 12GB (병행수입)",
  "brand": "Sparkle",
  "price": 375000,
  "performance_score": 15301,
  "image_url": null,
  "memory_capacity": 12,
  "memory_type": "GDDR6",
  "chipset": "Intel Arc B580"
 },
 {
  "module_id": 520,
  "category_id": 4,
  "name": "ASRock 인텔 Arc B580 Challenger OC 12GB",
  "brand": "ASRock",
  "price": 380000,
  "performance_score": 15170,
  "image_url": null,
  "memory_capacity": 12,
  "memory_type": "GDDR6",
  "chipset": "Intel Arc B580"
 },
 {
  "module_id": 548,
  "category_id": 4,
  "name": "ASRock 인텔 Arc A770 Challenger OC 16GB",
  "brand": "ASRock",
  "price": 387000,
  "performance_score": 13687,
  "image_url": null,
  "memory_capacity": 16,
  "memory_type": "GDDR6",
  "chipset": "Intel Arc A770"
 }
]
```

</details>
