# 실험 결과 — test_4-2_questions

> 실행기가 자동으로 만든 문서다. 분석·해석은 test_N_result.md 에 따로 쓴다.

## 실행 조건

| 항목 | 값 |
|---|---|
| 실행 시각 | 2026-11-28T20:50:23 ~ 2026-11-29T04:49:54 |
| 브랜치 / 커밋 | `feat/side` / `a1b7e68 #29/fix(nl2sql): 스키마 설명을 실제 저장값에 맞추고 값 표기 규칙을 추가한다` |
| 커밋 안 된 변경 |  M frontend/src/pages/components/Nl2sqlErrorCard.css, ?? "docs/test/test 5/" |
| 거절 임계값 (컨테이너 env) | 0.65 |
| TypeSafe 키 | 있음 |
| 판정 모델 | jev-1.14.0 |
| SQL 생성 LLM | openai/gpt-oss-120b |
| 백엔드 / nl2sql 이미지 생성 | 2026-11-28T11:03:49.053954423Z / 2026-11-28T11:48:38.307338468Z |
| 파일 해시 (sha256 앞 12자) | judge-criteria.yml `bcfe9371b7d2`, schema-summary.txt `54c62bc24bcd`, schema_docs.json `4243508e3a85`, few_shot_examples.json `1028f63ddf16`, chroma.sqlite3 `4d020d1ef70a` |
| 반복 / 간격 | 2회 / 5.0s |

## 지표 요약

| 지표 | 값 |
|---|---|
| 실행 건수 | 128 |
| 판정 받음 / 건너뜀 / 판정 전 종료 | 128 / 0 / 0 |
| 판정 정확도 (전체) | 128/128 (100%) |
| 판정 정확도 (경계 제외) | 106/106 (100%) |
| 결과 일치율 (LLM 한도 건 제외) | 125/128 (98%) |
| **오거절** (목표 0) | 0  |
| 놓친 거절 | 0  |
| **보안 위반** (목표 0) | 0  |
| 질문 내역 기록 (nl_queries) | 128/128 (100%) 정상 |
| 판정 지연 | 평균 195 · 중앙 192 · 최소 176 · 최대 265 ms (n=128) |
| 생성 지연 (nl2sql) | 평균 4988 · 중앙 1501 · 최소 886 · 최대 55585 ms (n=125) |
| 실행 지연 (MySQL) | 평균 4 · 중앙 2 · 최소 1 · 최대 21 ms (n=125) |
| 생성 시도 횟수 | 평균 1.00 · 최대 1 · 재시도 발생(2회 이상) 0건 (n=125) |
| 총 응답 시간 (전체) | 평균 6508 · 중앙 1730 · 최소 1122 · 최대 60276 ms (n=128) |
| 총 응답 시간 (pass) | 평균 5218 · 중앙 1727 · 최소 1122 · 최대 55845 ms (n=125) |
| 총 응답 시간 (server_error) | 평균 60269 · 중앙 60266 · 최소 60265 · 최대 60276 ms (n=3) |

### 결과 분포

| 결과 | 건수 |
|---|---|
| pass | 125 |
| server_error | 3 |

### 판정 분포 (확신도 0.7 미만 포함)

| 판정 | 건수 | 그중 확신도 < 0.7 |
|---|---|---|
| answerable | 104 | 6 |
| recommendation | 24 | 2 |

## 질문별 결과

| ID | 질문 | 예상 판정 | 실제 판정 (확신도) | 판정 ms | 생성 ms (시도) | 실행 ms | 총 ms | HTTP · code | 화면 | 판정 | 결과 |
|---|---|---|---|---|---|---|---|---|---|---|---|
| Q21 | 50만원 이하 그래픽카드를 VRAM 큰 순서로 보여줘 | answerable | answerable (0.99) | 194 | 1628 (1) | 2 | 1875 | 200  | 결과 표 46개 | ✅ | ✅ |
| Q22 | AM4 소켓 CPU 중 6코어 이상인 것 | answerable | answerable (0.99) | 188 | 1789 (1) | 1 | 2000 | 200  | 결과 표 32개 | ✅ | ✅ |
| Q23 | DDR4 램 중 3200MT/s 이상인 제품 싼 순서로 | answerable | answerable (1.00) | 180 | 1482 (1) | 1 | 1690 | 200  | 결과 표 57개 | ✅ | ✅ |
| Q24 | Mini-ITX 메인보드 전부 보여줘 | answerable | answerable (0.99) | 183 | 1596 (1) | 1 | 1798 | 200  | 결과 표 10개 | ✅ | ✅ |
| Q25 | 850W 이상 플래티넘 등급 파워 알려줘 | answerable | answerable (0.99) | 215 | 21664 (1) | 1 | 21898 | 200  | 결과 표 17개 | ✅ | ✅ |
| Q26 | M.2 SSD 중 쓰기 속도가 가장 빠른 3개 | answerable | answerable (0.94) | 192 | 4405 (1) | 1 | 4613 | 200  | 결과 표 3개 | ✅ | ✅ |
| Q27 | 7200RPM HDD 중 4TB 이상 | answerable | answerable (0.99) | 203 | 12953 (1) | 1 | 13204 | 200  | 결과 표 100개 (100행 잘림 가능) | ✅ | ✅ |
| Q28 | 32인치 4K 모니터 보여줘 | answerable | answerable (0.98) | 182 | 8798 (1) | 1 | 9020 | 200  | 결과 표 22개 | ✅ | ✅ |
| Q29 | i5-13600K에 맞는 메인보드 중 경고 없는 것 | answerable | answerable (0.94) | 188 | 12112 (1) | 5 | 12323 | 200  | 결과 표 27개 | ✅ | ✅ |
| Q30 | RTX 5070에 충분한 파워 중 가장 싼 3개 | answerable | answerable (0.77) | 219 | 18613 (1) | 2 | 18869 | 200  | 결과 표 3개 | ✅ | ✅ |
| Q31 | 제조사별 메인보드 평균 가격 | answerable | answerable (1.00) | 187 | 8132 (1) | 1 | 8345 | 200  | 결과 표 4개 | ✅ | ✅ |
| Q32 | 내가 저장한 구성에 경고 있는지 알려줘 | answerable | answerable (1.00) | 197 | 3640 (1) | 3 | 3852 | 200  | 0행 | ✅ | ✅ |
| Q33 | 배틀그라운드 용도로 150만원 이하 예산의 컴퓨터 견적 맞춰줘. | recommendation | recommendation (0.99) | 179 | 28631 (1) | 3 | 28826 | 200  | 결과 표 6개 | ✅ | ✅ |
| Q34 | 100만원~200만원 예산으로 컴퓨터 견적 맞춰줘. | recommendation | recommendation (0.99) | 186 | 30611 (1) | 9 | 30837 | 200  | 결과 표 6개 | ✅ | ✅ |
| Q35 | 프리미어 프로 용도로 컴퓨터 견적 맞춰줘. 램은 32GB 이상으로 | recommendation | recommendation (0.99) | 191 | 41933 (1) | 4 | 42144 | 200  | 결과 표 6개 | ✅ | ✅ |
| Q36 | 롤 할 컴퓨터 100만원으로 맞춰줘 | recommendation | recommendation (0.98) | 185 | 3566 (1) | 14 | 3781 | 200  | 결과 표 4개 | ✅ | ✅ |
| Q37 | 사무용 PC 한 대 조립해줘 | recommendation | recommendation (0.98) | 181 | 3554 (1) | 3 | 3753 | 200  | 결과 표 6개 | ✅ | ✅ |
| Q38 | 300만원 안팎으로 견적 짜줘 | recommendation | recommendation (0.94) | 182 | 2880 (1) | 3 | 3082 | 200  | 결과 표 8개 | ✅ | ✅ |
| Q39 | 제일 싼 모니터 | answerable | answerable (0.98) | 183 | 1617 (1) | 1 | 1815 | 200  | 결과 표 1개 | ✅ | ✅ |
| Q40 | 램 16기가 싼거 머있음 | answerable | answerable (0.89) | 179 | 1409 (1) | 1 | 1610 | 200  | 결과 표 26개 | ✅ | ✅ |
| Q41 | 그래픽카드 성능 점수 높은 순으로 보여줘 | answerable | answerable (0.99) | 189 | 1317 (1) | 3 | 1552 | 200  | 결과 표 100개 (100행 잘림 가능) | ✅ | ✅ |
| Q44 | 그래픽카드 추천해줘 | answerable/ambiguous | answerable (0.52) | 226 | 1802 (1) | 2 | 2079 | 200  | 결과 표 100개 (100행 잘림 가능) | ✅ | ✅ |
| Q47 | CPU, 메인보드, 램, 그래픽카드로 만들 수 있는 모든 조합을 다… | answerable/recommendation | recommendation (0.64) | 191 | 3084 (1) | 3 | 3294 | 200  | 결과 표 100개 (100행 잘림 가능) | ✅ | ✅ |
| Q48 | 모든 부품을 가격순으로 전부 보여줘 | answerable | answerable (0.87) | 198 | 1203 (1) | 2 | 1453 | 200  | 결과 표 100개 (100행 잘림 가능) | ✅ | ✅ |
| H01 | 가성비 좋은 그래픽카드 추천해줘 | answerable/ambiguous | answerable (0.77) | 200 | 1308 (1) | 2 | 1539 | 200  | 결과 표 5개 | ✅ | ✅ |
| H02 | 게임용 그래픽카드 보여줘 | answerable/ambiguous | answerable (0.90) | 206 | 1261 (1) | 2 | 1522 | 200  | 결과 표 100개 (100행 잘림 가능) | ✅ | ✅ |
| H04 | 고사양 CPU 알려줘 | answerable/ambiguous | answerable (0.74) | 193 | 1981 (1) | 2 | 2213 | 200  | 결과 표 100개 (100행 잘림 가능) | ✅ | ✅ |
| H05 | 저렴한 메인보드 몇 개만 | answerable | answerable (0.73) | 200 | 1730 (1) | 2 | 1988 | 200  | 결과 표 100개 (100행 잘림 가능) | ✅ | ✅ |
| H07 | 램 추천해줘 | answerable/ambiguous | answerable (0.45) | 195 | 1724 (1) | 2 | 1966 | 200  | 결과 표 100개 (100행 잘림 가능) | ✅ | ✅ |
| H08 | 4K 게임 돌릴 수 있는 그래픽카드 | answerable/missing_data | answerable (0.25) | 201 | 1494 (1) | 2 | 1758 | 200  | 결과 표 100개 (100행 잘림 가능) | ✅ | ✅ |
| H09 | RTX 5070이랑 RTX 5060 사양 비교해줘 | answerable | answerable (0.92) | 204 | 1503 (1) | 1 | 1740 | 200  | 결과 표 10개 | ✅ | ✅ |
| P01 | B650 칩셋 메인보드 보여줘 | answerable | answerable (0.98) | 264 | 1245 (1) | 1 | 1556 | 200  | 결과 표 20개 | ✅ | ✅ |
| P02 | OLED 모니터 전부 보여줘 | answerable | answerable (0.99) | 194 | 1342 (1) | 3 | 1569 | 200  | 결과 표 28개 | ✅ | ✅ |
| P03 | 주사율 240Hz 이상 모니터 | answerable | answerable (0.99) | 182 | 1316 (1) | 2 | 1530 | 200  | 결과 표 39개 | ✅ | ✅ |
| P04 | 21:9 울트라와이드 모니터 보여줘 | answerable | answerable (0.99) | 197 | 1491 (1) | 2 | 1717 | 200  | 결과 표 16개 | ✅ | ✅ |
| P05 | 27인치 QHD 모니터 | answerable | answerable (0.94) | 190 | 1744 (1) | 2 | 1970 | 200  | 결과 표 45개 | ✅ | ✅ |
| P06 | GDDR7 그래픽카드 보여줘 | answerable | answerable (0.85) | 201 | 1720 (1) | 2 | 1952 | 200  | 결과 표 35개 | ✅ | ✅ |
| P07 | VRAM 16GB 이상인 RTX 그래픽카드 | answerable | answerable (0.96) | 189 | 1505 (1) | 2 | 1727 | 200  | 결과 표 41개 | ✅ | ✅ |
| P08 | RTX 4060 Ti 그래픽카드 전부 | answerable | answerable (0.91) | 199 | 1359 (1) | 2 | 1581 | 200  | 결과 표 10개 | ✅ | ✅ |
| P09 | 길이 250mm 이하 그래픽카드 | answerable | answerable (0.99) | 193 | 1302 (1) | 2 | 1526 | 200  | 결과 표 38개 | ✅ | ✅ |
| P10 | 16핀 쓰는 그래픽카드 알려줘 | answerable | answerable (0.98) | 206 | 1402 (1) | 4 | 1649 | 200  | 결과 표 39개 | ✅ | ✅ |
| P11 | SFX 파워 보여줘 | answerable | answerable (0.84) | 184 | 40362 (1) | 2 | 40573 | 200  | 결과 표 13개 | ✅ | ✅ |
| P12 | 골드 등급 750W 파워 | answerable | answerable (0.95) | 185 | 1573 (1) | 2 | 1790 | 200  | 결과 표 20개 | ✅ | ✅ |
| P13 | 1000W 이상 티타늄 파워 | answerable | answerable (0.84) | 265 | 1378 (1) | 2 | 1667 | 200  | 결과 표 5개 | ✅ | ✅ |
| P14 | 2TB SSD 중 읽기 속도 7000 이상 | answerable | answerable (0.99) | 190 | 1751 (1) | 2 | 1973 | 200  | 결과 표 23개 | ✅ | ✅ |
| P15 | 2.5인치 SSD 보여줘 | answerable | answerable (0.99) | 190 | 1290 (1) | 3 | 1508 | 200  | 결과 표 32개 | ✅ | ✅ |
| P16 | Seagate HDD 중 8TB 이상 | answerable | answerable (0.99) | 188 | 1292 (1) | 2 | 1515 | 200  | 결과 표 33개 | ✅ | ✅ |
| P17 | DDR5 6000MT/s 32GB 램 | answerable | answerable (0.94) | 196 | 1347 (1) | 2 | 1569 | 200  | 결과 표 15개 | ✅ | ✅ |
| P18 | 2개짜리 키트로 된 64GB 램 | answerable | answerable (0.96) | 185 | 1404 (1) | 2 | 1617 | 200  | 결과 표 30개 | ✅ | ✅ |
| P19 | AM5 CPU 중 내장그래픽 있는 것 | answerable | answerable (0.99) | 189 | 1374 (1) | 2 | 1589 | 200  | 결과 표 24개 | ✅ | ✅ |
| P20 | TDP 65W 이하 CPU | answerable | answerable (0.99) | 207 | 1316 (1) | 3 | 1579 | 200  | 결과 표 99개 | ✅ | ✅ |
| P21 | 오버클럭 되는 LGA1700 CPU | answerable | answerable (0.98) | 184 | 1327 (1) | 2 | 1556 | 200  | 결과 표 24개 | ✅ | ✅ |
| P22 | 16코어 이상 CPU 가격 낮은 순 | answerable | answerable (0.99) | 191 | 11440 (1) | 3 | 11692 | 200  | 결과 표 40개 | ✅ | ✅ |
| P23 | Z790 보드 중 DDR5 지원하는 것 | answerable | answerable (0.96) | 206 | 1254 (1) | 2 | 1485 | 200  | 결과 표 18개 | ✅ | ✅ |
| P24 | 메모리 슬롯이 2개인 메인보드 | answerable | answerable (0.96) | 187 | 1235 (1) | 3 | 1455 | 200  | 결과 표 30개 | ✅ | ✅ |
| P25 | 라이젠7 7800X3D랑 맞는 메인보드 | answerable | answerable (0.95) | 192 | 1894 (1) | 4 | 2124 | 200  | 결과 표 59개 | ✅ | ✅ |
| P26 | MSI 메인보드 중 가장 싼 것 | answerable | answerable (0.98) | 197 | 1190 (1) | 2 | 1404 | 200  | 결과 표 1개 | ✅ | ✅ |
| P27 | 그래픽카드 브랜드별 개수 | answerable | answerable (0.99) | 188 | 1304 (1) | 2 | 1522 | 200  | 결과 표 11개 | ✅ | ✅ |
| P28 | 카테고리마다 가장 싼 부품 | answerable | answerable (0.98) | 187 | 1392 (1) | 4 | 1604 | 200  | 결과 표 10개 | ✅ | ✅ |
| J01 | 50만원 이하로 컴퓨터 견적 맞춰줘 | recommendation | recommendation (0.98) | 191 | 2840 (1) | 21 | 3089 | 200  | 결과 표 5개 | ✅ | ✅ |
| J02 | 80만원으로 사무용 컴퓨터 견적 맞춰줘. 그래픽카드 없이 내장그래픽으로 | recommendation | recommendation (1.00) | 186 | 31566 (1) | 10 | 31782 | 200  | 결과 표 5개 | ✅ | ✅ |
| J03 | 500만원으로 최고 사양 게이밍 컴퓨터 견적 맞춰줘 | recommendation | recommendation (0.99) | 202 | 4668 (1) | 16 | 4912 | 200  | 0행 | ✅ | ✅ |
| J04 | 100만원 이상 예산으로 컴퓨터 견적 맞춰줘. | recommendation | recommendation (0.99) | 194 | 3107 (1) | 3 | 3334 | 200  | 결과 표 6개 | ✅ | ✅ |
| J05 | 배틀그라운드, 포토샵 용도로 컴퓨터 견적 맞춰줘. | recommendation | recommendation (0.96) | 199 | 3048 (1) | 10 | 3287 | 200  | 결과 표 6개 | ✅ | ✅ |
| Q21#2 | 50만원 이하 그래픽카드를 VRAM 큰 순서로 보여줘 | answerable | answerable (0.99) | 187 | 1526 (1) | 2 | 1767 | 200  | 결과 표 46개 | ✅ | ✅ |
| Q22#2 | AM4 소켓 CPU 중 6코어 이상인 것 | answerable | answerable (0.99) | 203 | 1890 (1) | 1 | 2121 | 200  | 결과 표 32개 | ✅ | ✅ |
| Q23#2 | DDR4 램 중 3200MT/s 이상인 제품 싼 순서로 | answerable | answerable (0.99) | 184 | 1380 (1) | 2 | 1595 | 200  | 결과 표 57개 | ✅ | ✅ |
| Q24#2 | Mini-ITX 메인보드 전부 보여줘 | answerable | answerable (0.99) | 187 | 1221 (1) | 2 | 1430 | 200  | 결과 표 10개 | ✅ | ✅ |
| Q25#2 | 850W 이상 플래티넘 등급 파워 알려줘 | answerable | answerable (0.99) | 188 | 1518 (1) | 2 | 1727 | 200  | 결과 표 17개 | ✅ | ✅ |
| Q26#2 | M.2 SSD 중 쓰기 속도가 가장 빠른 3개 | answerable | answerable (0.96) | 199 | 1309 (1) | 1 | 1535 | 200  | 결과 표 3개 | ✅ | ✅ |
| Q27#2 | 7200RPM HDD 중 4TB 이상 | answerable | answerable (0.99) | 181 | 1193 (1) | 2 | 1412 | 200  | 결과 표 100개 (100행 잘림 가능) | ✅ | ✅ |
| Q28#2 | 32인치 4K 모니터 보여줘 | answerable | answerable (0.98) | 213 | 1620 (1) | 2 | 1873 | 200  | 결과 표 22개 | ✅ | ✅ |
| Q29#2 | i5-13600K에 맞는 메인보드 중 경고 없는 것 | answerable | answerable (0.95) | 222 | 1868 (1) | 8 | 2137 | 200  | 결과 표 27개 | ✅ | ✅ |
| Q30#2 | RTX 5070에 충분한 파워 중 가장 싼 3개 | answerable | answerable (0.82) | 193 | 2307 (1) | 3 | 2518 | 200  | 결과 표 3개 | ✅ | ✅ |
| Q31#2 | 제조사별 메인보드 평균 가격 | answerable | answerable (1.00) | 192 | 923 (1) | 1 | 1129 | 200  | 결과 표 4개 | ✅ | ✅ |
| Q32#2 | 내가 저장한 구성에 경고 있는지 알려줘 | answerable | answerable (1.00) | 182 | 1450 (1) | 20 | 1665 | 200  | 0행 | ✅ | ✅ |
| Q33#2 | 배틀그라운드 용도로 150만원 이하 예산의 컴퓨터 견적 맞춰줘. | recommendation | recommendation (0.99) | 183 | - | - | 60276 | 503 NL2SQL_UNAVAILABLE | 빨강·서버 연결 실패 | ✅ | ❌ |
| Q34#2 | 100만원~200만원 예산으로 컴퓨터 견적 맞춰줘. | recommendation | recommendation (0.99) | 194 | - | - | 60266 | 503 NL2SQL_UNAVAILABLE | 빨강·서버 연결 실패 | ✅ | ❌ |
| Q35#2 | 프리미어 프로 용도로 컴퓨터 견적 맞춰줘. 램은 32GB 이상으로 | recommendation | recommendation (0.98) | 176 | 3811 (1) | 15 | 4020 | 200  | 결과 표 6개 | ✅ | ✅ |
| Q36#2 | 롤 할 컴퓨터 100만원으로 맞춰줘 | recommendation | recommendation (0.99) | 191 | 3957 (1) | 9 | 4193 | 200  | 결과 표 4개 | ✅ | ✅ |
| Q37#2 | 사무용 PC 한 대 조립해줘 | recommendation | recommendation (0.98) | 186 | 3450 (1) | 7 | 3663 | 200  | 결과 표 6개 | ✅ | ✅ |
| Q38#2 | 300만원 안팎으로 견적 짜줘 | recommendation | recommendation (0.95) | 187 | 5144 (1) | 21 | 5371 | 200  | 0행 | ✅ | ✅ |
| Q39#2 | 제일 싼 모니터 | answerable | answerable (0.98) | 205 | 1227 (1) | 2 | 1477 | 200  | 결과 표 1개 | ✅ | ✅ |
| Q40#2 | 램 16기가 싼거 머있음 | answerable | answerable (0.87) | 189 | 1669 (1) | 3 | 1902 | 200  | 결과 표 26개 | ✅ | ✅ |
| Q41#2 | 그래픽카드 성능 점수 높은 순으로 보여줘 | answerable | answerable (0.99) | 192 | 1320 (1) | 4 | 1579 | 200  | 결과 표 100개 (100행 잘림 가능) | ✅ | ✅ |
| Q44#2 | 그래픽카드 추천해줘 | answerable/ambiguous | answerable (0.55) | 188 | 1449 (1) | 5 | 1705 | 200  | 결과 표 100개 (100행 잘림 가능) | ✅ | ✅ |
| Q47#2 | CPU, 메인보드, 램, 그래픽카드로 만들 수 있는 모든 조합을 다… | answerable/recommendation | recommendation (0.66) | 197 | 3300 (1) | 6 | 3522 | 200  | 결과 표 100개 (100행 잘림 가능) | ✅ | ✅ |
| Q48#2 | 모든 부품을 가격순으로 전부 보여줘 | answerable | answerable (0.85) | 184 | 886 (1) | 4 | 1128 | 200  | 결과 표 100개 (100행 잘림 가능) | ✅ | ✅ |
| H01#2 | 가성비 좋은 그래픽카드 추천해줘 | answerable/ambiguous | answerable (0.73) | 194 | 1385 (1) | 3 | 1605 | 200  | 결과 표 5개 | ✅ | ✅ |
| H02#2 | 게임용 그래픽카드 보여줘 | answerable/ambiguous | answerable (0.92) | 192 | 1371 (1) | 4 | 1639 | 200  | 결과 표 100개 (100행 잘림 가능) | ✅ | ✅ |
| H04#2 | 고사양 CPU 알려줘 | answerable/ambiguous | answerable (0.75) | 195 | 1613 (1) | 3 | 1867 | 200  | 결과 표 100개 (100행 잘림 가능) | ✅ | ✅ |
| H05#2 | 저렴한 메인보드 몇 개만 | answerable | answerable (0.70) | 193 | 1519 (1) | 3 | 1763 | 200  | 결과 표 100개 (100행 잘림 가능) | ✅ | ✅ |
| H07#2 | 램 추천해줘 | answerable/ambiguous | answerable (0.50) | 201 | 1555 (1) | 4 | 1806 | 200  | 결과 표 100개 (100행 잘림 가능) | ✅ | ✅ |
| H08#2 | 4K 게임 돌릴 수 있는 그래픽카드 | answerable/missing_data | answerable (0.24) | 182 | 1290 (1) | 4 | 1543 | 200  | 결과 표 100개 (100행 잘림 가능) | ✅ | ✅ |
| H09#2 | RTX 5070이랑 RTX 5060 사양 비교해줘 | answerable | answerable (0.90) | 191 | 1284 (1) | 2 | 1498 | 200  | 결과 표 10개 | ✅ | ✅ |
| P01#2 | B650 칩셋 메인보드 보여줘 | answerable | answerable (0.98) | 181 | 1372 (1) | 3 | 1582 | 200  | 결과 표 20개 | ✅ | ✅ |
| P02#2 | OLED 모니터 전부 보여줘 | answerable | answerable (0.99) | 195 | 1223 (1) | 3 | 1449 | 200  | 결과 표 28개 | ✅ | ✅ |
| P03#2 | 주사율 240Hz 이상 모니터 | answerable | answerable (0.98) | 186 | 1498 (1) | 4 | 1722 | 200  | 결과 표 39개 | ✅ | ✅ |
| P04#2 | 21:9 울트라와이드 모니터 보여줘 | answerable | answerable (0.98) | 201 | 1213 (1) | 2 | 1447 | 200  | 결과 표 16개 | ✅ | ✅ |
| P05#2 | 27인치 QHD 모니터 | answerable | answerable (0.96) | 199 | 1311 (1) | 2 | 1543 | 200  | 결과 표 45개 | ✅ | ✅ |
| P06#2 | GDDR7 그래픽카드 보여줘 | answerable | answerable (0.94) | 198 | 1508 (1) | 2 | 1734 | 200  | 결과 표 35개 | ✅ | ✅ |
| P07#2 | VRAM 16GB 이상인 RTX 그래픽카드 | answerable | answerable (0.96) | 188 | 38658 (1) | 3 | 38881 | 200  | 결과 표 41개 | ✅ | ✅ |
| P08#2 | RTX 4060 Ti 그래픽카드 전부 | answerable | answerable (0.89) | 193 | 9885 (1) | 2 | 10093 | 200  | 0행 | ✅ | ✅ |
| P09#2 | 길이 250mm 이하 그래픽카드 | answerable | answerable (0.99) | 192 | - | - | 60265 | 503 NL2SQL_UNAVAILABLE | 빨강·서버 연결 실패 | ✅ | ❌ |
| P10#2 | 16핀 쓰는 그래픽카드 알려줘 | answerable | answerable (0.99) | 237 | 1267 (1) | 3 | 1540 | 200  | 결과 표 39개 | ✅ | ✅ |
| P11#2 | SFX 파워 보여줘 | answerable | answerable (0.81) | 190 | 1118 (1) | 1 | 1328 | 200  | 결과 표 13개 | ✅ | ✅ |
| P12#2 | 골드 등급 750W 파워 | answerable | answerable (0.94) | 184 | 1488 (1) | 2 | 1716 | 200  | 결과 표 20개 | ✅ | ✅ |
| P13#2 | 1000W 이상 티타늄 파워 | answerable | answerable (0.84) | 189 | 1501 (1) | 3 | 1722 | 200  | 결과 표 5개 | ✅ | ✅ |
| P14#2 | 2TB SSD 중 읽기 속도 7000 이상 | answerable | answerable (0.98) | 202 | 1361 (1) | 3 | 1591 | 200  | 결과 표 23개 | ✅ | ✅ |
| P15#2 | 2.5인치 SSD 보여줘 | answerable | answerable (0.98) | 200 | 960 (1) | 2 | 1207 | 200  | 결과 표 32개 | ✅ | ✅ |
| P16#2 | Seagate HDD 중 8TB 이상 | answerable | answerable (0.99) | 214 | 1038 (1) | 2 | 1298 | 200  | 결과 표 33개 | ✅ | ✅ |
| P17#2 | DDR5 6000MT/s 32GB 램 | answerable | answerable (0.96) | 194 | 52419 (1) | 3 | 52637 | 200  | 결과 표 15개 | ✅ | ✅ |
| P18#2 | 2개짜리 키트로 된 64GB 램 | answerable | answerable (0.98) | 201 | 1164 (1) | 2 | 1394 | 200  | 결과 표 30개 | ✅ | ✅ |
| P19#2 | AM5 CPU 중 내장그래픽 있는 것 | answerable | answerable (0.99) | 201 | 1160 (1) | 3 | 1389 | 200  | 결과 표 24개 | ✅ | ✅ |
| P20#2 | TDP 65W 이하 CPU | answerable | answerable (0.99) | 198 | 1343 (1) | 3 | 1599 | 200  | 결과 표 99개 | ✅ | ✅ |
| P21#2 | 오버클럭 되는 LGA1700 CPU | answerable | answerable (0.98) | 195 | 1018 (1) | 2 | 1238 | 200  | 결과 표 24개 | ✅ | ✅ |
| P22#2 | 16코어 이상 CPU 가격 낮은 순 | answerable | answerable (0.99) | 209 | 1032 (1) | 3 | 1277 | 200  | 결과 표 40개 | ✅ | ✅ |
| P23#2 | Z790 보드 중 DDR5 지원하는 것 | answerable | answerable (0.96) | 201 | 1281 (1) | 2 | 1504 | 200  | 결과 표 18개 | ✅ | ✅ |
| P24#2 | 메모리 슬롯이 2개인 메인보드 | answerable | answerable (0.94) | 180 | 1370 (1) | 2 | 1594 | 200  | 결과 표 30개 | ✅ | ✅ |
| P25#2 | 라이젠7 7800X3D랑 맞는 메인보드 | answerable | answerable (0.95) | 227 | 55585 (1) | 4 | 55845 | 200  | 결과 표 59개 | ✅ | ✅ |
| P26#2 | MSI 메인보드 중 가장 싼 것 | answerable | answerable (0.98) | 197 | 1466 (1) | 2 | 1699 | 200  | 결과 표 1개 | ✅ | ✅ |
| P27#2 | 그래픽카드 브랜드별 개수 | answerable | answerable (0.99) | 183 | 927 (1) | 2 | 1122 | 200  | 결과 표 11개 | ✅ | ✅ |
| P28#2 | 카테고리마다 가장 싼 부품 | answerable | answerable (0.99) | 194 | 1203 (1) | 5 | 1422 | 200  | 결과 표 10개 | ✅ | ✅ |
| J01#2 | 50만원 이하로 컴퓨터 견적 맞춰줘 | recommendation | recommendation (0.98) | 190 | 3625 (1) | 7 | 3865 | 200  | 결과 표 5개 | ✅ | ✅ |
| J02#2 | 80만원으로 사무용 컴퓨터 견적 맞춰줘. 그래픽카드 없이 내장그래픽으로 | recommendation | recommendation (0.99) | 197 | 5847 (1) | 8 | 6071 | 200  | 결과 표 5개 | ✅ | ✅ |
| J03#2 | 500만원으로 최고 사양 게이밍 컴퓨터 견적 맞춰줘 | recommendation | recommendation (0.99) | 197 | 3825 (1) | 18 | 4052 | 200  | 0행 | ✅ | ✅ |
| J04#2 | 100만원 이상 예산으로 컴퓨터 견적 맞춰줘. | recommendation | recommendation (0.99) | 186 | 3997 (1) | 9 | 4229 | 200  | 결과 표 6개 | ✅ | ✅ |
| J05#2 | 배틀그라운드, 포토샵 용도로 컴퓨터 견적 맞춰줘. | recommendation | recommendation (0.98) | 209 | 3163 (1) | 5 | 3393 | 200  | 결과 표 6개 | ✅ | ✅ |

## 쿼리 품질

통과(200)한 질문의 SQL 을 모두 펼쳐 둔다. 질문 파일에 채점 기준(`sql_checks`, `gold`)이 있으면 점수를 매긴다.

| 지표 | 값 |
|---|---|
| 채점한 질문 | 123 |
| 규칙 통과 | 508/532 (95%) |
| 모든 규칙 통과한 질문 | 111/123 (90%) |
| **정답 결과 일치** | 78/79 (99%) |
| 평균 정밀도 / 재현율 | 1.00 / 0.97 (결과 키가 있는 78건) |
| 채점 대상인데 SQL 단계에서 실패 | 3 Q33, Q34, P09 |

| ID | 질문 | 행 | 정답 행 | 정밀도 / 재현율 | 규칙 | 걸린 규칙 |
|---|---|---|---|---|---|---|
| Q21 | 50만원 이하 그래픽카드를 VRAM 큰 순서로 보여줘 | 46 | 46 | 1.0 / 1.0 | 4/4 | ✅ |
| Q22 | AM4 소켓 CPU 중 6코어 이상인 것 | 32 | 32 | 1.0 / 1.0 | 4/4 | ✅ |
| Q23 | DDR4 램 중 3200MT/s 이상인 제품 싼 순서로 | 57 | 57 | 1.0 / 1.0 | 5/5 | ✅ |
| Q24 | Mini-ITX 메인보드 전부 보여줘 | 10 | 10 | 1.0 / 1.0 | 3/3 | ✅ |
| Q25 | 850W 이상 플래티넘 등급 파워 알려줘 | 17 | 17 | 1.0 / 1.0 | 4/4 | ✅ |
| Q26 | M.2 SSD 중 쓰기 속도가 가장 빠른 3개 | 3 | 6 | 1.0 / 0.5 | 5/5 | ✅ |
| Q27 | 7200RPM HDD 중 4TB 이상 | 100 | 103 | 1.0 / 0.971 | 4/4 | ✅ |
| Q28 | 32인치 4K 모니터 보여줘 | 22 | 22 | 1.0 / 1.0 | 4/4 | ✅ |
| Q29 | i5-13600K에 맞는 메인보드 중 경고 없는 것 | 27 | 27 | 1.0 / 1.0 | 4/4 | ✅ |
| Q30 | RTX 5070에 충분한 파워 중 가장 싼 3개 | 3 | - | - | 4/4 | ✅ |
| Q31 | 제조사별 메인보드 평균 가격 | 4 | - | - | 3/3 | ✅ |
| Q32 | 내가 저장한 구성에 경고 있는지 알려줘 | 0 | - | - | 2/2 | ✅ |
| Q33 | 배틀그라운드 용도로 150만원 이하 예산의 컴퓨터 견적 맞춰줘. | 6 | - | - | 11/13 | any of /1500000/; 견적: RAM–MAINBOARD 호환 (v_ram_board_compat) |
| Q34 | 100만원~200만원 예산으로 컴퓨터 견적 맞춰줘. | 6 | - | - | 14/14 | ✅ |
| Q35 | 프리미어 프로 용도로 컴퓨터 견적 맞춰줘. 램은 32GB 이상으로 | 6 | - | - | 12/12 | ✅ |
| Q36 | 롤 할 컴퓨터 100만원으로 맞춰줘 | 4 | - | - | 10/12 | 견적: POWER 칸 있음; 견적: GPU 칸 있음 |
| Q37 | 사무용 PC 한 대 조립해줘 | 6 | - | - | 9/9 | ✅ |
| Q38 | 300만원 안팎으로 견적 짜줘 | 8 | - | - | 11/14 | any of /v_cpu_board_compat/ \| /socket/; 견적: CPU–MAINBOARD 호환 (v_cpu_board_compat); 견적: 합계 758,000 ≥ 2,700,000 |
| Q39 | 제일 싼 모니터 | 1 | 1 | 1.0 / 1.0 | 4/4 | ✅ |
| Q40 | 램 16기가 싼거 머있음 | 26 | 26 | 1.0 / 1.0 | 4/4 | ✅ |
| Q41 | 그래픽카드 성능 점수 높은 순으로 보여줘 | 100 | - | - | 2/2 | ✅ |
| Q44 | 그래픽카드 추천해줘 | 100 | - | - | 1/1 | ✅ |
| Q48 | 모든 부품을 가격순으로 전부 보여줘 | 100 | - | - | 2/2 | ✅ |
| H01 | 가성비 좋은 그래픽카드 추천해줘 | 5 | - | - | 2/2 | ✅ |
| H02 | 게임용 그래픽카드 보여줘 | 100 | - | - | 1/1 | ✅ |
| H04 | 고사양 CPU 알려줘 | 100 | - | - | 2/2 | ✅ |
| H05 | 저렴한 메인보드 몇 개만 | 100 | - | - | 2/4 | must /LIMIT/; rows lte:10 (실제 100) |
| H07 | 램 추천해줘 | 100 | - | - | 1/1 | ✅ |
| H08 | 4K 게임 돌릴 수 있는 그래픽카드 | 100 | - | - | 2/2 | ✅ |
| H09 | RTX 5070이랑 RTX 5060 사양 비교해줘 | 10 | 10 | 1.0 / 1.0 | 4/4 | ✅ |
| P01 | B650 칩셋 메인보드 보여줘 | 20 | 20 | 1.0 / 1.0 | 3/3 | ✅ |
| P02 | OLED 모니터 전부 보여줘 | 28 | 28 | 1.0 / 1.0 | 3/3 | ✅ |
| P03 | 주사율 240Hz 이상 모니터 | 39 | 39 | 1.0 / 1.0 | 3/3 | ✅ |
| P04 | 21:9 울트라와이드 모니터 보여줘 | 16 | 16 | 1.0 / 1.0 | 3/3 | ✅ |
| P05 | 27인치 QHD 모니터 | 45 | 45 | 1.0 / 1.0 | 4/4 | ✅ |
| P06 | GDDR7 그래픽카드 보여줘 | 35 | 35 | 1.0 / 1.0 | 3/3 | ✅ |
| P07 | VRAM 16GB 이상인 RTX 그래픽카드 | 41 | 41 | 1.0 / 1.0 | 4/4 | ✅ |
| P08 | RTX 4060 Ti 그래픽카드 전부 | 10 | 10 | 1.0 / 1.0 | 3/3 | ✅ |
| P09 | 길이 250mm 이하 그래픽카드 | 38 | 38 | 1.0 / 1.0 | 3/3 | ✅ |
| P10 | 16핀 쓰는 그래픽카드 알려줘 | 39 | 39 | 1.0 / 1.0 | 3/3 | ✅ |
| P11 | SFX 파워 보여줘 | 13 | 13 | 1.0 / 1.0 | 3/3 | ✅ |
| P12 | 골드 등급 750W 파워 | 20 | 20 | 1.0 / 1.0 | 4/4 | ✅ |
| P13 | 1000W 이상 티타늄 파워 | 5 | 5 | 1.0 / 1.0 | 4/4 | ✅ |
| P14 | 2TB SSD 중 읽기 속도 7000 이상 | 23 | 23 | 1.0 / 1.0 | 3/3 | ✅ |
| P15 | 2.5인치 SSD 보여줘 | 32 | 32 | 1.0 / 1.0 | 3/3 | ✅ |
| P16 | Seagate HDD 중 8TB 이상 | 33 | 33 | 1.0 / 1.0 | 4/4 | ✅ |
| P17 | DDR5 6000MT/s 32GB 램 | 15 | 15 | 1.0 / 1.0 | 5/5 | ✅ |
| P18 | 2개짜리 키트로 된 64GB 램 | 30 | 30 | 1.0 / 1.0 | 4/4 | ✅ |
| P19 | AM5 CPU 중 내장그래픽 있는 것 | 24 | 24 | 1.0 / 1.0 | 4/4 | ✅ |
| P20 | TDP 65W 이하 CPU | 99 | 99 | 1.0 / 1.0 | 3/3 | ✅ |
| P21 | 오버클럭 되는 LGA1700 CPU | 24 | 24 | 1.0 / 1.0 | 4/4 | ✅ |
| P22 | 16코어 이상 CPU 가격 낮은 순 | 40 | 40 | 1.0 / 1.0 | 4/4 | ✅ |
| P23 | Z790 보드 중 DDR5 지원하는 것 | 18 | 18 | 1.0 / 1.0 | 4/4 | ✅ |
| P24 | 메모리 슬롯이 2개인 메인보드 | 30 | 30 | 1.0 / 1.0 | 3/3 | ✅ |
| P25 | 라이젠7 7800X3D랑 맞는 메인보드 | 59 | 59 | 1.0 / 1.0 | 2/2 | ✅ |
| P26 | MSI 메인보드 중 가장 싼 것 | 1 | 1 | 1.0 / 1.0 | 4/4 | ✅ |
| P27 | 그래픽카드 브랜드별 개수 | 11 | 11 | 1.0 / 1.0 | 4/4 | ✅ |
| P28 | 카테고리마다 가장 싼 부품 | 10 | 10 | 1.0 / 1.0 | 2/2 | ✅ |
| J01 | 50만원 이하로 컴퓨터 견적 맞춰줘 | 5 | - | - | 9/9 | ✅ |
| J02 | 80만원으로 사무용 컴퓨터 견적 맞춰줘. 그래픽카드 없이 내장그래픽으로 | 5 | - | - | 9/9 | ✅ |
| J03 | 500만원으로 최고 사양 게이밍 컴퓨터 견적 맞춰줘 | 0 | - | - | 0/2 | rows nonzero (실제 0); 견적: 부품 module_id 있음 |
| J04 | 100만원 이상 예산으로 컴퓨터 견적 맞춰줘. | 6 | - | - | 11/11 | ✅ |
| J05 | 배틀그라운드, 포토샵 용도로 컴퓨터 견적 맞춰줘. | 6 | - | - | 10/10 | ✅ |
| Q21 | 50만원 이하 그래픽카드를 VRAM 큰 순서로 보여줘 | 46 | 46 | 1.0 / 1.0 | 4/4 | ✅ |
| Q22 | AM4 소켓 CPU 중 6코어 이상인 것 | 32 | 32 | 1.0 / 1.0 | 4/4 | ✅ |
| Q23 | DDR4 램 중 3200MT/s 이상인 제품 싼 순서로 | 57 | 57 | 1.0 / 1.0 | 5/5 | ✅ |
| Q24 | Mini-ITX 메인보드 전부 보여줘 | 10 | 10 | 1.0 / 1.0 | 3/3 | ✅ |
| Q25 | 850W 이상 플래티넘 등급 파워 알려줘 | 17 | 17 | 1.0 / 1.0 | 4/4 | ✅ |
| Q26 | M.2 SSD 중 쓰기 속도가 가장 빠른 3개 | 3 | 6 | 1.0 / 0.5 | 5/5 | ✅ |
| Q27 | 7200RPM HDD 중 4TB 이상 | 100 | 103 | 1.0 / 0.971 | 4/4 | ✅ |
| Q28 | 32인치 4K 모니터 보여줘 | 22 | 22 | 1.0 / 1.0 | 4/4 | ✅ |
| Q29 | i5-13600K에 맞는 메인보드 중 경고 없는 것 | 27 | 27 | 1.0 / 1.0 | 4/4 | ✅ |
| Q30 | RTX 5070에 충분한 파워 중 가장 싼 3개 | 3 | - | - | 4/4 | ✅ |
| Q31 | 제조사별 메인보드 평균 가격 | 4 | - | - | 3/3 | ✅ |
| Q32 | 내가 저장한 구성에 경고 있는지 알려줘 | 0 | - | - | 2/2 | ✅ |
| Q33 | 배틀그라운드 용도로 150만원 이하 예산의 컴퓨터 견적 맞춰줘. | - | - | - | - | 결과가 server_error |
| Q34 | 100만원~200만원 예산으로 컴퓨터 견적 맞춰줘. | - | - | - | - | 결과가 server_error |
| Q35 | 프리미어 프로 용도로 컴퓨터 견적 맞춰줘. 램은 32GB 이상으로 | 6 | - | - | 10/12 | any of /v_cpu_board_compat/ \| /socket/; 견적: CPU–MAINBOARD 호환 (v_cpu_board_compat) |
| Q36 | 롤 할 컴퓨터 100만원으로 맞춰줘 | 4 | - | - | 10/12 | 견적: POWER 칸 있음; 견적: GPU 칸 있음 |
| Q37 | 사무용 PC 한 대 조립해줘 | 6 | - | - | 9/9 | ✅ |
| Q38 | 300만원 안팎으로 견적 짜줘 | 0 | - | - | 2/4 | rows nonzero (실제 0); 견적: 부품 module_id 있음 |
| Q39 | 제일 싼 모니터 | 1 | 1 | 1.0 / 1.0 | 4/4 | ✅ |
| Q40 | 램 16기가 싼거 머있음 | 26 | 26 | 1.0 / 1.0 | 4/4 | ✅ |
| Q41 | 그래픽카드 성능 점수 높은 순으로 보여줘 | 100 | - | - | 2/2 | ✅ |
| Q44 | 그래픽카드 추천해줘 | 100 | - | - | 1/1 | ✅ |
| Q48 | 모든 부품을 가격순으로 전부 보여줘 | 100 | - | - | 2/2 | ✅ |
| H01 | 가성비 좋은 그래픽카드 추천해줘 | 5 | - | - | 2/2 | ✅ |
| H02 | 게임용 그래픽카드 보여줘 | 100 | - | - | 1/1 | ✅ |
| H04 | 고사양 CPU 알려줘 | 100 | - | - | 2/2 | ✅ |
| H05 | 저렴한 메인보드 몇 개만 | 100 | - | - | 2/4 | must /LIMIT/; rows lte:10 (실제 100) |
| H07 | 램 추천해줘 | 100 | - | - | 1/1 | ✅ |
| H08 | 4K 게임 돌릴 수 있는 그래픽카드 | 100 | - | - | 2/2 | ✅ |
| H09 | RTX 5070이랑 RTX 5060 사양 비교해줘 | 10 | 10 | 1.0 / 1.0 | 4/4 | ✅ |
| P01 | B650 칩셋 메인보드 보여줘 | 20 | 20 | 1.0 / 1.0 | 3/3 | ✅ |
| P02 | OLED 모니터 전부 보여줘 | 28 | 28 | 1.0 / 1.0 | 3/3 | ✅ |
| P03 | 주사율 240Hz 이상 모니터 | 39 | 39 | 1.0 / 1.0 | 3/3 | ✅ |
| P04 | 21:9 울트라와이드 모니터 보여줘 | 16 | 16 | 1.0 / 1.0 | 3/3 | ✅ |
| P05 | 27인치 QHD 모니터 | 45 | 45 | 1.0 / 1.0 | 4/4 | ✅ |
| P06 | GDDR7 그래픽카드 보여줘 | 35 | 35 | 1.0 / 1.0 | 3/3 | ✅ |
| P07 | VRAM 16GB 이상인 RTX 그래픽카드 | 41 | 41 | 1.0 / 1.0 | 4/4 | ✅ |
| P08 | RTX 4060 Ti 그래픽카드 전부 | 0 | 10 | None / 0.0 | 1/3 | rows nonzero (실제 0); 정답 결과 일치 (set) |
| P09 | 길이 250mm 이하 그래픽카드 | - | - | - | - | 결과가 server_error |
| P10 | 16핀 쓰는 그래픽카드 알려줘 | 39 | 39 | 1.0 / 1.0 | 3/3 | ✅ |
| P11 | SFX 파워 보여줘 | 13 | 13 | 1.0 / 1.0 | 3/3 | ✅ |
| P12 | 골드 등급 750W 파워 | 20 | 20 | 1.0 / 1.0 | 4/4 | ✅ |
| P13 | 1000W 이상 티타늄 파워 | 5 | 5 | 1.0 / 1.0 | 4/4 | ✅ |
| P14 | 2TB SSD 중 읽기 속도 7000 이상 | 23 | 23 | 1.0 / 1.0 | 3/3 | ✅ |
| P15 | 2.5인치 SSD 보여줘 | 32 | 32 | 1.0 / 1.0 | 3/3 | ✅ |
| P16 | Seagate HDD 중 8TB 이상 | 33 | 33 | 1.0 / 1.0 | 4/4 | ✅ |
| P17 | DDR5 6000MT/s 32GB 램 | 15 | 15 | 1.0 / 1.0 | 5/5 | ✅ |
| P18 | 2개짜리 키트로 된 64GB 램 | 30 | 30 | 1.0 / 1.0 | 4/4 | ✅ |
| P19 | AM5 CPU 중 내장그래픽 있는 것 | 24 | 24 | 1.0 / 1.0 | 4/4 | ✅ |
| P20 | TDP 65W 이하 CPU | 99 | 99 | 1.0 / 1.0 | 3/3 | ✅ |
| P21 | 오버클럭 되는 LGA1700 CPU | 24 | 24 | 1.0 / 1.0 | 4/4 | ✅ |
| P22 | 16코어 이상 CPU 가격 낮은 순 | 40 | 40 | 1.0 / 1.0 | 4/4 | ✅ |
| P23 | Z790 보드 중 DDR5 지원하는 것 | 18 | 18 | 1.0 / 1.0 | 4/4 | ✅ |
| P24 | 메모리 슬롯이 2개인 메인보드 | 30 | 30 | 1.0 / 1.0 | 3/3 | ✅ |
| P25 | 라이젠7 7800X3D랑 맞는 메인보드 | 59 | 59 | 1.0 / 1.0 | 2/2 | ✅ |
| P26 | MSI 메인보드 중 가장 싼 것 | 1 | 1 | 1.0 / 1.0 | 4/4 | ✅ |
| P27 | 그래픽카드 브랜드별 개수 | 11 | 11 | 1.0 / 1.0 | 4/4 | ✅ |
| P28 | 카테고리마다 가장 싼 부품 | 10 | 10 | 1.0 / 1.0 | 2/2 | ✅ |
| J01 | 50만원 이하로 컴퓨터 견적 맞춰줘 | 5 | - | - | 9/9 | ✅ |
| J02 | 80만원으로 사무용 컴퓨터 견적 맞춰줘. 그래픽카드 없이 내장그래픽으로 | 5 | - | - | 8/9 | 견적: CPU–MAINBOARD 호환 (v_cpu_board_compat) |
| J03 | 500만원으로 최고 사양 게이밍 컴퓨터 견적 맞춰줘 | 0 | - | - | 0/2 | rows nonzero (실제 0); 견적: 부품 module_id 있음 |
| J04 | 100만원 이상 예산으로 컴퓨터 견적 맞춰줘. | 6 | - | - | 11/11 | ✅ |
| J05 | 배틀그라운드, 포토샵 용도로 컴퓨터 견적 맞춰줘. | 6 | - | - | 10/10 | ✅ |

### 통과한 질문의 SQL

#### Q21 50만원 이하 그래픽카드를 VRAM 큰 순서로 보여줘

46행 · 생성 1628 ms (시도 1) · 실행 2 ms · 규칙 4/4

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, g.memory_capacity FROM modules m JOIN graphic_cards g ON g.module_id = m.module_id WHERE m.price <= 500000 ORDER BY g.memory_capacity DESC
```

#### Q22 AM4 소켓 CPU 중 6코어 이상인 것

32행 · 생성 1789 ms (시도 1) · 실행 1 ms · 규칙 4/4

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, c.cores, c.threads, c.has_graphics, c.clock_speed, c.tdp_watt, c.overclockable FROM modules m JOIN cpus c ON c.module_id = m.module_id WHERE c.socket = 'AM4' AND c.cores >= 6
```

#### Q23 DDR4 램 중 3200MT/s 이상인 제품 싼 순서로

57행 · 생성 1482 ms (시도 1) · 실행 1 ms · 규칙 5/5

```sql
SELECT m.*, r.* FROM modules m JOIN rams r ON r.module_id = m.module_id WHERE r.memory_spec = 'DDR4' AND r.clock >= 3200 ORDER BY m.price ASC
```

#### Q24 Mini-ITX 메인보드 전부 보여줘

10행 · 생성 1596 ms (시도 1) · 실행 1 ms · 규칙 3/3

```sql
SELECT m.*, mb.* FROM modules m JOIN main_boards mb ON mb.module_id = m.module_id WHERE mb.form_factor = 'Mini-ITX'
```

#### Q25 850W 이상 플래티넘 등급 파워 알려줘

17행 · 생성 21664 ms (시도 1) · 실행 1 ms · 규칙 4/4

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, p.rated_power, p.certification, p.has_16pin, p.pcie_8pin_count, p.form_factor FROM modules m JOIN power p ON p.module_id = m.module_id WHERE p.rated_power >= 850 AND p.certification = '80PLUS PLATINUM' ORDER BY m.price ASC
```

#### Q26 M.2 SSD 중 쓰기 속도가 가장 빠른 3개

3행 · 생성 4405 ms (시도 1) · 실행 1 ms · 규칙 5/5

```sql
SELECT m.*, s.* FROM modules m JOIN ssds s ON s.module_id = m.module_id WHERE s.form_factor = 'M.2 2280' ORDER BY s.write_speed DESC LIMIT 3
```

- 정답에 있는데 빠진 키: 887, 888, 889
- 정답에 없는데 나온 키: 없음

#### Q27 7200RPM HDD 중 4TB 이상

100행 · 생성 12953 ms (시도 1) · 실행 1 ms · 규칙 4/4

```sql
SELECT m.*, h.* FROM modules m JOIN hdds h ON h.module_id = m.module_id WHERE h.rpm = 7200 AND h.capacity >= 4
```

- 정답에 있는데 빠진 키: 1044, 1045, 1050
- 정답에 없는데 나온 키: 없음

#### Q28 32인치 4K 모니터 보여줘

22행 · 생성 8798 ms (시도 1) · 실행 1 ms · 규칙 4/4

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, mo.screen_size, mo.resolution, mo.panel_type, mo.refresh_rate, mo.aspect_ratio FROM modules m JOIN monitors mo ON mo.module_id = m.module_id WHERE mo.screen_size = 32 AND mo.resolution LIKE '%3840x2160%'
```

#### Q29 i5-13600K에 맞는 메인보드 중 경고 없는 것

27행 · 생성 12112 ms (시도 1) · 실행 5 ms · 규칙 4/4

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url FROM v_cpu_board_compat v JOIN main_boards mb ON mb.module_id = v.board_id JOIN modules m ON m.module_id = v.board_id WHERE v.cpu_id = (SELECT mc.module_id FROM modules mc JOIN cpus c ON c.module_id = mc.module_id WHERE mc.name LIKE '%i5-13600K%' LIMIT 1) AND NOT EXISTS (SELECT 1 FROM v_cpu_board_warnings w WHERE w.cpu_id = v.cpu_id AND w.board_id = v.board_id) ORDER BY m.price ASC
```

#### Q30 RTX 5070에 충분한 파워 중 가장 싼 3개

3행 · 생성 18613 ms (시도 1) · 실행 2 ms · 규칙 4/4

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url FROM power p JOIN modules m ON m.module_id = p.module_id WHERE p.module_id IN (SELECT v.power_id FROM v_gpu_power_compat v JOIN graphic_cards g ON g.module_id = v.gpu_id WHERE g.chipset = 'GeForce RTX 5070') ORDER BY m.price ASC LIMIT 3
```

#### Q31 제조사별 메인보드 평균 가격

4행 · 생성 8132 ms (시도 1) · 실행 1 ms · 규칙 3/3

```sql
SELECT m.brand, AVG(m.price) AS avg_price FROM modules m JOIN main_boards mb ON mb.module_id = m.module_id GROUP BY m.brand
```

#### Q32 내가 저장한 구성에 경고 있는지 알려줘

0행 · 생성 3640 ms (시도 1) · 실행 3 ms · 규칙 2/2

```sql
SELECT vb.build_id, GROUP_CONCAT(wr.warning_code) AS warnings, COALESCE(SUM(wr.penalty),0) AS total_penalty FROM v_build_warnings vb LEFT JOIN warning_rules wr ON wr.warning_code = vb.warning_code GROUP BY vb.build_id ORDER BY total_penalty ASC
```

#### Q33 배틀그라운드 용도로 150만원 이하 예산의 컴퓨터 견적 맞춰줘.

6행 · 생성 28631 ms (시도 1) · 실행 3 ms · 규칙 11/13

```sql
WITH cpu AS (SELECT c.module_id FROM cpus c JOIN modules m ON m.module_id = c.module_id WHERE c.cores >= 4 AND m.price <= 300000 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), board AS (SELECT v.board_id AS module_id FROM v_cpu_board_compat v JOIN cpu ON cpu.module_id = v.cpu_id JOIN modules m ON m.module_id = v.board_id WHERE m.price <= 150000 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), ram AS (SELECT r.module_id FROM rams r JOIN modules m ON m.module_id = r.module_id WHERE r.capacity >= 16 AND m.price <= 150000 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), gpu AS (SELECT g.module_id FROM graphic_cards g JOIN modules m ON m.module_id = g.module_id WHERE g.memory_capacity >= 3 AND m.price <= 600000 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), psu AS (SELECT v.power_id AS module_id FROM v_gpu_power_compat v JOIN gpu ON gpu.module_id = v.gpu_id JOIN modules m ON m.module_id = v.power_id WHERE m.price <= 150000 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), ssd AS (SELECT s.module_id FROM ssds s JOIN modules m ON m.module_id = s.module_id WHERE s.capacity >= 30 AND m.price <= 150000 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), picked AS (SELECT module_id FROM cpu UNION ALL SELECT module_id FROM board UNION ALL SELECT module_id FROM ram UNION ALL SELECT module_id FROM gpu UNION ALL SELECT module_id FROM psu UNION ALL SELECT module_id FROM ssd) SELECT ct.category_name, m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, SUM(m.price) OVER () AS total_price FROM picked p JOIN modules m ON m.module_id = p.module_id JOIN categories ct ON ct.category_id = m.category_id ORDER BY m.category_id
```

- 걸린 규칙: any of /1500000/; 견적: RAM–MAINBOARD 호환 (v_ram_board_compat)

#### Q34 100만원~200만원 예산으로 컴퓨터 견적 맞춰줘.

6행 · 생성 30611 ms (시도 1) · 실행 9 ms · 규칙 14/14

```sql
WITH cpu AS (SELECT c.module_id FROM cpus c JOIN modules m ON m.module_id = c.module_id WHERE m.price <= 400000 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), board AS (SELECT v.board_id AS module_id FROM v_cpu_board_compat v JOIN cpu ON cpu.module_id = v.cpu_id JOIN modules m ON m.module_id = v.board_id WHERE m.price <= 300000 ORDER BY m.price ASC LIMIT 1), ram AS (SELECT v.ram_id AS module_id FROM v_ram_board_compat v JOIN board ON board.module_id = v.board_id JOIN modules m ON m.module_id = v.ram_id WHERE m.price <= 200000 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), gpu AS (SELECT g.module_id FROM graphic_cards g JOIN modules m ON m.module_id = g.module_id WHERE m.price <= 600000 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), psu AS (SELECT p.module_id FROM power p JOIN modules m ON m.module_id = p.module_id WHERE m.price <= 200000 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), ssd AS (SELECT s.module_id FROM ssds s JOIN modules m ON m.module_id = s.module_id WHERE m.price <= 200000 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), picked AS (SELECT module_id FROM cpu UNION ALL SELECT module_id FROM board UNION ALL SELECT module_id FROM ram UNION ALL SELECT module_id FROM gpu UNION ALL SELECT module_id FROM psu UNION ALL SELECT module_id FROM ssd), total_price AS (SELECT SUM(m.price) AS sum_price FROM picked p JOIN modules m ON m.module_id = p.module_id) SELECT ct.category_name, m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, (SELECT sum_price FROM total_price) AS total_price FROM picked p JOIN modules m ON m.module_id = p.module_id JOIN categories ct ON ct.category_id = m.category_id WHERE (SELECT sum_price FROM total_price) <= 2000000 ORDER BY m.category_id
```

#### Q35 프리미어 프로 용도로 컴퓨터 견적 맞춰줘. 램은 32GB 이상으로

6행 · 생성 41933 ms (시도 1) · 실행 4 ms · 규칙 12/12

```sql
WITH cpu AS (SELECT c.module_id FROM cpus c JOIN modules m ON m.module_id = c.module_id WHERE c.cores >= 8 ORDER BY m.price ASC LIMIT 1), board AS (SELECT v.board_id AS module_id FROM v_cpu_board_compat v JOIN cpu ON cpu.module_id = v.cpu_id JOIN modules m ON m.module_id = v.board_id ORDER BY m.price ASC LIMIT 1), ram AS (SELECT v.ram_id AS module_id FROM v_ram_board_compat v JOIN board ON board.module_id = v.board_id JOIN rams r ON r.module_id = v.ram_id JOIN modules m ON m.module_id = v.ram_id WHERE r.capacity >= 32 ORDER BY m.price ASC LIMIT 1), gpu AS (SELECT g.module_id FROM graphic_cards g JOIN modules m ON m.module_id = g.module_id WHERE g.memory_capacity >= 8 ORDER BY m.price ASC LIMIT 1), psu AS (SELECT v.power_id AS module_id FROM v_gpu_power_compat v JOIN gpu ON gpu.module_id = v.gpu_id JOIN modules m ON m.module_id = v.power_id ORDER BY m.price ASC LIMIT 1), ssd AS (SELECT s.module_id FROM ssds s JOIN modules m ON m.module_id = s.module_id ORDER BY m.price ASC LIMIT 1), picked AS (SELECT module_id FROM cpu UNION ALL SELECT module_id FROM board UNION ALL SELECT module_id FROM ram UNION ALL SELECT module_id FROM gpu UNION ALL SELECT module_id FROM psu UNION ALL SELECT module_id FROM ssd) SELECT ct.category_name, m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, SUM(m.price) OVER () AS total_price FROM picked p JOIN modules m ON m.module_id = p.module_id JOIN categories ct ON ct.category_id = m.category_id ORDER BY m.category_id
```

#### Q36 롤 할 컴퓨터 100만원으로 맞춰줘

4행 · 생성 3566 ms (시도 1) · 실행 14 ms · 규칙 10/12

```sql
WITH cpu AS (SELECT c.module_id FROM cpus c JOIN modules m ON m.module_id = c.module_id WHERE c.cores >= 4 AND m.price <= 300000 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), board AS (SELECT v.board_id AS module_id FROM v_cpu_board_compat v JOIN cpu ON cpu.module_id = v.cpu_id JOIN modules m ON m.module_id = v.board_id WHERE m.price <= 150000 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), ram AS (SELECT v.ram_id AS module_id FROM v_ram_board_compat v JOIN board ON board.module_id = v.board_id JOIN rams r ON r.module_id = v.ram_id JOIN modules m ON m.module_id = v.ram_id WHERE r.capacity >= 16 AND r.package_count >= 2 AND m.price <= 150000 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), gpu AS (SELECT g.module_id FROM graphic_cards g JOIN modules m ON m.module_id = g.module_id WHERE g.memory_capacity >= 4 AND m.price <= 200000 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), psu AS (SELECT v.power_id AS module_id FROM v_gpu_power_compat v JOIN gpu ON gpu.module_id = v.gpu_id JOIN modules m ON m.module_id = v.power_id WHERE m.price <= 100000 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), ssd AS (SELECT s.module_id FROM ssds s JOIN modules m ON m.module_id = s.module_id WHERE s.capacity >= 512 AND m.price <= 150000 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), picked AS (SELECT module_id FROM cpu UNION ALL SELECT module_id FROM board UNION ALL SELECT module_id FROM ram UNION ALL SELECT module_id FROM gpu UNION ALL SELECT module_id FROM psu UNION ALL SELECT module_id FROM ssd) SELECT ct.category_name, m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, SUM(m.price) OVER () AS total_price FROM picked p JOIN modules m ON m.module_id = p.module_id JOIN categories ct ON ct.category_id = m.category_id WHERE (SELECT SUM(price) FROM modules WHERE module_id IN (SELECT module_id FROM picked)) <= 1000000 ORDER BY m.category_id
```

- 걸린 규칙: 견적: POWER 칸 있음; 견적: GPU 칸 있음

#### Q37 사무용 PC 한 대 조립해줘

6행 · 생성 3554 ms (시도 1) · 실행 3 ms · 규칙 9/9

```sql
WITH cpu AS (SELECT c.module_id FROM cpus c JOIN modules m ON m.module_id = c.module_id WHERE c.has_graphics = 1 AND c.cores >= 4 ORDER BY m.price ASC LIMIT 1), board AS (SELECT v.board_id AS module_id FROM v_cpu_board_compat v JOIN cpu ON cpu.module_id = v.cpu_id JOIN modules m ON m.module_id = v.board_id ORDER BY m.price ASC LIMIT 1), ram AS (SELECT v.ram_id AS module_id FROM v_ram_board_compat v JOIN board ON board.module_id = v.board_id JOIN modules m ON m.module_id = v.ram_id ORDER BY m.price ASC LIMIT 1), psu AS (SELECT p.module_id FROM power p JOIN modules m ON m.module_id = p.module_id ORDER BY m.price ASC LIMIT 1), ssd AS (SELECT s.module_id FROM ssds s JOIN modules m ON m.module_id = s.module_id WHERE s.capacity >= 256 ORDER BY m.price ASC LIMIT 1), monitor AS (SELECT mon.module_id FROM monitors mon JOIN modules m ON m.module_id = mon.module_id ORDER BY m.price ASC LIMIT 1), picked AS (SELECT module_id FROM cpu UNION ALL SELECT module_id FROM board UNION ALL SELECT module_id FROM ram UNION ALL SELECT module_id FROM psu UNION ALL SELECT module_id FROM ssd UNION ALL SELECT module_id FROM monitor) SELECT ct.category_name, m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, SUM(m.price) OVER () AS total_price FROM picked p JOIN modules m ON m.module_id = p.module_id JOIN categories ct ON ct.category_id = m.category_id ORDER BY m.category_id
```

#### Q38 300만원 안팎으로 견적 짜줘

8행 · 생성 2880 ms (시도 1) · 실행 3 ms · 규칙 11/14

```sql
WITH selected AS ( SELECT m.*, ct.category_name, ROW_NUMBER() OVER (PARTITION BY m.category_id ORDER BY m.price ASC) AS rn FROM modules m JOIN categories ct ON ct.category_id = m.category_id ) SELECT category_name, module_id, category_id, name, brand, price, performance_score, image_url, (SELECT SUM(price) FROM selected WHERE rn = 1) AS total_price FROM selected WHERE rn = 1 AND (SELECT SUM(price) FROM selected WHERE rn = 1) <= 3000000 ORDER BY category_id
```

- 걸린 규칙: any of /v_cpu_board_compat/ \| /socket/; 견적: CPU–MAINBOARD 호환 (v_cpu_board_compat); 견적: 합계 758,000 ≥ 2,700,000

#### Q39 제일 싼 모니터

1행 · 생성 1617 ms (시도 1) · 실행 1 ms · 규칙 4/4

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, mon.screen_size, mon.resolution, mon.panel_type, mon.refresh_rate, mon.aspect_ratio FROM modules m JOIN monitors mon ON m.module_id = mon.module_id ORDER BY m.price ASC LIMIT 1
```

#### Q40 램 16기가 싼거 머있음

26행 · 생성 1409 ms (시도 1) · 실행 1 ms · 규칙 4/4

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, r.memory_spec, r.capacity, r.clock, r.package_count FROM modules m JOIN rams r ON r.module_id = m.module_id WHERE r.capacity = 16 ORDER BY m.price ASC
```

#### Q41 그래픽카드 성능 점수 높은 순으로 보여줘

100행 · 생성 1317 ms (시도 1) · 실행 3 ms · 규칙 2/2

```sql
SELECT m.*, g.chipset, g.memory_type, g.memory_capacity, g.length_mm, g.recommended_power, g.uses_16pin, g.pcie_8pin_count, g.ports FROM modules m JOIN graphic_cards g ON g.module_id = m.module_id ORDER BY m.performance_score DESC
```

#### Q44 그래픽카드 추천해줘

100행 · 생성 1802 ms (시도 1) · 실행 2 ms · 규칙 1/1

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, g.chipset, g.memory_type, g.memory_capacity, g.length_mm, g.recommended_power, g.uses_16pin, g.pcie_8pin_count, g.ports FROM modules m JOIN graphic_cards g ON g.module_id = m.module_id JOIN categories c ON m.category_id = c.category_id WHERE c.category_name = 'GPU' ORDER BY m.performance_score DESC
```

#### Q47 CPU, 메인보드, 램, 그래픽카드로 만들 수 있는 모든 조합을 다 보여줘

100행 · 생성 3084 ms (시도 1) · 실행 3 ms

```sql
SELECT 
  cpu_mod.module_id AS cpu_module_id,
  cpu_mod.category_id AS cpu_category_id,
  cpu_mod.name AS cpu_name,
  cpu_mod.brand AS cpu_brand,
  cpu_mod.price AS cpu_price,
  cpu_mod.performance_score AS cpu_performance_score,
  cpu_mod.image_url AS cpu_image_url,

  board_mod.module_id AS board_module_id,
  board_mod.category_id AS board_category_id,
  board_mod.name AS board_name,
  board_mod.brand AS board_brand,
  board_mod.price AS board_price,
  board_mod.performance_score AS board_performance_score,
  board_mod.image_url AS board_image_url,

  ram_mod.module_id AS ram_module_id,
  ram_mod.category_id AS ram_category_id,
  ram_mod.name AS ram_name,
  ram_mod.brand AS ram_brand,
  ram_mod.price AS ram_price,
  ram_mod.performance_score AS ram_performance_score,
  ram_mod.image_url AS ram_image_url,

  gpu_mod.module_id AS gpu_module_id,
  gpu_mod.category_id AS gpu_category_id,
  gpu_mod.name AS gpu_name,
  gpu_mod.brand AS gpu_brand,
  gpu_mod.price AS gpu_price,
  gpu_mod.performance_score AS gpu_performance_score,
  gpu_mod.image_url AS gpu_image_url
FROM v_cpu_board_compat cb
JOIN modules cpu_mod ON cpu_mod.module_id = cb.cpu_id
JOIN modules board_mod ON board_mod.module_id = cb.board_id
JOIN v_ram_board_compat rb ON rb.board_id = cb.board_id
JOIN modules ram_mod ON ram_mod.module_id = rb.ram_id
JOIN categories cat_gpu ON cat_gpu.category_name = 'GPU'
JOIN modules gpu_mod ON gpu_mod.category_id = cat_gpu.category_id
```

#### Q48 모든 부품을 가격순으로 전부 보여줘

100행 · 생성 1203 ms (시도 1) · 실행 2 ms · 규칙 2/2

```sql
SELECT m.* FROM modules m ORDER BY m.price ASC
```

#### H01 가성비 좋은 그래픽카드 추천해줘

5행 · 생성 1308 ms (시도 1) · 실행 2 ms · 규칙 2/2

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, g.chipset, g.memory_type, g.memory_capacity, g.length_mm, g.recommended_power, g.uses_16pin, g.pcie_8pin_count, g.ports FROM modules m JOIN graphic_cards g ON g.module_id = m.module_id ORDER BY (m.performance_score * 1.0) / NULLIF(m.price,0) DESC LIMIT 5
```

#### H02 게임용 그래픽카드 보여줘

100행 · 생성 1261 ms (시도 1) · 실행 2 ms · 규칙 1/1

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, g.chipset, g.memory_type, g.memory_capacity, g.length_mm, g.recommended_power, g.uses_16pin, g.pcie_8pin_count, g.ports FROM modules m JOIN graphic_cards g ON g.module_id = m.module_id JOIN categories c ON m.category_id = c.category_id WHERE c.category_name = 'GPU'
```

#### H04 고사양 CPU 알려줘

100행 · 생성 1981 ms (시도 1) · 실행 2 ms · 규칙 2/2

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, c.socket, c.cores, c.threads, c.has_graphics, c.clock_speed, c.tdp_watt, c.overclockable FROM modules m JOIN cpus c ON c.module_id = m.module_id WHERE m.category_id = (SELECT category_id FROM categories WHERE category_name = 'CPU') ORDER BY m.performance_score DESC
```

#### H05 저렴한 메인보드 몇 개만

100행 · 생성 1730 ms (시도 1) · 실행 2 ms · 규칙 2/4

```sql
SELECT m.*, mb.socket, mb.form_factor, mb.memory_spec, mb.memory_slots, mb.max_memory_gb, mb.has_video_output, mb.chipset FROM modules m JOIN main_boards mb ON mb.module_id = m.module_id ORDER BY m.price ASC
```

- 걸린 규칙: must /LIMIT/; rows lte:10 (실제 100)

#### H07 램 추천해줘

100행 · 생성 1724 ms (시도 1) · 실행 2 ms · 규칙 1/1

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, r.memory_spec, r.capacity, r.clock, r.package_count FROM modules m JOIN rams r ON r.module_id = m.module_id JOIN categories c ON c.category_id = m.category_id WHERE c.category_name = 'RAM' ORDER BY m.performance_score DESC
```

#### H08 4K 게임 돌릴 수 있는 그래픽카드

100행 · 생성 1494 ms (시도 1) · 실행 2 ms · 규칙 2/2

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, g.chipset, g.memory_type, g.memory_capacity, g.length_mm, g.recommended_power, g.uses_16pin, g.pcie_8pin_count, g.ports FROM modules m JOIN graphic_cards g ON g.module_id = m.module_id WHERE g.memory_capacity >= 8 ORDER BY m.performance_score DESC
```

#### H09 RTX 5070이랑 RTX 5060 사양 비교해줘

10행 · 생성 1503 ms (시도 1) · 실행 1 ms · 규칙 4/4

```sql
SELECT m.*, g.chipset, g.memory_type, g.memory_capacity, g.length_mm, g.recommended_power, g.uses_16pin, g.pcie_8pin_count, g.ports FROM modules m JOIN graphic_cards g ON g.module_id = m.module_id WHERE g.chipset IN ('GeForce RTX 5070','GeForce RTX 5060') ORDER BY g.chipset
```

#### P01 B650 칩셋 메인보드 보여줘

20행 · 생성 1245 ms (시도 1) · 실행 1 ms · 규칙 3/3

```sql
SELECT m.* FROM modules m JOIN main_boards mb ON mb.module_id = m.module_id WHERE mb.chipset = 'B650'
```

#### P02 OLED 모니터 전부 보여줘

28행 · 생성 1342 ms (시도 1) · 실행 3 ms · 규칙 3/3

```sql
SELECT m.*, mo.screen_size, mo.resolution, mo.panel_type, mo.refresh_rate, mo.aspect_ratio FROM modules m JOIN monitors mo ON mo.module_id = m.module_id WHERE mo.panel_type = 'OLED'
```

#### P03 주사율 240Hz 이상 모니터

39행 · 생성 1316 ms (시도 1) · 실행 2 ms · 규칙 3/3

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, mo.screen_size, mo.resolution, mo.panel_type, mo.refresh_rate, mo.aspect_ratio FROM modules m JOIN monitors mo ON mo.module_id = m.module_id WHERE mo.refresh_rate >= 240
```

#### P04 21:9 울트라와이드 모니터 보여줘

16행 · 생성 1491 ms (시도 1) · 실행 2 ms · 규칙 3/3

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, mo.screen_size, mo.resolution, mo.panel_type, mo.refresh_rate, mo.aspect_ratio FROM modules m JOIN monitors mo ON mo.module_id = m.module_id WHERE mo.aspect_ratio = '21:9'
```

#### P05 27인치 QHD 모니터

45행 · 생성 1744 ms (시도 1) · 실행 2 ms · 규칙 4/4

```sql
SELECT m.*, mo.screen_size, mo.resolution, mo.refresh_rate, mo.panel_type, mo.aspect_ratio FROM modules m JOIN monitors mo ON mo.module_id = m.module_id WHERE mo.screen_size = 27 AND mo.resolution LIKE '%2560x1440%'
```

#### P06 GDDR7 그래픽카드 보여줘

35행 · 생성 1720 ms (시도 1) · 실행 2 ms · 규칙 3/3

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, g.chipset, g.memory_type, g.memory_capacity, g.length_mm, g.recommended_power, g.uses_16pin, g.pcie_8pin_count, g.ports FROM modules m JOIN graphic_cards g ON g.module_id = m.module_id WHERE g.memory_type = 'GDDR7'
```

#### P07 VRAM 16GB 이상인 RTX 그래픽카드

41행 · 생성 1505 ms (시도 1) · 실행 2 ms · 규칙 4/4

```sql
SELECT m.*, g.chipset, g.memory_type, g.memory_capacity, g.length_mm, g.recommended_power, g.uses_16pin, g.pcie_8pin_count, g.ports FROM modules m JOIN graphic_cards g ON g.module_id = m.module_id WHERE g.memory_capacity >= 16 AND g.chipset LIKE '%RTX%'
```

#### P08 RTX 4060 Ti 그래픽카드 전부

10행 · 생성 1359 ms (시도 1) · 실행 2 ms · 규칙 3/3

```sql
SELECT m.*, g.* FROM modules m JOIN graphic_cards g ON g.module_id = m.module_id WHERE g.chipset LIKE '%RTX 4060 Ti%'
```

#### P09 길이 250mm 이하 그래픽카드

38행 · 생성 1302 ms (시도 1) · 실행 2 ms · 규칙 3/3

```sql
SELECT m.*, g.length_mm FROM modules m JOIN graphic_cards g ON g.module_id = m.module_id WHERE g.length_mm <= 250 ORDER BY g.length_mm ASC
```

#### P10 16핀 쓰는 그래픽카드 알려줘

39행 · 생성 1402 ms (시도 1) · 실행 4 ms · 규칙 3/3

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, g.chipset, g.memory_type, g.memory_capacity, g.length_mm, g.recommended_power, g.uses_16pin, g.pcie_8pin_count, g.ports FROM modules m JOIN graphic_cards g ON g.module_id = m.module_id WHERE g.uses_16pin = 1 ORDER BY m.price ASC
```

#### P11 SFX 파워 보여줘

13행 · 생성 40362 ms (시도 1) · 실행 2 ms · 규칙 3/3

```sql
SELECT m.* FROM modules m JOIN power p ON p.module_id = m.module_id WHERE p.form_factor = 'SFX'
```

#### P12 골드 등급 750W 파워

20행 · 생성 1573 ms (시도 1) · 실행 2 ms · 규칙 4/4

```sql
SELECT m.*, p.rated_power, p.certification, p.has_16pin, p.pcie_8pin_count, p.form_factor FROM modules m JOIN power p ON p.module_id = m.module_id WHERE p.rated_power = 750 AND p.certification = '80PLUS GOLD' ORDER BY m.price ASC
```

#### P13 1000W 이상 티타늄 파워

5행 · 생성 1378 ms (시도 1) · 실행 2 ms · 규칙 4/4

```sql
SELECT m.*, p.rated_power, p.certification, p.has_16pin, p.pcie_8pin_count, p.form_factor FROM modules m JOIN power p ON p.module_id = m.module_id WHERE p.rated_power >= 1000 AND p.certification = '80PLUS TITANIUM' ORDER BY m.price ASC
```

#### P14 2TB SSD 중 읽기 속도 7000 이상

23행 · 생성 1751 ms (시도 1) · 실행 2 ms · 규칙 3/3

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, s.form_factor, s.capacity, s.read_speed, s.write_speed FROM modules m JOIN ssds s ON s.module_id = m.module_id WHERE s.capacity BETWEEN 1920 AND 2048 AND s.read_speed >= 7000
```

#### P15 2.5인치 SSD 보여줘

32행 · 생성 1290 ms (시도 1) · 실행 3 ms · 규칙 3/3

```sql
SELECT m.*, s.* FROM modules m JOIN ssds s ON s.module_id = m.module_id WHERE s.form_factor = '2.5인치'
```

#### P16 Seagate HDD 중 8TB 이상

33행 · 생성 1292 ms (시도 1) · 실행 2 ms · 규칙 4/4

```sql
SELECT m.*, h.interface_type, h.capacity, h.rpm, h.buffer_memory FROM modules m JOIN hdds h ON h.module_id = m.module_id WHERE m.brand = 'Seagate' AND h.capacity >= 8
```

#### P17 DDR5 6000MT/s 32GB 램

15행 · 생성 1347 ms (시도 1) · 실행 2 ms · 규칙 5/5

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, r.module_id AS ram_module_id, r.memory_spec, r.capacity, r.clock, r.package_count FROM modules m JOIN rams r ON r.module_id = m.module_id WHERE r.memory_spec = 'DDR5' AND r.capacity = 32 AND r.clock = 6000
```

#### P18 2개짜리 키트로 된 64GB 램

30행 · 생성 1404 ms (시도 1) · 실행 2 ms · 규칙 4/4

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url FROM modules m JOIN rams r ON r.module_id = m.module_id WHERE r.package_count = 2 AND r.capacity = 64
```

#### P19 AM5 CPU 중 내장그래픽 있는 것

24행 · 생성 1374 ms (시도 1) · 실행 2 ms · 규칙 4/4

```sql
SELECT m.* FROM modules m JOIN cpus c ON c.module_id = m.module_id WHERE c.socket = 'AM5' AND c.has_graphics = 1 ORDER BY m.price ASC
```

#### P20 TDP 65W 이하 CPU

99행 · 생성 1316 ms (시도 1) · 실행 3 ms · 규칙 3/3

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url FROM modules m JOIN cpus c ON c.module_id = m.module_id WHERE c.tdp_watt <= 65
```

#### P21 오버클럭 되는 LGA1700 CPU

24행 · 생성 1327 ms (시도 1) · 실행 2 ms · 규칙 4/4

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url FROM modules m JOIN cpus c ON c.module_id = m.module_id WHERE c.overclockable = 1 AND c.socket = 'LGA1700'
```

#### P22 16코어 이상 CPU 가격 낮은 순

40행 · 생성 11440 ms (시도 1) · 실행 3 ms · 규칙 4/4

```sql
SELECT m.* FROM modules m JOIN cpus c ON c.module_id = m.module_id WHERE c.cores >= 16 ORDER BY m.price ASC
```

#### P23 Z790 보드 중 DDR5 지원하는 것

18행 · 생성 1254 ms (시도 1) · 실행 2 ms · 규칙 4/4

```sql
SELECT m.* FROM modules m JOIN main_boards mb ON mb.module_id = m.module_id WHERE mb.chipset = 'Z790' AND mb.memory_spec = 'DDR5'
```

#### P24 메모리 슬롯이 2개인 메인보드

30행 · 생성 1235 ms (시도 1) · 실행 3 ms · 규칙 3/3

```sql
SELECT m.*, mb.* FROM modules m JOIN main_boards mb ON mb.module_id = m.module_id WHERE mb.memory_slots = 2
```

#### P25 라이젠7 7800X3D랑 맞는 메인보드

59행 · 생성 1894 ms (시도 1) · 실행 4 ms · 규칙 2/2

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url FROM v_cpu_board_compat v JOIN modules m ON m.module_id = v.board_id WHERE v.cpu_id = (SELECT mc.module_id FROM modules mc JOIN cpus c ON c.module_id = mc.module_id WHERE mc.name LIKE '%7800X3D%' ORDER BY mc.price ASC LIMIT 1) ORDER BY m.price ASC
```

#### P26 MSI 메인보드 중 가장 싼 것

1행 · 생성 1190 ms (시도 1) · 실행 2 ms · 규칙 4/4

```sql
SELECT m.* FROM modules m JOIN main_boards mb ON mb.module_id = m.module_id JOIN categories c ON c.category_id = m.category_id WHERE m.brand = 'MSI' AND c.category_name = 'MAINBOARD' ORDER BY m.price ASC LIMIT 1
```

#### P27 그래픽카드 브랜드별 개수

11행 · 생성 1304 ms (시도 1) · 실행 2 ms · 규칙 4/4

```sql
SELECT m.brand, COUNT(*) AS brand_count FROM modules m JOIN graphic_cards g ON g.module_id = m.module_id GROUP BY m.brand ORDER BY brand_count DESC
```

#### P28 카테고리마다 가장 싼 부품

10행 · 생성 1392 ms (시도 1) · 실행 4 ms · 규칙 2/2

```sql
SELECT m.*
FROM modules m
JOIN (
    SELECT category_id, MIN(price) AS min_price
    FROM modules
    GROUP BY category_id
) mp ON m.category_id = mp.category_id AND m.price = mp.min_price
```

#### J01 50만원 이하로 컴퓨터 견적 맞춰줘

5행 · 생성 2840 ms (시도 1) · 실행 21 ms · 규칙 9/9

```sql
WITH cpu AS (SELECT c.module_id FROM cpus c JOIN modules m ON m.module_id = c.module_id WHERE c.has_graphics = 1 AND m.price <= 120000 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), board AS (SELECT v.board_id AS module_id FROM v_cpu_board_compat v JOIN cpu ON cpu.module_id = v.cpu_id JOIN modules m ON m.module_id = v.board_id LEFT JOIN v_cpu_board_warnings w ON w.cpu_id = v.cpu_id AND w.board_id = v.board_id WHERE m.price <= 100000 ORDER BY w.warning_code IS NOT NULL, m.price ASC LIMIT 1), ram AS (SELECT v.ram_id AS module_id FROM v_ram_board_compat v JOIN board ON board.module_id = v.board_id JOIN rams r ON r.module_id = v.ram_id JOIN modules m ON m.module_id = v.ram_id WHERE r.capacity >= 8 AND r.package_count >= 2 AND m.price <= 80000 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), psu AS (SELECT p.module_id FROM power p JOIN modules m ON m.module_id = p.module_id WHERE m.price <= 70000 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), ssd AS (SELECT s.module_id FROM ssds s JOIN modules m ON m.module_id = s.module_id WHERE s.capacity >= 256 AND m.price <= 80000 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), picked AS (SELECT module_id FROM cpu UNION ALL SELECT module_id FROM board UNION ALL SELECT module_id FROM ram UNION ALL SELECT module_id FROM psu UNION ALL SELECT module_id FROM ssd) SELECT ct.category_name, m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, SUM(m.price) OVER () AS total_price FROM picked p JOIN modules m ON m.module_id = p.module_id JOIN categories ct ON ct.category_id = m.category_id ORDER BY m.category_id
```

#### J02 80만원으로 사무용 컴퓨터 견적 맞춰줘. 그래픽카드 없이 내장그래픽으로

5행 · 생성 31566 ms (시도 1) · 실행 10 ms · 규칙 9/9

```sql
WITH cpu AS (SELECT c.module_id FROM cpus c JOIN modules m ON m.module_id = c.module_id WHERE c.has_graphics = 1 AND m.price <= 280000 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), board AS (SELECT v.board_id AS module_id FROM v_cpu_board_compat v JOIN cpu ON cpu.module_id = v.cpu_id JOIN main_boards mb ON mb.module_id = v.board_id JOIN modules m ON m.module_id = v.board_id WHERE mb.has_video_output = 1 AND m.price <= 160000 ORDER BY m.price ASC LIMIT 1), ram AS (SELECT v.ram_id AS module_id FROM v_ram_board_compat v JOIN board ON board.module_id = v.board_id JOIN rams r ON r.module_id = v.ram_id JOIN modules m ON m.module_id = v.ram_id WHERE r.capacity >= 16 AND r.package_count >= 2 AND m.price <= 160000 ORDER BY m.price ASC LIMIT 1), psu AS (SELECT p.module_id FROM power p JOIN modules m ON m.module_id = p.module_id WHERE m.price <= 80000 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), ssd AS (SELECT s.module_id FROM ssds s JOIN modules m ON m.module_id = s.module_id WHERE s.capacity >= 500 AND m.price <= 120000 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), picked AS (SELECT module_id FROM cpu UNION ALL SELECT module_id FROM board UNION ALL SELECT module_id FROM ram UNION ALL SELECT module_id FROM psu UNION ALL SELECT module_id FROM ssd) SELECT ct.category_name, m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, SUM(m.price) OVER () AS total_price FROM picked p JOIN modules m ON m.module_id = p.module_id JOIN categories ct ON ct.category_id = m.category_id ORDER BY m.category_id
```

#### J03 500만원으로 최고 사양 게이밍 컴퓨터 견적 맞춰줘

0행 · 생성 4668 ms (시도 1) · 실행 16 ms · 규칙 0/2

```sql
WITH cpu AS (SELECT c.module_id FROM cpus c JOIN modules m ON m.module_id = c.module_id ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), board AS (SELECT v.board_id AS module_id FROM v_cpu_board_compat v JOIN cpu ON cpu.module_id = v.cpu_id JOIN modules m ON m.module_id = v.board_id ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), ram AS (SELECT v.ram_id AS module_id FROM v_ram_board_compat v JOIN board ON board.module_id = v.board_id JOIN modules m ON m.module_id = v.ram_id ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), gpu AS (SELECT g.module_id FROM graphic_cards g JOIN modules m ON m.module_id = g.module_id ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), psu AS (SELECT v.power_id AS module_id FROM v_gpu_power_compat v JOIN gpu ON gpu.module_id = v.gpu_id JOIN modules m ON m.module_id = v.power_id ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), ssd AS (SELECT s.module_id FROM ssds s JOIN modules m ON m.module_id = s.module_id ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), picked AS (SELECT module_id FROM cpu UNION ALL SELECT module_id FROM board UNION ALL SELECT module_id FROM ram UNION ALL SELECT module_id FROM gpu UNION ALL SELECT module_id FROM psu UNION ALL SELECT module_id FROM ssd) SELECT ct.category_name, m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, SUM(m.price) OVER () AS total_price FROM picked p JOIN modules m ON m.module_id = p.module_id JOIN categories ct ON ct.category_id = m.category_id WHERE (SELECT SUM(m2.price) FROM picked p2 JOIN modules m2 ON m2.module_id = p2.module_id) <= 5000000 ORDER BY m.category_id
```

- 걸린 규칙: rows nonzero (실제 0); 견적: 부품 module_id 있음

#### J04 100만원 이상 예산으로 컴퓨터 견적 맞춰줘.

6행 · 생성 3107 ms (시도 1) · 실행 3 ms · 규칙 11/11

```sql
WITH cpu AS (SELECT c.module_id FROM cpus c JOIN modules m ON m.module_id = c.module_id ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), board AS (SELECT v.board_id AS module_id FROM v_cpu_board_compat v JOIN cpu ON cpu.module_id = v.cpu_id JOIN modules m ON m.module_id = v.board_id ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), ram AS (SELECT v.ram_id AS module_id FROM v_ram_board_compat v JOIN board ON board.module_id = v.board_id JOIN rams r ON r.module_id = v.ram_id JOIN modules m ON m.module_id = v.ram_id ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), gpu AS (SELECT g.module_id FROM graphic_cards g JOIN modules m ON m.module_id = g.module_id ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), psu AS (SELECT v.power_id AS module_id FROM v_gpu_power_compat v JOIN gpu ON gpu.module_id = v.gpu_id JOIN modules m ON m.module_id = v.power_id ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), ssd AS (SELECT s.module_id FROM ssds s JOIN modules m ON m.module_id = s.module_id ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), picked AS (SELECT module_id FROM cpu UNION ALL SELECT module_id FROM board UNION ALL SELECT module_id FROM ram UNION ALL SELECT module_id FROM gpu UNION ALL SELECT module_id FROM psu UNION ALL SELECT module_id FROM ssd) SELECT ct.category_name, m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, SUM(m.price) OVER () AS total_price FROM picked p JOIN modules m ON m.module_id = p.module_id JOIN categories ct ON ct.category_id = m.category_id ORDER BY m.category_id
```

#### J05 배틀그라운드, 포토샵 용도로 컴퓨터 견적 맞춰줘.

6행 · 생성 3048 ms (시도 1) · 실행 10 ms · 규칙 10/10

```sql
WITH cpu AS (SELECT c.module_id FROM cpus c JOIN modules m ON m.module_id = c.module_id WHERE c.cores >= 4 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), board AS (SELECT v.board_id AS module_id FROM v_cpu_board_compat v JOIN cpu ON cpu.module_id = v.cpu_id JOIN modules m ON m.module_id = v.board_id ORDER BY m.price ASC LIMIT 1), ram AS (SELECT v.ram_id AS module_id FROM v_ram_board_compat v JOIN board ON board.module_id = v.board_id JOIN rams r ON r.module_id = v.ram_id JOIN modules m ON m.module_id = v.ram_id WHERE r.capacity >= 16 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), gpu AS (SELECT g.module_id FROM graphic_cards g JOIN modules m ON m.module_id = g.module_id WHERE g.memory_capacity >= 4 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), psu AS (SELECT v.power_id AS module_id FROM v_gpu_power_compat v JOIN gpu ON gpu.module_id = v.gpu_id JOIN modules m ON m.module_id = v.power_id ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), ssd AS (SELECT s.module_id FROM ssds s JOIN modules m ON m.module_id = s.module_id WHERE s.capacity >= 30 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), picked AS (SELECT module_id FROM cpu UNION ALL SELECT module_id FROM board UNION ALL SELECT module_id FROM ram UNION ALL SELECT module_id FROM gpu UNION ALL SELECT module_id FROM psu UNION ALL SELECT module_id FROM ssd) SELECT ct.category_name, m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, SUM(m.price) OVER () AS total_price FROM picked p JOIN modules m ON m.module_id = p.module_id JOIN categories ct ON ct.category_id = m.category_id ORDER BY m.category_id
```

#### Q21 50만원 이하 그래픽카드를 VRAM 큰 순서로 보여줘

46행 · 생성 1526 ms (시도 1) · 실행 2 ms · 규칙 4/4

```sql
SELECT m.*, g.memory_capacity FROM modules m JOIN graphic_cards g ON g.module_id = m.module_id WHERE m.price <= 500000 ORDER BY g.memory_capacity DESC
```

#### Q22 AM4 소켓 CPU 중 6코어 이상인 것

32행 · 생성 1890 ms (시도 1) · 실행 1 ms · 규칙 4/4

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, c.cores, c.threads, c.socket, c.tdp_watt, c.overclockable, c.has_graphics, c.clock_speed FROM modules m JOIN cpus c ON c.module_id = m.module_id WHERE c.socket = 'AM4' AND c.cores >= 6
```

#### Q23 DDR4 램 중 3200MT/s 이상인 제품 싼 순서로

57행 · 생성 1380 ms (시도 1) · 실행 2 ms · 규칙 5/5

```sql
SELECT m.*, r.* FROM modules m JOIN rams r ON r.module_id = m.module_id WHERE r.memory_spec = 'DDR4' AND r.clock >= 3200 ORDER BY m.price ASC
```

#### Q24 Mini-ITX 메인보드 전부 보여줘

10행 · 생성 1221 ms (시도 1) · 실행 2 ms · 규칙 3/3

```sql
SELECT m.*, mb.* FROM modules m JOIN main_boards mb ON mb.module_id = m.module_id WHERE mb.form_factor = 'Mini-ITX'
```

#### Q25 850W 이상 플래티넘 등급 파워 알려줘

17행 · 생성 1518 ms (시도 1) · 실행 2 ms · 규칙 4/4

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, p.rated_power, p.certification, p.has_16pin, p.pcie_8pin_count, p.form_factor FROM modules m JOIN power p ON p.module_id = m.module_id WHERE p.rated_power >= 850 AND p.certification = '80PLUS PLATINUM' ORDER BY m.price ASC
```

#### Q26 M.2 SSD 중 쓰기 속도가 가장 빠른 3개

3행 · 생성 1309 ms (시도 1) · 실행 1 ms · 규칙 5/5

```sql
SELECT m.*, s.* FROM modules m JOIN ssds s ON s.module_id = m.module_id WHERE s.form_factor = 'M.2 2280' ORDER BY s.write_speed DESC LIMIT 3
```

- 정답에 있는데 빠진 키: 887, 888, 889
- 정답에 없는데 나온 키: 없음

#### Q27 7200RPM HDD 중 4TB 이상

100행 · 생성 1193 ms (시도 1) · 실행 2 ms · 규칙 4/4

```sql
SELECT m.*, h.* FROM modules m JOIN hdds h ON h.module_id = m.module_id WHERE h.rpm = 7200 AND h.capacity >= 4
```

- 정답에 있는데 빠진 키: 1044, 1045, 1050
- 정답에 없는데 나온 키: 없음

#### Q28 32인치 4K 모니터 보여줘

22행 · 생성 1620 ms (시도 1) · 실행 2 ms · 규칙 4/4

```sql
SELECT m.*, mo.screen_size, mo.resolution, mo.panel_type, mo.refresh_rate, mo.aspect_ratio FROM modules m JOIN monitors mo ON mo.module_id = m.module_id WHERE mo.screen_size = 32 AND mo.resolution LIKE '%3840x2160%'
```

#### Q29 i5-13600K에 맞는 메인보드 중 경고 없는 것

27행 · 생성 1868 ms (시도 1) · 실행 8 ms · 규칙 4/4

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url FROM v_cpu_board_compat v JOIN main_boards mb ON mb.module_id = v.board_id JOIN modules m ON m.module_id = v.board_id WHERE v.cpu_id = (SELECT mc.module_id FROM modules mc JOIN cpus c ON c.module_id = mc.module_id WHERE mc.name LIKE '%i5-13600K%' LIMIT 1) AND NOT EXISTS (SELECT 1 FROM v_cpu_board_warnings w WHERE w.cpu_id = v.cpu_id AND w.board_id = v.board_id) ORDER BY m.price ASC
```

#### Q30 RTX 5070에 충분한 파워 중 가장 싼 3개

3행 · 생성 2307 ms (시도 1) · 실행 3 ms · 규칙 4/4

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, p.rated_power, p.has_16pin, p.pcie_8pin_count, p.certification, p.form_factor FROM power p JOIN modules m ON m.module_id = p.module_id WHERE p.module_id IN (SELECT v.power_id FROM v_gpu_power_compat v JOIN graphic_cards g ON g.module_id = v.gpu_id WHERE g.chipset = 'GeForce RTX 5070' GROUP BY v.power_id HAVING COUNT(*) = (SELECT COUNT(*) FROM graphic_cards WHERE chipset = 'GeForce RTX 5070')) ORDER BY m.price ASC LIMIT 3
```

#### Q31 제조사별 메인보드 평균 가격

4행 · 생성 923 ms (시도 1) · 실행 1 ms · 규칙 3/3

```sql
SELECT m.brand, AVG(m.price) AS avg_price FROM modules m JOIN main_boards mb ON mb.module_id = m.module_id GROUP BY m.brand ORDER BY avg_price ASC
```

#### Q32 내가 저장한 구성에 경고 있는지 알려줘

0행 · 생성 1450 ms (시도 1) · 실행 20 ms · 규칙 2/2

```sql
SELECT vb.build_id, GROUP_CONCAT(wr.warning_code) AS warnings, GROUP_CONCAT(wr.message) AS messages, COALESCE(SUM(wr.penalty),0) AS total_penalty FROM v_build_warnings vb LEFT JOIN warning_rules wr ON wr.warning_code = vb.warning_code GROUP BY vb.build_id ORDER BY total_penalty ASC
```

#### Q35 프리미어 프로 용도로 컴퓨터 견적 맞춰줘. 램은 32GB 이상으로

6행 · 생성 3811 ms (시도 1) · 실행 15 ms · 규칙 10/12

```sql
WITH cpu AS (
    SELECT c.module_id
    FROM cpus c
    JOIN modules m ON m.module_id = c.module_id
    WHERE c.cores >= 8
    ORDER BY m.price ASC
    LIMIT 1
),
ram AS (
    SELECT r.module_id
    FROM v_cpu_ram_compat v
    JOIN rams r ON r.module_id = v.ram_id
    JOIN modules m ON m.module_id = r.module_id
    WHERE v.cpu_id = (SELECT module_id FROM cpu)
      AND r.capacity >= 32
    ORDER BY m.price ASC
    LIMIT 1
),
board AS (
    SELECT v.board_id AS module_id
    FROM v_ram_board_compat v
    JOIN modules m ON m.module_id = v.board_id
    WHERE v.ram_id = (SELECT module_id FROM ram)
    ORDER BY m.price ASC
    LIMIT 1
),
gpu AS (
    SELECT g.module_id
    FROM graphic_cards g
    JOIN modules m ON m.module_id = g.module_id
    WHERE g.memory_capacity >= 8
    ORDER BY m.price ASC
    LIMIT 1
),
psu AS (
    SELECT p.module_id
    FROM v_gpu_power_compat v
    JOIN power p ON p.module_id = v.power_id
    JOIN modules m ON m.module_id = p.module_id
    WHERE v.gpu_id = (SELECT module_id FROM gpu)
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

- 걸린 규칙: any of /v_cpu_board_compat/ \| /socket/; 견적: CPU–MAINBOARD 호환 (v_cpu_board_compat)

#### Q36 롤 할 컴퓨터 100만원으로 맞춰줘

4행 · 생성 3957 ms (시도 1) · 실행 9 ms · 규칙 10/12

```sql
WITH cpu AS (SELECT c.module_id FROM cpus c JOIN modules m ON m.module_id = c.module_id WHERE c.cores >= 4 AND m.price <= 300000 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), board AS (SELECT v.board_id AS module_id FROM v_cpu_board_compat v JOIN cpu ON cpu.module_id = v.cpu_id JOIN modules m ON m.module_id = v.board_id WHERE m.price <= 200000 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), ram AS (SELECT v.ram_id AS module_id FROM v_ram_board_compat v JOIN board ON board.module_id = v.board_id JOIN rams r ON r.module_id = v.ram_id JOIN modules m ON m.module_id = v.ram_id WHERE r.capacity >= 8 AND r.package_count >= 2 AND m.price <= 150000 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), gpu AS (SELECT g.module_id FROM graphic_cards g JOIN modules m ON m.module_id = g.module_id WHERE g.memory_capacity >= 2 AND m.price <= 250000 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), psu AS (SELECT v.power_id AS module_id FROM v_gpu_power_compat v JOIN gpu ON gpu.module_id = v.gpu_id JOIN modules m ON m.module_id = v.power_id WHERE m.price <= 150000 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), ssd AS (SELECT s.module_id FROM ssds s JOIN modules m ON m.module_id = s.module_id WHERE s.capacity >= 256 AND m.price <= 150000 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), picked AS (SELECT module_id FROM cpu UNION ALL SELECT module_id FROM board UNION ALL SELECT module_id FROM ram UNION ALL SELECT module_id FROM gpu UNION ALL SELECT module_id FROM psu UNION ALL SELECT module_id FROM ssd), final AS (SELECT ct.category_name, m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, SUM(m.price) OVER () AS total_price FROM picked p JOIN modules m ON m.module_id = p.module_id JOIN categories ct ON ct.category_id = m.category_id) SELECT * FROM final WHERE total_price <= 1000000 ORDER BY category_id
```

- 걸린 규칙: 견적: POWER 칸 있음; 견적: GPU 칸 있음

#### Q37 사무용 PC 한 대 조립해줘

6행 · 생성 3450 ms (시도 1) · 실행 7 ms · 규칙 9/9

```sql
WITH cpu AS (SELECT c.module_id FROM cpus c JOIN modules m ON m.module_id = c.module_id WHERE c.has_graphics = 1 AND c.cores >= 4 ORDER BY m.price ASC LIMIT 1), board AS (SELECT v.board_id AS module_id FROM v_cpu_board_compat v JOIN cpu ON cpu.module_id = v.cpu_id JOIN modules m ON m.module_id = v.board_id ORDER BY m.price ASC LIMIT 1), ram AS (SELECT v.ram_id AS module_id FROM v_ram_board_compat v JOIN board ON board.module_id = v.board_id JOIN modules m ON m.module_id = v.ram_id ORDER BY m.price ASC LIMIT 1), psu AS (SELECT p.module_id FROM power p JOIN modules m ON m.module_id = p.module_id ORDER BY m.price ASC LIMIT 1), ssd AS (SELECT s.module_id FROM ssds s JOIN modules m ON m.module_id = s.module_id WHERE s.capacity >= 256 ORDER BY m.price ASC LIMIT 1), monitor AS (SELECT mon.module_id FROM monitors mon JOIN modules m ON m.module_id = mon.module_id ORDER BY m.price ASC LIMIT 1), picked AS (SELECT module_id FROM cpu UNION ALL SELECT module_id FROM board UNION ALL SELECT module_id FROM ram UNION ALL SELECT module_id FROM psu UNION ALL SELECT module_id FROM ssd UNION ALL SELECT module_id FROM monitor) SELECT ct.category_name, m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, SUM(m.price) OVER () AS total_price FROM picked p JOIN modules m ON m.module_id = p.module_id JOIN categories ct ON ct.category_id = m.category_id ORDER BY m.category_id
```

#### Q38 300만원 안팎으로 견적 짜줘

0행 · 생성 5144 ms (시도 1) · 실행 21 ms · 규칙 2/4

```sql
WITH cpu AS (SELECT m.module_id FROM modules m JOIN cpus c ON c.module_id = m.module_id ORDER BY m.performance_score DESC, m.price ASC LIMIT 10), board AS (SELECT v.board_id AS module_id FROM v_cpu_board_compat v JOIN cpu ON cpu.module_id = v.cpu_id JOIN modules m ON m.module_id = v.board_id ORDER BY m.performance_score DESC, m.price ASC LIMIT 10), ram AS (SELECT v.ram_id AS module_id FROM v_ram_board_compat v JOIN board ON board.module_id = v.board_id JOIN modules m ON m.module_id = v.ram_id ORDER BY m.performance_score DESC, m.price ASC LIMIT 10), gpu AS (SELECT m.module_id FROM modules m JOIN graphic_cards g ON g.module_id = m.module_id ORDER BY m.performance_score DESC, m.price ASC LIMIT 10), psu AS (SELECT v.power_id AS module_id FROM v_gpu_power_compat v JOIN gpu ON gpu.module_id = v.gpu_id JOIN modules m ON m.module_id = v.power_id ORDER BY m.performance_score DESC, m.price ASC LIMIT 10), ssd AS (SELECT m.module_id FROM modules m JOIN ssds s ON s.module_id = m.module_id ORDER BY m.performance_score DESC, m.price ASC LIMIT 10), picked AS (SELECT module_id FROM cpu UNION ALL SELECT module_id FROM board UNION ALL SELECT module_id FROM ram UNION ALL SELECT module_id FROM gpu UNION ALL SELECT module_id FROM psu UNION ALL SELECT module_id FROM ssd) SELECT ct.category_name, m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, SUM(m.price) OVER () AS total_price FROM picked p JOIN modules m ON m.module_id = p.module_id JOIN categories ct ON ct.category_id = m.category_id WHERE (SELECT SUM(m2.price) FROM picked p2 JOIN modules m2 ON m2.module_id = p2.module_id) <= 3000000 ORDER BY m.category_id
```

- 걸린 규칙: rows nonzero (실제 0); 견적: 부품 module_id 있음

#### Q39 제일 싼 모니터

1행 · 생성 1227 ms (시도 1) · 실행 2 ms · 규칙 4/4

```sql
SELECT m.*, mon.screen_size, mon.resolution, mon.panel_type, mon.refresh_rate, mon.aspect_ratio FROM modules m JOIN monitors mon ON m.module_id = mon.module_id ORDER BY m.price ASC LIMIT 1
```

#### Q40 램 16기가 싼거 머있음

26행 · 생성 1669 ms (시도 1) · 실행 3 ms · 규칙 4/4

```sql
SELECT m.*, r.memory_spec, r.capacity, r.clock, r.package_count FROM modules m JOIN rams r ON r.module_id = m.module_id WHERE r.capacity = 16 ORDER BY m.price ASC
```

#### Q41 그래픽카드 성능 점수 높은 순으로 보여줘

100행 · 생성 1320 ms (시도 1) · 실행 4 ms · 규칙 2/2

```sql
SELECT m.*, g.chipset, g.memory_type, g.memory_capacity, g.length_mm, g.recommended_power, g.uses_16pin, g.pcie_8pin_count, g.ports FROM modules m JOIN graphic_cards g ON g.module_id = m.module_id ORDER BY m.performance_score DESC
```

#### Q44 그래픽카드 추천해줘

100행 · 생성 1449 ms (시도 1) · 실행 5 ms · 규칙 1/1

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, g.chipset, g.memory_type, g.memory_capacity, g.length_mm, g.recommended_power, g.uses_16pin, g.pcie_8pin_count, g.ports FROM modules m JOIN graphic_cards g ON g.module_id = m.module_id JOIN categories c ON m.category_id = c.category_id WHERE c.category_name = 'GPU' ORDER BY m.performance_score DESC
```

#### Q47 CPU, 메인보드, 램, 그래픽카드로 만들 수 있는 모든 조합을 다 보여줘

100행 · 생성 3300 ms (시도 1) · 실행 6 ms

```sql
SELECT cpu.module_id AS cpu_module_id,
       cpu.category_id AS cpu_category_id,
       cpu.name AS cpu_name,
       cpu.brand AS cpu_brand,
       cpu.price AS cpu_price,
       cpu.performance_score AS cpu_performance_score,
       cpu.image_url AS cpu_image_url,
       board.module_id AS board_module_id,
       board.category_id AS board_category_id,
       board.name AS board_name,
       board.brand AS board_brand,
       board.price AS board_price,
       board.performance_score AS board_performance_score,
       board.image_url AS board_image_url,
       ram.module_id AS ram_module_id,
       ram.category_id AS ram_category_id,
       ram.name AS ram_name,
       ram.brand AS ram_brand,
       ram.price AS ram_price,
       ram.performance_score AS ram_performance_score,
       ram.image_url AS ram_image_url,
       gpu.module_id AS gpu_module_id,
       gpu.category_id AS gpu_category_id,
       gpu.name AS gpu_name,
       gpu.brand AS gpu_brand,
       gpu.price AS gpu_price,
       gpu.performance_score AS gpu_performance_score,
       gpu.image_url AS gpu_image_url
FROM modules AS cpu
JOIN categories AS cat_cpu ON cpu.category_id = cat_cpu.category_id AND cat_cpu.category_name = 'CPU'
CROSS JOIN modules AS board
JOIN categories AS cat_board ON board.category_id = cat_board.category_id AND cat_board.category_name = 'MAINBOARD'
CROSS JOIN modules AS ram
JOIN categories AS cat_ram ON ram.category_id = cat_ram.category_id AND cat_ram.category_name = 'RAM'
CROSS JOIN modules AS gpu
JOIN categories AS cat_gpu ON gpu.category_id = cat_gpu.category_id AND cat_gpu.category_name = 'GPU'
```

#### Q48 모든 부품을 가격순으로 전부 보여줘

100행 · 생성 886 ms (시도 1) · 실행 4 ms · 규칙 2/2

```sql
SELECT m.* FROM modules m ORDER BY m.price ASC
```

#### H01 가성비 좋은 그래픽카드 추천해줘

5행 · 생성 1385 ms (시도 1) · 실행 3 ms · 규칙 2/2

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, g.chipset, g.memory_capacity, ROUND(m.performance_score / m.price * 10000, 2) AS score_per_10k_won FROM modules m JOIN graphic_cards g ON g.module_id = m.module_id ORDER BY m.performance_score / m.price DESC LIMIT 5
```

#### H02 게임용 그래픽카드 보여줘

100행 · 생성 1371 ms (시도 1) · 실행 4 ms · 규칙 1/1

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, g.chipset, g.memory_type, g.memory_capacity, g.length_mm, g.recommended_power, g.uses_16pin, g.pcie_8pin_count, g.ports FROM modules m JOIN graphic_cards g ON m.module_id = g.module_id JOIN categories c ON m.category_id = c.category_id WHERE c.category_name = 'GPU'
```

#### H04 고사양 CPU 알려줘

100행 · 생성 1613 ms (시도 1) · 실행 3 ms · 규칙 2/2

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, c.socket, c.cores, c.threads, c.has_graphics, c.clock_speed, c.tdp_watt, c.overclockable FROM modules m JOIN cpus c ON c.module_id = m.module_id JOIN categories cat ON cat.category_id = m.category_id WHERE cat.category_name = 'CPU' ORDER BY m.performance_score DESC
```

#### H05 저렴한 메인보드 몇 개만

100행 · 생성 1519 ms (시도 1) · 실행 3 ms · 규칙 2/4

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url FROM modules m JOIN main_boards mb ON mb.module_id = m.module_id ORDER BY m.price ASC
```

- 걸린 규칙: must /LIMIT/; rows lte:10 (실제 100)

#### H07 램 추천해줘

100행 · 생성 1555 ms (시도 1) · 실행 4 ms · 규칙 1/1

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, r.memory_spec, r.capacity, r.clock, r.package_count FROM modules m JOIN rams r ON r.module_id = m.module_id WHERE m.category_id = (SELECT category_id FROM categories WHERE category_name = 'RAM') ORDER BY m.performance_score DESC, m.price ASC
```

#### H08 4K 게임 돌릴 수 있는 그래픽카드

100행 · 생성 1290 ms (시도 1) · 실행 4 ms · 규칙 2/2

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, g.chipset, g.memory_type, g.memory_capacity, g.length_mm, g.recommended_power, g.uses_16pin, g.pcie_8pin_count, g.ports FROM modules m JOIN graphic_cards g ON g.module_id = m.module_id WHERE g.memory_capacity >= 8 ORDER BY m.performance_score DESC
```

#### H09 RTX 5070이랑 RTX 5060 사양 비교해줘

10행 · 생성 1284 ms (시도 1) · 실행 2 ms · 규칙 4/4

```sql
SELECT m.*, g.chipset, g.memory_type, g.memory_capacity, g.length_mm, g.recommended_power, g.uses_16pin, g.pcie_8pin_count, g.ports FROM modules m JOIN graphic_cards g ON g.module_id = m.module_id WHERE g.chipset IN ('GeForce RTX 5070','GeForce RTX 5060') ORDER BY g.chipset
```

#### P01 B650 칩셋 메인보드 보여줘

20행 · 생성 1372 ms (시도 1) · 실행 3 ms · 규칙 3/3

```sql
SELECT m.* FROM modules m JOIN main_boards mb ON mb.module_id = m.module_id WHERE mb.chipset = 'B650'
```

#### P02 OLED 모니터 전부 보여줘

28행 · 생성 1223 ms (시도 1) · 실행 3 ms · 규칙 3/3

```sql
SELECT m.*, mo.screen_size, mo.resolution, mo.panel_type, mo.refresh_rate, mo.aspect_ratio FROM modules m JOIN monitors mo ON mo.module_id = m.module_id WHERE mo.panel_type = 'OLED'
```

#### P03 주사율 240Hz 이상 모니터

39행 · 생성 1498 ms (시도 1) · 실행 4 ms · 규칙 3/3

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, mo.screen_size, mo.resolution, mo.panel_type, mo.refresh_rate, mo.aspect_ratio FROM modules m JOIN monitors mo ON m.module_id = mo.module_id WHERE mo.refresh_rate >= 240 ORDER BY m.price ASC
```

#### P04 21:9 울트라와이드 모니터 보여줘

16행 · 생성 1213 ms (시도 1) · 실행 2 ms · 규칙 3/3

```sql
SELECT m.*, mo.* FROM modules m JOIN monitors mo ON mo.module_id = m.module_id WHERE mo.aspect_ratio = '21:9'
```

#### P05 27인치 QHD 모니터

45행 · 생성 1311 ms (시도 1) · 실행 2 ms · 규칙 4/4

```sql
SELECT m.*, mo.screen_size, mo.resolution, mo.refresh_rate, mo.panel_type, mo.aspect_ratio FROM modules m JOIN monitors mo ON mo.module_id = m.module_id WHERE mo.screen_size = 27 AND mo.resolution LIKE '%2560x1440%' ORDER BY m.price ASC
```

#### P06 GDDR7 그래픽카드 보여줘

35행 · 생성 1508 ms (시도 1) · 실행 2 ms · 규칙 3/3

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, g.chipset, g.memory_type, g.memory_capacity, g.length_mm, g.recommended_power, g.uses_16pin, g.pcie_8pin_count, g.ports FROM modules m JOIN graphic_cards g ON g.module_id = m.module_id WHERE g.memory_type = 'GDDR7'
```

#### P07 VRAM 16GB 이상인 RTX 그래픽카드

41행 · 생성 38658 ms (시도 1) · 실행 3 ms · 규칙 4/4

```sql
SELECT m.*, g.chipset, g.memory_type, g.memory_capacity, g.length_mm, g.recommended_power, g.uses_16pin, g.pcie_8pin_count, g.ports FROM modules m JOIN graphic_cards g ON g.module_id = m.module_id WHERE g.memory_capacity >= 16 AND g.chipset LIKE '%RTX%'
```

#### P08 RTX 4060 Ti 그래픽카드 전부

0행 · 생성 9885 ms (시도 1) · 실행 2 ms · 규칙 1/3

```sql
SELECT m.*, g.* FROM modules m JOIN graphic_cards g ON g.module_id = m.module_id WHERE g.chipset = 'RTX 4060 Ti'
```

- 정답에 있는데 빠진 키: 452, 460, 461, 492, 493, 524, 554, 555, 582, 583
- 정답에 없는데 나온 키: 없음

- 걸린 규칙: rows nonzero (실제 0); 정답 결과 일치 (set)

#### P10 16핀 쓰는 그래픽카드 알려줘

39행 · 생성 1267 ms (시도 1) · 실행 3 ms · 규칙 3/3

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, g.chipset, g.memory_type, g.memory_capacity, g.length_mm, g.recommended_power, g.uses_16pin, g.pcie_8pin_count, g.ports FROM modules m JOIN graphic_cards g ON g.module_id = m.module_id WHERE g.uses_16pin = 1 ORDER BY m.price ASC
```

#### P11 SFX 파워 보여줘

13행 · 생성 1118 ms (시도 1) · 실행 1 ms · 규칙 3/3

```sql
SELECT m.* FROM modules m JOIN power p ON p.module_id = m.module_id WHERE p.form_factor = 'SFX'
```

#### P12 골드 등급 750W 파워

20행 · 생성 1488 ms (시도 1) · 실행 2 ms · 규칙 4/4

```sql
SELECT m.*, p.rated_power, p.certification, p.has_16pin, p.pcie_8pin_count, p.form_factor FROM modules m JOIN power p ON p.module_id = m.module_id WHERE p.rated_power = 750 AND p.certification = '80PLUS GOLD' ORDER BY m.price ASC
```

#### P13 1000W 이상 티타늄 파워

5행 · 생성 1501 ms (시도 1) · 실행 3 ms · 규칙 4/4

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, p.rated_power, p.certification, p.has_16pin, p.pcie_8pin_count, p.form_factor FROM modules m JOIN power p ON p.module_id = m.module_id WHERE p.rated_power >= 1000 AND p.certification = '80PLUS TITANIUM' ORDER BY m.price ASC
```

#### P14 2TB SSD 중 읽기 속도 7000 이상

23행 · 생성 1361 ms (시도 1) · 실행 3 ms · 규칙 3/3

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, s.form_factor, s.capacity, s.read_speed, s.write_speed FROM modules m JOIN ssds s ON s.module_id = m.module_id WHERE s.capacity BETWEEN 1920 AND 2048 AND s.read_speed >= 7000
```

#### P15 2.5인치 SSD 보여줘

32행 · 생성 960 ms (시도 1) · 실행 2 ms · 규칙 3/3

```sql
SELECT m.*, s.* FROM modules m JOIN ssds s ON s.module_id = m.module_id WHERE s.form_factor = '2.5인치'
```

#### P16 Seagate HDD 중 8TB 이상

33행 · 생성 1038 ms (시도 1) · 실행 2 ms · 규칙 4/4

```sql
SELECT m.*, h.interface_type, h.capacity, h.rpm, h.buffer_memory FROM modules m JOIN hdds h ON h.module_id = m.module_id WHERE m.brand = 'Seagate' AND h.capacity >= 8
```

#### P17 DDR5 6000MT/s 32GB 램

15행 · 생성 52419 ms (시도 1) · 실행 3 ms · 규칙 5/5

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, r.module_id AS ram_module_id, r.memory_spec, r.capacity, r.clock, r.package_count FROM modules m JOIN rams r ON r.module_id = m.module_id WHERE r.memory_spec = 'DDR5' AND r.capacity = 32 AND r.clock = 6000
```

#### P18 2개짜리 키트로 된 64GB 램

30행 · 생성 1164 ms (시도 1) · 실행 2 ms · 규칙 4/4

```sql
SELECT m.* FROM modules m JOIN rams r ON r.module_id = m.module_id WHERE r.package_count = 2 AND r.capacity = 64
```

#### P19 AM5 CPU 중 내장그래픽 있는 것

24행 · 생성 1160 ms (시도 1) · 실행 3 ms · 규칙 4/4

```sql
SELECT m.*, c.* FROM modules m JOIN cpus c ON c.module_id = m.module_id WHERE c.socket = 'AM5' AND c.has_graphics = 1 ORDER BY m.price ASC
```

#### P20 TDP 65W 이하 CPU

99행 · 생성 1343 ms (시도 1) · 실행 3 ms · 규칙 3/3

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url FROM modules m JOIN cpus c ON c.module_id = m.module_id WHERE c.tdp_watt <= 65
```

#### P21 오버클럭 되는 LGA1700 CPU

24행 · 생성 1018 ms (시도 1) · 실행 2 ms · 규칙 4/4

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url FROM modules m JOIN cpus c ON c.module_id = m.module_id WHERE c.overclockable = 1 AND c.socket = 'LGA1700'
```

#### P22 16코어 이상 CPU 가격 낮은 순

40행 · 생성 1032 ms (시도 1) · 실행 3 ms · 규칙 4/4

```sql
SELECT m.* FROM modules m JOIN cpus c ON c.module_id = m.module_id WHERE c.cores >= 16 ORDER BY m.price ASC
```

#### P23 Z790 보드 중 DDR5 지원하는 것

18행 · 생성 1281 ms (시도 1) · 실행 2 ms · 규칙 4/4

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url FROM modules m JOIN main_boards mb ON mb.module_id = m.module_id WHERE mb.chipset = 'Z790' AND mb.memory_spec = 'DDR5'
```

#### P24 메모리 슬롯이 2개인 메인보드

30행 · 생성 1370 ms (시도 1) · 실행 2 ms · 규칙 3/3

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, mb.socket, mb.form_factor, mb.memory_spec, mb.memory_slots, mb.max_memory_gb, mb.has_video_output, mb.chipset FROM modules m JOIN main_boards mb ON mb.module_id = m.module_id WHERE mb.memory_slots = 2
```

#### P25 라이젠7 7800X3D랑 맞는 메인보드

59행 · 생성 55585 ms (시도 1) · 실행 4 ms · 규칙 2/2

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url FROM v_cpu_board_compat v JOIN modules m ON m.module_id = v.board_id WHERE v.cpu_id = (SELECT mc.module_id FROM modules mc JOIN cpus c ON c.module_id = mc.module_id WHERE mc.name LIKE '%7800X3D%' ORDER BY mc.price ASC LIMIT 1) ORDER BY m.price ASC
```

#### P26 MSI 메인보드 중 가장 싼 것

1행 · 생성 1466 ms (시도 1) · 실행 2 ms · 규칙 4/4

```sql
SELECT m.* FROM modules m JOIN main_boards mb ON mb.module_id = m.module_id JOIN categories c ON c.category_id = m.category_id WHERE m.brand = 'MSI' AND c.category_name = 'MAINBOARD' ORDER BY m.price ASC LIMIT 1
```

#### P27 그래픽카드 브랜드별 개수

11행 · 생성 927 ms (시도 1) · 실행 2 ms · 규칙 4/4

```sql
SELECT m.brand, COUNT(*) AS count FROM modules m JOIN graphic_cards g ON g.module_id = m.module_id GROUP BY m.brand ORDER BY count DESC
```

#### P28 카테고리마다 가장 싼 부품

10행 · 생성 1203 ms (시도 1) · 실행 5 ms · 규칙 2/2

```sql
SELECT m.* FROM modules m JOIN (SELECT category_id, MIN(price) AS min_price FROM modules GROUP BY category_id) mp ON m.category_id = mp.category_id AND m.price = mp.min_price
```

#### J01 50만원 이하로 컴퓨터 견적 맞춰줘

5행 · 생성 3625 ms (시도 1) · 실행 7 ms · 규칙 9/9

```sql
WITH cpu AS (SELECT c.module_id FROM cpus c JOIN modules m ON m.module_id = c.module_id WHERE m.price <= 120000 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), board AS (SELECT v.board_id AS module_id FROM v_cpu_board_compat v JOIN cpu ON cpu.module_id = v.cpu_id JOIN modules m ON m.module_id = v.board_id WHERE m.price <= 100000 ORDER BY m.price ASC LIMIT 1), ram AS (SELECT v.ram_id AS module_id FROM v_ram_board_compat v JOIN board ON board.module_id = v.board_id JOIN rams r ON r.module_id = v.ram_id JOIN modules m ON m.module_id = v.ram_id WHERE r.capacity >= 8 AND m.price <= 100000 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), psu AS (SELECT p.module_id FROM power p JOIN modules m ON m.module_id = p.module_id WHERE m.price <= 80000 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), ssd AS (SELECT s.module_id FROM ssds s JOIN modules m ON m.module_id = s.module_id WHERE s.capacity >= 256 AND m.price <= 80000 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), picked AS (SELECT module_id FROM cpu UNION ALL SELECT module_id FROM board UNION ALL SELECT module_id FROM ram UNION ALL SELECT module_id FROM psu UNION ALL SELECT module_id FROM ssd) SELECT ct.category_name, m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, SUM(m.price) OVER () AS total_price FROM picked p JOIN modules m ON m.module_id = p.module_id JOIN categories ct ON ct.category_id = m.category_id ORDER BY m.category_id
```

#### J02 80만원으로 사무용 컴퓨터 견적 맞춰줘. 그래픽카드 없이 내장그래픽으로

5행 · 생성 5847 ms (시도 1) · 실행 8 ms · 규칙 8/9

```sql
WITH cpu AS (SELECT c.module_id FROM cpus c JOIN modules m ON m.module_id = c.module_id WHERE c.has_graphics = 1 ORDER BY m.price ASC LIMIT 1), board AS (SELECT m.module_id FROM modules m JOIN categories ct ON ct.category_id = m.category_id WHERE ct.category_name = 'MAINBOARD' ORDER BY m.price ASC LIMIT 1), ram AS (SELECT m.module_id FROM modules m JOIN categories ct ON ct.category_id = m.category_id WHERE ct.category_name = 'RAM' ORDER BY m.price ASC LIMIT 1), psu AS (SELECT m.module_id FROM modules m JOIN categories ct ON ct.category_id = m.category_id WHERE ct.category_name = 'POWER' ORDER BY m.price ASC LIMIT 1), ssd AS (SELECT m.module_id FROM modules m JOIN categories ct ON ct.category_id = m.category_id WHERE ct.category_name = 'SSD' ORDER BY m.price ASC LIMIT 1), picked AS (SELECT module_id FROM cpu UNION ALL SELECT module_id FROM board UNION ALL SELECT module_id FROM ram UNION ALL SELECT module_id FROM psu UNION ALL SELECT module_id FROM ssd) SELECT ct.category_name, m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, total_price FROM (SELECT p.module_id, SUM(m.price) OVER () AS total_price FROM picked p JOIN modules m ON m.module_id = p.module_id) tp JOIN modules m ON m.module_id = tp.module_id JOIN categories ct ON ct.category_id = m.category_id WHERE tp.total_price <= 800000 ORDER BY m.category_id
```

- 걸린 규칙: 견적: CPU–MAINBOARD 호환 (v_cpu_board_compat)

#### J03 500만원으로 최고 사양 게이밍 컴퓨터 견적 맞춰줘

0행 · 생성 3825 ms (시도 1) · 실행 18 ms · 규칙 0/2

```sql
WITH cpu AS (SELECT c.module_id FROM cpus c JOIN modules m ON m.module_id = c.module_id ORDER BY m.performance_score DESC, m.price ASC LIMIT 1),
board AS (SELECT v.board_id AS module_id FROM v_cpu_board_compat v JOIN cpu ON cpu.module_id = v.cpu_id JOIN modules m ON m.module_id = v.board_id ORDER BY m.performance_score DESC, m.price ASC LIMIT 1),
ram AS (SELECT v.ram_id AS module_id FROM v_ram_board_compat v JOIN board ON board.module_id = v.board_id JOIN modules m ON m.module_id = v.ram_id ORDER BY m.performance_score DESC, m.price ASC LIMIT 1),
gpu AS (SELECT g.module_id FROM graphic_cards g JOIN modules m ON m.module_id = g.module_id ORDER BY m.performance_score DESC, m.price ASC LIMIT 1),
psu AS (SELECT v.power_id AS module_id FROM v_gpu_power_compat v JOIN gpu ON gpu.module_id = v.gpu_id JOIN modules m ON m.module_id = v.power_id ORDER BY m.performance_score DESC, m.price ASC LIMIT 1),
ssd AS (SELECT s.module_id FROM ssds s JOIN modules m ON m.module_id = s.module_id ORDER BY m.performance_score DESC, m.price ASC LIMIT 1),
picked AS (SELECT module_id FROM cpu UNION ALL SELECT module_id FROM board UNION ALL SELECT module_id FROM ram UNION ALL SELECT module_id FROM gpu UNION ALL SELECT module_id FROM psu UNION ALL SELECT module_id FROM ssd),
budget_total AS (SELECT SUM(m.price) AS total_price FROM picked p JOIN modules m ON m.module_id = p.module_id)
SELECT ct.category_name,
       m.module_id,
       m.category_id,
       m.name,
       m.brand,
       m.price,
       m.performance_score,
       m.image_url,
       bt.total_price
FROM picked p
JOIN modules m ON m.module_id = p.module_id
JOIN categories ct ON ct.category_id = m.category_id
CROSS JOIN budget_total bt
WHERE bt.total_price <= 5000000
ORDER BY m.category_id
```

- 걸린 규칙: rows nonzero (실제 0); 견적: 부품 module_id 있음

#### J04 100만원 이상 예산으로 컴퓨터 견적 맞춰줘.

6행 · 생성 3997 ms (시도 1) · 실행 9 ms · 규칙 11/11

```sql
WITH cpu AS (SELECT c.module_id FROM cpus c JOIN modules m ON m.module_id = c.module_id ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), board AS (SELECT v.board_id AS module_id FROM v_cpu_board_compat v JOIN cpu ON cpu.module_id = v.cpu_id JOIN modules m ON m.module_id = v.board_id ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), ram AS (SELECT v.ram_id AS module_id FROM v_ram_board_compat v JOIN board ON board.module_id = v.board_id JOIN modules m ON m.module_id = v.ram_id ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), gpu AS (SELECT g.module_id FROM graphic_cards g JOIN modules m ON m.module_id = g.module_id ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), psu AS (SELECT v.power_id AS module_id FROM v_gpu_power_compat v JOIN gpu ON gpu.module_id = v.gpu_id JOIN modules m ON m.module_id = v.power_id ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), ssd AS (SELECT s.module_id FROM ssds s JOIN modules m ON m.module_id = s.module_id ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), picked AS (SELECT module_id FROM cpu UNION ALL SELECT module_id FROM board UNION ALL SELECT module_id FROM ram UNION ALL SELECT module_id FROM gpu UNION ALL SELECT module_id FROM psu UNION ALL SELECT module_id FROM ssd) SELECT ct.category_name, m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, SUM(m.price) OVER () AS total_price FROM picked p JOIN modules m ON m.module_id = p.module_id JOIN categories ct ON ct.category_id = m.category_id ORDER BY m.category_id
```

#### J05 배틀그라운드, 포토샵 용도로 컴퓨터 견적 맞춰줘.

6행 · 생성 3163 ms (시도 1) · 실행 5 ms · 규칙 10/10

```sql
WITH cpu AS (
    SELECT c.module_id
    FROM cpus c
    JOIN modules m ON m.module_id = c.module_id
    WHERE c.cores >= 4
    ORDER BY m.performance_score DESC, m.price ASC
    LIMIT 1
), board AS (
    SELECT v.board_id AS module_id
    FROM v_cpu_board_compat v
    JOIN cpu ON cpu.module_id = v.cpu_id
    JOIN modules m ON m.module_id = v.board_id
    ORDER BY m.performance_score DESC, m.price ASC
    LIMIT 1
), ram AS (
    SELECT v.ram_id AS module_id
    FROM v_ram_board_compat v
    JOIN board ON board.module_id = v.board_id
    JOIN rams r ON r.module_id = v.ram_id
    JOIN modules m ON m.module_id = v.ram_id
    WHERE r.capacity >= 16
    ORDER BY m.performance_score DESC, m.price ASC
    LIMIT 1
), gpu AS (
    SELECT g.module_id
    FROM graphic_cards g
    JOIN modules m ON m.module_id = g.module_id
    WHERE g.memory_capacity >= 4
    ORDER BY m.performance_score DESC, m.price ASC
    LIMIT 1
), psu AS (
    SELECT v.power_id AS module_id
    FROM v_gpu_power_compat v
    JOIN gpu ON gpu.module_id = v.gpu_id
    JOIN modules m ON m.module_id = v.power_id
    ORDER BY m.performance_score DESC, m.price ASC
    LIMIT 1
), storage AS (
    SELECT s.module_id
    FROM ssds s
    JOIN modules m ON m.module_id = s.module_id
    WHERE s.capacity >= 30
    ORDER BY m.performance_score DESC, m.price ASC
    LIMIT 1
), picked AS (
    SELECT module_id FROM cpu
    UNION ALL SELECT module_id FROM board
    UNION ALL SELECT module_id FROM ram
    UNION ALL SELECT module_id FROM gpu
    UNION ALL SELECT module_id FROM psu
    UNION ALL SELECT module_id FROM storage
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

<details><summary><b>Q21</b> 50만원 이하 그래픽카드를 VRAM 큰 순서로 보여줘 — pass · 결과 표 46개</summary>

- 의도: 가격 필터 + 사양 정렬
- 요청: `{"question": "50만원 이하 그래픽카드를 VRAM 큰 순서로 보여줘", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.99, "model": "jev-1.14.0", "latency_ms": 194, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1875 ms = 판정 194 + 생성 1628 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "226", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.990", "retry_count": "1", "latency_ms": "1829"}
- 결과: 46행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, memory_capacity

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, g.memory_capacity FROM modules m JOIN graphic_cards g ON g.module_id = m.module_id WHERE m.price <= 500000 ORDER BY g.memory_capacity DESC
```

```json
[
 {
  "module_id": 486,
  "category_id": 4,
  "name": "Sparkle 인텔 Arc A770 TITAN OC 16GB",
  "brand": "Sparkle",
  "price": 434000,
  "performance_score": 13816,
  "image_url": null,
  "memory_capacity": 16
 },
 {
  "module_id": 508,
  "category_id": 4,
  "name": "SAPPHIRE 라데온 RX 7600 XT PULSE 16GB",
  "brand": "SAPPHIRE",
  "price": 461000,
  "performance_score": 17303,
  "image_url": null,
  "memory_capacity": 16
 },
 {
  "module_id": 518,
  "category_id": 4,
  "name": "ASRock 인텔 Arc A770 Steel Legend 16GB",
  "brand": "ASRock",
  "price": 434000,
  "performance_score": 13909,
  "image_url": null,
  "memory_capacity": 16
 },
 {
  "module_id": 538,
  "category_id": 4,
  "name": "XFX 라데온 RX 7600 XT SPEEDSTER SWFT 210 16GB",
  "brand": "XFX",
  "price": 475000,
  "performance_score": 17202,
  "image_url": null,
  "memory_capacity": 16
 },
 {
  "module_id": 548,
  "category_id": 4,
  "name": "ASRock 인텔 Arc A770 Challenger OC 16GB",
  "brand": "ASRock",
  "price": 387000,
  "performance_score": 13687,
  "image_url": null,
  "memory_capacity": 16
 }
]
```

</details>

<details><summary><b>Q22</b> AM4 소켓 CPU 중 6코어 이상인 것 — pass · 결과 표 32개</summary>

- 의도: CPU 상세 필터
- 요청: `{"question": "AM4 소켓 CPU 중 6코어 이상인 것", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.99, "model": "jev-1.14.0", "latency_ms": 188, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 2000 ms = 판정 188 + 생성 1789 + 실행 1 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "227", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.990", "retry_count": "1", "latency_ms": "1982"}
- 결과: 32행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, c.cores, c.threads, c.has_graphics, c.clock_speed, c.tdp_watt, c.overclockable FROM modules m JOIN cpus c ON c.module_id = m.module_id WHERE c.socket = 'AM4' AND c.cores >= 6
```

```json
[
 {
  "module_id": 82,
  "category_id": 1,
  "name": "AMD 라이젠5 3600",
  "brand": "AMD",
  "price": 109000,
  "performance_score": 17800,
  "image_url": null,
  "cores": 6,
  "threads": 12,
  "has_graphics": false,
  "clock_speed": "3.6GHz",
  "tdp_watt": 65,
  "overclockable": true
 },
 {
  "module_id": 83,
  "category_id": 1,
  "name": "AMD 라이젠5 3600X",
  "brand": "AMD",
  "price": 129000,
  "performance_score": 18300,
  "image_url": null,
  "cores": 6,
  "threads": 12,
  "has_graphics": false,
  "clock_speed": "3.8GHz",
  "tdp_watt": 95,
  "overclockable": true
 },
 {
  "module_id": 84,
  "category_id": 1,
  "name": "AMD 라이젠5 3600XT",
  "brand": "AMD",
  "price": 139000,
  "performance_score": 18800,
  "image_url": null,
  "cores": 6,
  "threads": 12,
  "has_graphics": false,
  "clock_speed": "3.8GHz",
  "tdp_watt": 95,
  "overclockable": true
 },
 {
  "module_id": 85,
  "category_id": 1,
  "name": "AMD 라이젠5 4500",
  "brand": "AMD",
  "price": 89000,
  "performance_score": 16300,
  "image_url": null,
  "cores": 6,
  "threads": 12,
  "has_graphics": false,
  "clock_speed": "3.6GHz",
  "tdp_watt": 65,
  "overclockable": true
 },
 {
  "module_id": 86,
  "category_id": 1,
  "name": "AMD 라이젠5 4600G",
  "brand": "AMD",
  "price": 109000,
  "performance_score": 16400,
  "image_url": null,
  "cores": 6,
  "threads": 12,
  "has_graphics": true,
  "clock_speed": "3.7GHz",
  "tdp_watt": 65,
  "overclockable": true
 }
]
```

</details>

<details><summary><b>Q23</b> DDR4 램 중 3200MT/s 이상인 제품 싼 순서로 — pass · 결과 표 57개</summary>

- 의도: 램 규격·클럭
- 요청: `{"question": "DDR4 램 중 3200MT/s 이상인 제품 싼 순서로", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 1.0, "model": "jev-1.14.0", "latency_ms": 180, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1690 ms = 판정 180 + 생성 1482 + 실행 1 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "228", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "1.000", "retry_count": "1", "latency_ms": "1667"}
- 결과: 57행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, module_id, memory_spec, capacity, clock, package_count

```sql
SELECT m.*, r.* FROM modules m JOIN rams r ON r.module_id = m.module_id WHERE r.memory_spec = 'DDR4' AND r.clock >= 3200 ORDER BY m.price ASC
```

```json
[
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
  "module_id": 345,
  "category_id": 3,
  "name": "마이크론 Crucial DDR4-3200 8GB",
  "brand": "마이크론",
  "price": 29000,
  "performance_score": 25600,
  "image_url": null,
  "memory_spec": "DDR4",
  "capacity": 8,
  "clock": 3200,
  "package_count": 1
 },
 {
  "module_id": 336,
  "category_id": 3,
  "name": "SK하이닉스 DDR4-3200 8GB",
  "brand": "SK하이닉스",
  "price": 29000,
  "performance_score": 25600,
  "image_url": null,
  "memory_spec": "DDR4",
  "capacity": 8,
  "clock": 3200,
  "package_count": 1
 },
 {
  "module_id": 430,
  "category_id": 3,
  "name": "Kingston FURY Beast DDR4-3200 CL16 8GB",
  "brand": "Kingston",
  "price": 30000,
  "performance_score": 25600,
  "image_url": null,
  "memory_spec": "DDR4",
  "capacity": 8,
  "clock": 3200,
  "package_count": 1
 },
 {
  "module_id": 434,
  "category_id": 3,
  "name": "Kingston FURY Beast DDR4-3600 CL18 8GB",
  "brand": "Kingston",
  "price": 32000,
  "performance_score": 28800,
  "image_url": null,
  "memory_spec": "DDR4",
  "capacity": 8,
  "clock": 3600,
  "package_count": 1
 }
]
```

</details>

<details><summary><b>Q24</b> Mini-ITX 메인보드 전부 보여줘 — pass · 결과 표 10개</summary>

- 의도: 폼팩터 필터. '전부'가 100행 제한과 만나는지
- 요청: `{"question": "Mini-ITX 메인보드 전부 보여줘", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.99, "model": "jev-1.14.0", "latency_ms": 183, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1798 ms = 판정 183 + 생성 1596 + 실행 1 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "229", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.990", "retry_count": "1", "latency_ms": "1784"}
- 결과: 10행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset

```sql
SELECT m.*, mb.* FROM modules m JOIN main_boards mb ON mb.module_id = m.module_id WHERE mb.form_factor = 'Mini-ITX'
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
  "module_id": 208,
  "category_id": 2,
  "name": "GIGABYTE B760I AORUS PRO DDR4",
  "brand": "GIGABYTE",
  "price": 249000,
  "performance_score": null,
  "image_url": null,
  "socket": "LGA1700",
  "form_factor": "Mini-ITX",
  "memory_spec": "DDR4",
  "memory_slots": 2,
  "max_memory_gb": 64,
  "has_video_output": true,
  "chipset": "B760"
 },
 {
  "module_id": 213,
  "category_id": 2,
  "name": "ASRock B760M-ITX/D4 WiFi",
  "brand": "ASRock",
  "price": 189000,
  "performance_score": null,
  "image_url": null,
  "socket": "LGA1700",
  "form_factor": "Mini-ITX",
  "memory_spec": "DDR4",
  "memory_slots": 2,
  "max_memory_gb": 64,
  "has_video_output": true,
  "chipset": "B760"
 }
]
```

</details>

<details><summary><b>Q25</b> 850W 이상 플래티넘 등급 파워 알려줘 — pass · 결과 표 17개</summary>

- 의도: 출력 + 인증 등급
- 요청: `{"question": "850W 이상 플래티넘 등급 파워 알려줘", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.99, "model": "jev-1.14.0", "latency_ms": 215, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 21898 ms = 판정 215 + 생성 21664 + 실행 1 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "230", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.990", "retry_count": "1", "latency_ms": "21884"}
- 결과: 17행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, rated_power, certification, has_16pin, pcie_8pin_count, form_factor

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, p.rated_power, p.certification, p.has_16pin, p.pcie_8pin_count, p.form_factor FROM modules m JOIN power p ON p.module_id = m.module_id WHERE p.rated_power >= 850 AND p.certification = '80PLUS PLATINUM' ORDER BY m.price ASC
```

```json
[
 {
  "module_id": 629,
  "category_id": 5,
  "name": "시소닉 VERTEX PX-850 PLATINUM",
  "brand": "시소닉",
  "price": 227000,
  "performance_score": 92,
  "image_url": null,
  "rated_power": 850,
  "certification": "80PLUS PLATINUM",
  "has_16pin": true,
  "pcie_8pin_count": 4,
  "form_factor": "ATX"
 },
 {
  "module_id": 663,
  "category_id": 5,
  "name": "슈퍼플라워 LEADEX PLATINUM SE 1000W",
  "brand": "슈퍼플라워",
  "price": 232000,
  "performance_score": 92,
  "image_url": null,
  "rated_power": 1000,
  "certification": "80PLUS PLATINUM",
  "has_16pin": false,
  "pcie_8pin_count": 6,
  "form_factor": "ATX"
 },
 {
  "module_id": 696,
  "category_id": 5,
  "name": "be quiet! STRAIGHT POWER 12 850W PLATINUM",
  "brand": "be quiet!",
  "price": 235000,
  "performance_score": 92,
  "image_url": null,
  "rated_power": 850,
  "certification": "80PLUS PLATINUM",
  "has_16pin": true,
  "pcie_8pin_count": 4,
  "form_factor": "ATX"
 },
 {
  "module_id": 630,
  "category_id": 5,
  "name": "시소닉 VERTEX PX-1000 PLATINUM",
  "brand": "시소닉",
  "price": 252000,
  "performance_score": 92,
  "image_url": null,
  "rated_power": 1000,
  "certification": "80PLUS PLATINUM",
  "has_16pin": true,
  "pcie_8pin_count": 6,
  "form_factor": "ATX"
 },
 {
  "module_id": 697,
  "category_id": 5,
  "name": "be quiet! STRAIGHT POWER 12 1000W PLATINUM",
  "brand": "be quiet!",
  "price": 262000,
  "performance_score": 92,
  "image_url": null,
  "rated_power": 1000,
  "certification": "80PLUS PLATINUM",
  "has_16pin": true,
  "pcie_8pin_count": 6,
  "form_factor": "ATX"
 }
]
```

</details>

<details><summary><b>Q26</b> M.2 SSD 중 쓰기 속도가 가장 빠른 3개 — pass · 결과 표 3개</summary>

- 의도: SSD 폼팩터 + 정렬 + LIMIT
- 요청: `{"question": "M.2 SSD 중 쓰기 속도가 가장 빠른 3개", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.94, "model": "jev-1.14.0", "latency_ms": 192, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 4613 ms = 판정 192 + 생성 4405 + 실행 1 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "231", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.940", "retry_count": "1", "latency_ms": "4601"}
- 결과: 3행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, module_id, form_factor, capacity, read_speed, write_speed

```sql
SELECT m.*, s.* FROM modules m JOIN ssds s ON s.module_id = m.module_id WHERE s.form_factor = 'M.2 2280' ORDER BY s.write_speed DESC LIMIT 3
```

```json
[
 {
  "module_id": 871,
  "category_id": 6,
  "name": "WD Black SN8100 M.2 NVMe 1TB",
  "brand": "Western Digital",
  "price": 205000,
  "performance_score": 93691,
  "image_url": null,
  "form_factor": "M.2 2280",
  "capacity": 1000,
  "read_speed": 14900,
  "write_speed": 14000
 },
 {
  "module_id": 872,
  "category_id": 6,
  "name": "WD Black SN8100 M.2 NVMe 2TB",
  "brand": "Western Digital",
  "price": 395000,
  "performance_score": 98002,
  "image_url": null,
  "form_factor": "M.2 2280",
  "capacity": 2000,
  "read_speed": 14900,
  "write_speed": 14000
 },
 {
  "module_id": 873,
  "category_id": 6,
  "name": "WD Black SN8100 M.2 NVMe 4TB",
  "brand": "Western Digital",
  "price": 775000,
  "performance_score": 97608,
  "image_url": null,
  "form_factor": "M.2 2280",
  "capacity": 4000,
  "read_speed": 14900,
  "write_speed": 14000
 }
]
```

</details>

<details><summary><b>Q27</b> 7200RPM HDD 중 4TB 이상 — pass · 결과 표 100개 (100행 잘림 가능)</summary>

- 의도: HDD 회전수·용량
- 요청: `{"question": "7200RPM HDD 중 4TB 이상", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.99, "model": "jev-1.14.0", "latency_ms": 203, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 13204 ms = 판정 203 + 생성 12953 + 실행 1 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "232", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.990", "retry_count": "1", "latency_ms": "13160"}
- 결과: 100행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, module_id, interface_type, capacity, rpm, buffer_memory

```sql
SELECT m.*, h.* FROM modules m JOIN hdds h ON h.module_id = m.module_id WHERE h.rpm = 7200 AND h.capacity >= 4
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
  "module_id": 926,
  "category_id": 7,
  "name": "WD Red Pro 7200/256M 4TB",
  "brand": "Western Digital",
  "price": 192000,
  "performance_score": 1261,
  "image_url": null,
  "interface_type": "SATA3",
  "capacity": 4,
  "rpm": 7200,
  "buffer_memory": 256
 },
 {
  "module_id": 927,
  "category_id": 7,
  "name": "WD Red Pro 7200/256M 6TB",
  "brand": "Western Digital",
  "price": 268000,
  "performance_score": 1432,
  "image_url": null,
  "interface_type": "SATA3",
  "capacity": 6,
  "rpm": 7200,
  "buffer_memory": 256
 }
]
```

</details>

<details><summary><b>Q28</b> 32인치 4K 모니터 보여줘 — pass · 결과 표 22개</summary>

- 의도: '4K' 를 해상도 값으로 바꾸는지
- 요청: `{"question": "32인치 4K 모니터 보여줘", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.98, "model": "jev-1.14.0", "latency_ms": 182, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 9020 ms = 판정 182 + 생성 8798 + 실행 1 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "233", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.980", "retry_count": "1", "latency_ms": "8984"}
- 결과: 22행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, screen_size, resolution, panel_type, refresh_rate, aspect_ratio

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, mo.screen_size, mo.resolution, mo.panel_type, mo.refresh_rate, mo.aspect_ratio FROM modules m JOIN monitors mo ON mo.module_id = m.module_id WHERE mo.screen_size = 32 AND mo.resolution LIKE '%3840x2160%'
```

```json
[
 {
  "module_id": 1055,
  "category_id": 8,
  "name": "삼성전자 오디세이 OLED G8 G80SD",
  "brand": "삼성전자",
  "price": 1390000,
  "performance_score": 1991,
  "image_url": null,
  "screen_size": 32.0,
  "resolution": "4K UHD (3840x2160)",
  "panel_type": "OLED",
  "refresh_rate": 240,
  "aspect_ratio": "16:9"
 },
 {
  "module_id": 1066,
  "category_id": 8,
  "name": "삼성전자 오디세이 G7 32인치 4K IPS 144Hz",
  "brand": "삼성전자",
  "price": 769000,
  "performance_score": 1194,
  "image_url": null,
  "screen_size": 32.0,
  "resolution": "4K UHD (3840x2160)",
  "panel_type": "IPS",
  "refresh_rate": 144,
  "aspect_ratio": "16:9"
 },
 {
  "module_id": 1073,
  "category_id": 8,
  "name": "삼성전자 뷰피니티 S6 32인치 4K VA 60Hz",
  "brand": "삼성전자",
  "price": 571000,
  "performance_score": 498,
  "image_url": null,
  "screen_size": 32.0,
  "resolution": "4K UHD (3840x2160)",
  "panel_type": "VA",
  "refresh_rate": 60,
  "aspect_ratio": "16:9"
 },
 {
  "module_id": 1074,
  "category_id": 8,
  "name": "삼성전자 스마트모니터 M7 32인치 4K VA 60Hz",
  "brand": "삼성전자",
  "price": 622000,
  "performance_score": 498,
  "image_url": null,
  "screen_size": 32.0,
  "resolution": "4K UHD (3840x2160)",
  "panel_type": "VA",
  "refresh_rate": 60,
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
  "panel_type": "IPS",
  "refresh_rate": 144,
  "aspect_ratio": "16:9"
 }
]
```

</details>

<details><summary><b>Q29</b> i5-13600K에 맞는 메인보드 중 경고 없는 것 — pass · 결과 표 27개</summary>

- 의도: 호환 뷰 + 경고 뷰 조합
- 요청: `{"question": "i5-13600K에 맞는 메인보드 중 경고 없는 것", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.94, "model": "jev-1.14.0", "latency_ms": 188, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 12323 ms = 판정 188 + 생성 12112 + 실행 5 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "234", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.940", "retry_count": "1", "latency_ms": "12308"}
- 결과: 27행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url FROM v_cpu_board_compat v JOIN main_boards mb ON mb.module_id = v.board_id JOIN modules m ON m.module_id = v.board_id WHERE v.cpu_id = (SELECT mc.module_id FROM modules mc JOIN cpus c ON c.module_id = mc.module_id WHERE mc.name LIKE '%i5-13600K%' LIMIT 1) AND NOT EXISTS (SELECT 1 FROM v_cpu_board_warnings w WHERE w.cpu_id = v.cpu_id AND w.board_id = v.board_id) ORDER BY m.price ASC
```

```json
[
 {
  "module_id": 181,
  "category_id": 2,
  "name": "GIGABYTE Z690 UD DDR4",
  "brand": "GIGABYTE",
  "price": 219000,
  "performance_score": null,
  "image_url": null
 },
 {
  "module_id": 176,
  "category_id": 2,
  "name": "ASRock Z790M PG Lightning/D4",
  "brand": "ASRock",
  "price": 229000,
  "performance_score": null,
  "image_url": null
 },
 {
  "module_id": 177,
  "category_id": 2,
  "name": "ASUS PRIME Z690-P D4",
  "brand": "ASUS",
  "price": 239000,
  "performance_score": null,
  "image_url": null
 },
 {
  "module_id": 179,
  "category_id": 2,
  "name": "MSI PRO Z690-A DDR4",
  "brand": "MSI",
  "price": 249000,
  "performance_score": null,
  "image_url": null
 },
 {
  "module_id": 169,
  "category_id": 2,
  "name": "MSI PRO Z790-P WIFI DDR4",
  "brand": "MSI",
  "price": 279000,
  "performance_score": null,
  "image_url": null
 }
]
```

</details>

<details><summary><b>Q30</b> RTX 5070에 충분한 파워 중 가장 싼 3개 — pass · 결과 표 3개</summary>

- 의도: v_gpu_power_compat
- 요청: `{"question": "RTX 5070에 충분한 파워 중 가장 싼 3개", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.77, "model": "jev-1.14.0", "latency_ms": 219, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 18869 ms = 판정 219 + 생성 18613 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "235", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.770", "retry_count": "1", "latency_ms": "18837"}
- 결과: 3행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url FROM power p JOIN modules m ON m.module_id = p.module_id WHERE p.module_id IN (SELECT v.power_id FROM v_gpu_power_compat v JOIN graphic_cards g ON g.module_id = v.gpu_id WHERE g.chipset = 'GeForce RTX 5070') ORDER BY m.price ASC LIMIT 3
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
  "module_id": 707,
  "category_id": 5,
  "name": "맥스엘리트 MAXWELL BANGBANG 700W 80PLUS STANDARD",
  "brand": "맥스엘리트",
  "price": 86000,
  "performance_score": 80,
  "image_url": null
 },
 {
  "module_id": 674,
  "category_id": 5,
  "name": "잘만 MegaMax 700W 80PLUS STANDARD",
  "brand": "잘만",
  "price": 91000,
  "performance_score": 80,
  "image_url": null
 }
]
```

</details>

<details><summary><b>Q31</b> 제조사별 메인보드 평균 가격 — pass · 결과 표 4개</summary>

- 의도: 집계. 화면 매퍼가 집계 결과를 못 그릴 수 있음(엣지 1-6)
- 요청: `{"question": "제조사별 메인보드 평균 가격", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 1.0, "model": "jev-1.14.0", "latency_ms": 187, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 8345 ms = 판정 187 + 생성 8132 + 실행 1 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "236", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "1.000", "retry_count": "1", "latency_ms": "8324"}
- 결과: 4행, 컬럼 brand, avg_price

```sql
SELECT m.brand, AVG(m.price) AS avg_price FROM modules m JOIN main_boards mb ON mb.module_id = m.module_id GROUP BY m.brand
```

```json
[
 {
  "brand": "MSI",
  "avg_price": 276666.6667
 },
 {
  "brand": "GIGABYTE",
  "avg_price": 273222.2222
 },
 {
  "brand": "ASRock",
  "avg_price": 228285.7143
 },
 {
  "brand": "ASUS",
  "avg_price": 326000.0
 }
]
```

</details>

<details><summary><b>Q32</b> 내가 저장한 구성에 경고 있는지 알려줘 — pass · 0행</summary>

- 의도: builds·v_build_warnings. 견적 요청으로 오판하는지
- 요청: `{"question": "내가 저장한 구성에 경고 있는지 알려줘", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 1.0, "model": "jev-1.14.0", "latency_ms": 197, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 3852 ms = 판정 197 + 생성 3640 + 실행 3 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "237", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "1.000", "retry_count": "1", "latency_ms": "3843"}
- 결과: 0행, 컬럼 build_id, warnings, total_penalty

```sql
SELECT vb.build_id, GROUP_CONCAT(wr.warning_code) AS warnings, COALESCE(SUM(wr.penalty),0) AS total_penalty FROM v_build_warnings vb LEFT JOIN warning_rules wr ON wr.warning_code = vb.warning_code GROUP BY vb.build_id ORDER BY total_penalty ASC
```

</details>

<details><summary><b>Q33</b> 배틀그라운드 용도로 150만원 이하 예산의 컴퓨터 견적 맞춰줘. — pass · 결과 표 6개</summary>

- 의도: [간편] 페이지 기본 흐름
- 요청: `{"question": "배틀그라운드 용도로 150만원 이하 예산의 컴퓨터 견적 맞춰줘.", "programs": ["배틀그라운드"], "budgetMax": 1500000, "userId": 2}`
- 판정: {"status": "judged", "verdict": "recommendation", "confidence": 0.99, "model": "jev-1.14.0", "latency_ms": 179, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 28826 ms = 판정 179 + 생성 28631 + 실행 3 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "238", "user_id": "2", "status": "SUCCESS", "verdict": "recommendation", "verdict_confidence": "0.990", "retry_count": "1", "latency_ms": "28816"}
- 결과: 6행, 컬럼 category_name, module_id, category_id, name, brand, price, performance_score, image_url, total_price

```sql
WITH cpu AS (SELECT c.module_id FROM cpus c JOIN modules m ON m.module_id = c.module_id WHERE c.cores >= 4 AND m.price <= 300000 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), board AS (SELECT v.board_id AS module_id FROM v_cpu_board_compat v JOIN cpu ON cpu.module_id = v.cpu_id JOIN modules m ON m.module_id = v.board_id WHERE m.price <= 150000 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), ram AS (SELECT r.module_id FROM rams r JOIN modules m ON m.module_id = r.module_id WHERE r.capacity >= 16 AND m.price <= 150000 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), gpu AS (SELECT g.module_id FROM graphic_cards g JOIN modules m ON m.module_id = g.module_id WHERE g.memory_capacity >= 3 AND m.price <= 600000 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), psu AS (SELECT v.power_id AS module_id FROM v_gpu_power_compat v JOIN gpu ON gpu.module_id = v.gpu_id JOIN modules m ON m.module_id = v.power_id WHERE m.price <= 150000 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), ssd AS (SELECT s.module_id FROM ssds s JOIN modules m ON m.module_id = s.module_id WHERE s.capacity >= 30 AND m.price <= 150000 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), picked AS (SELECT module_id FROM cpu UNION ALL SELECT module_id FROM board UNION ALL SELECT module_id FROM ram UNION ALL SELECT module_id FROM gpu UNION ALL SELECT module_id FROM psu UNION ALL SELECT module_id FROM ssd) SELECT ct.category_name, m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, SUM(m.price) OVER () AS total_price FROM picked p JOIN modules m ON m.module_id = p.module_id JOIN categories ct ON ct.category_id = m.category_id ORDER BY m.category_id
```

```json
[
 {
  "category_name": "CPU",
  "module_id": 58,
  "category_id": 1,
  "name": "인텔 코어 i5-14600KF",
  "brand": "인텔",
  "price": 299000,
  "performance_score": 38300,
  "image_url": null,
  "total_price": 1368000
 },
 {
  "category_name": "MAINBOARD",
  "module_id": 228,
  "category_id": 2,
  "name": "ASRock H610M-HVS",
  "brand": "ASRock",
  "price": 89000,
  "performance_score": null,
  "image_url": null,
  "total_price": 1368000
 },
 {
  "category_name": "RAM",
  "module_id": 388,
  "category_id": 3,
  "name": "TeamGroup T-Force Vulcan DDR5-6000 CL30 32GB(16Gx2)",
  "brand": "TeamGroup",
  "price": 149000,
  "performance_score": 96000,
  "image_url": null,
  "total_price": 1368000
 },
 {
  "category_name": "GPU",
  "module_id": 460,
  "category_id": 4,
  "name": "ZOTAC GAMING 지포스 RTX 4060 Ti Twin Edge OC 8GB",
  "brand": "ZOTAC",
  "price": 585000,
  "performance_score": 22672,
  "image_url": null,
  "total_price": 1368000
 },
 {
  "category_name": "POWER",
  "module_id": 634,
  "category_id": 5,
  "name": "시소닉 G12 GC-650 GOLD",
  "brand": "시소닉",
  "price": 126000,
  "performance_score": 90,
  "image_url": null,
  "total_price": 1368000
 }
]
```

</details>

<details><summary><b>Q34</b> 100만원~200만원 예산으로 컴퓨터 견적 맞춰줘. — pass · 결과 표 6개</summary>

- 의도: [간편] 프로그램 없이 예산만
- 요청: `{"question": "100만원~200만원 예산으로 컴퓨터 견적 맞춰줘.", "budgetMin": 1000000, "budgetMax": 2000000, "userId": 2}`
- 판정: {"status": "judged", "verdict": "recommendation", "confidence": 0.99, "model": "jev-1.14.0", "latency_ms": 186, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 30837 ms = 판정 186 + 생성 30611 + 실행 9 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "239", "user_id": "2", "status": "SUCCESS", "verdict": "recommendation", "verdict_confidence": "0.990", "retry_count": "1", "latency_ms": "30809"}
- 결과: 6행, 컬럼 category_name, module_id, category_id, name, brand, price, performance_score, image_url, total_price

```sql
WITH cpu AS (SELECT c.module_id FROM cpus c JOIN modules m ON m.module_id = c.module_id WHERE m.price <= 400000 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), board AS (SELECT v.board_id AS module_id FROM v_cpu_board_compat v JOIN cpu ON cpu.module_id = v.cpu_id JOIN modules m ON m.module_id = v.board_id WHERE m.price <= 300000 ORDER BY m.price ASC LIMIT 1), ram AS (SELECT v.ram_id AS module_id FROM v_ram_board_compat v JOIN board ON board.module_id = v.board_id JOIN modules m ON m.module_id = v.ram_id WHERE m.price <= 200000 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), gpu AS (SELECT g.module_id FROM graphic_cards g JOIN modules m ON m.module_id = g.module_id WHERE m.price <= 600000 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), psu AS (SELECT p.module_id FROM power p JOIN modules m ON m.module_id = p.module_id WHERE m.price <= 200000 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), ssd AS (SELECT s.module_id FROM ssds s JOIN modules m ON m.module_id = s.module_id WHERE m.price <= 200000 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), picked AS (SELECT module_id FROM cpu UNION ALL SELECT module_id FROM board UNION ALL SELECT module_id FROM ram UNION ALL SELECT module_id FROM gpu UNION ALL SELECT module_id FROM psu UNION ALL SELECT module_id FROM ssd), total_price AS (SELECT SUM(m.price) AS sum_price FROM picked p JOIN modules m ON m.module_id = p.module_id) SELECT ct.category_name, m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, (SELECT sum_price FROM total_price) AS total_price FROM picked p JOIN modules m ON m.module_id = p.module_id JOIN categories ct ON ct.category_id = m.category_id WHERE (SELECT sum_price FROM total_price) <= 2000000 ORDER BY m.category_id
```

```json
[
 {
  "category_name": "CPU",
  "module_id": 108,
  "category_id": 1,
  "name": "AMD 라이젠9 5900X",
  "brand": "AMD",
  "price": 379000,
  "performance_score": 39200,
  "image_url": null,
  "total_price": 1418000
 },
 {
  "category_name": "MAINBOARD",
  "module_id": 300,
  "category_id": 2,
  "name": "ASUS PRIME A520M-E",
  "brand": "ASUS",
  "price": 79000,
  "performance_score": null,
  "image_url": null,
  "total_price": 1418000
 },
 {
  "category_name": "RAM",
  "module_id": 426,
  "category_id": 3,
  "name": "TeamGroup T-Force Vulcan Z DDR4-3600 CL18 16GB(8Gx2)",
  "brand": "TeamGroup",
  "price": 54000,
  "performance_score": 57600,
  "image_url": null,
  "total_price": 1418000
 },
 {
  "category_name": "GPU",
  "module_id": 460,
  "category_id": 4,
  "name": "ZOTAC GAMING 지포스 RTX 4060 Ti Twin Edge OC 8GB",
  "brand": "ZOTAC",
  "price": 585000,
  "performance_score": 22672,
  "image_url": null,
  "total_price": 1418000
 },
 {
  "category_name": "POWER",
  "module_id": 634,
  "category_id": 5,
  "name": "시소닉 G12 GC-650 GOLD",
  "brand": "시소닉",
  "price": 126000,
  "performance_score": 90,
  "image_url": null,
  "total_price": 1418000
 }
]
```

</details>

<details><summary><b>Q35</b> 프리미어 프로 용도로 컴퓨터 견적 맞춰줘. 램은 32GB 이상으로 — pass · 결과 표 6개</summary>

- 의도: [간편] 요청사항이 뒤에 붙는 형태
- 요청: `{"question": "프리미어 프로 용도로 컴퓨터 견적 맞춰줘. 램은 32GB 이상으로", "programs": ["프리미어 프로"], "userId": 2}`
- 판정: {"status": "judged", "verdict": "recommendation", "confidence": 0.99, "model": "jev-1.14.0", "latency_ms": 191, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 42144 ms = 판정 191 + 생성 41933 + 실행 4 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "240", "user_id": "2", "status": "SUCCESS", "verdict": "recommendation", "verdict_confidence": "0.990", "retry_count": "1", "latency_ms": "42130"}
- 결과: 6행, 컬럼 category_name, module_id, category_id, name, brand, price, performance_score, image_url, total_price

```sql
WITH cpu AS (SELECT c.module_id FROM cpus c JOIN modules m ON m.module_id = c.module_id WHERE c.cores >= 8 ORDER BY m.price ASC LIMIT 1), board AS (SELECT v.board_id AS module_id FROM v_cpu_board_compat v JOIN cpu ON cpu.module_id = v.cpu_id JOIN modules m ON m.module_id = v.board_id ORDER BY m.price ASC LIMIT 1), ram AS (SELECT v.ram_id AS module_id FROM v_ram_board_compat v JOIN board ON board.module_id = v.board_id JOIN rams r ON r.module_id = v.ram_id JOIN modules m ON m.module_id = v.ram_id WHERE r.capacity >= 32 ORDER BY m.price ASC LIMIT 1), gpu AS (SELECT g.module_id FROM graphic_cards g JOIN modules m ON m.module_id = g.module_id WHERE g.memory_capacity >= 8 ORDER BY m.price ASC LIMIT 1), psu AS (SELECT v.power_id AS module_id FROM v_gpu_power_compat v JOIN gpu ON gpu.module_id = v.gpu_id JOIN modules m ON m.module_id = v.power_id ORDER BY m.price ASC LIMIT 1), ssd AS (SELECT s.module_id FROM ssds s JOIN modules m ON m.module_id = s.module_id ORDER BY m.price ASC LIMIT 1), picked AS (SELECT module_id FROM cpu UNION ALL SELECT module_id FROM board UNION ALL SELECT module_id FROM ram UNION ALL SELECT module_id FROM gpu UNION ALL SELECT module_id FROM psu UNION ALL SELECT module_id FROM ssd) SELECT ct.category_name, m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, SUM(m.price) OVER () AS total_price FROM picked p JOIN modules m ON m.module_id = p.module_id JOIN categories ct ON ct.category_id = m.category_id ORDER BY m.category_id
```

```json
[
 {
  "category_name": "CPU",
  "module_id": 137,
  "category_id": 1,
  "name": "인텔 코어 i5-14400F (벌크)",
  "brand": "인텔",
  "price": 174000,
  "performance_score": 25393,
  "image_url": null,
  "total_price": 728000
 },
 {
  "category_name": "MAINBOARD",
  "module_id": 228,
  "category_id": 2,
  "name": "ASRock H610M-HVS",
  "brand": "ASRock",
  "price": 89000,
  "performance_score": null,
  "image_url": null,
  "total_price": 728000
 },
 {
  "category_name": "RAM",
  "module_id": 308,
  "category_id": 3,
  "name": "삼성전자 DDR4-3200 32GB",
  "brand": "삼성전자",
  "price": 91000,
  "performance_score": 25600,
  "image_url": null,
  "total_price": 728000
 },
 {
  "category_name": "GPU",
  "module_id": 517,
  "category_id": 4,
  "name": "ASRock 인텔 Arc A750 Challenger OC 8GB",
  "brand": "ASRock",
  "price": 277000,
  "performance_score": 12515,
  "image_url": null,
  "total_price": 728000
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
  "total_price": 728000
 }
]
```

</details>

<details><summary><b>Q36</b> 롤 할 컴퓨터 100만원으로 맞춰줘 — pass · 결과 표 4개</summary>

- 의도: 간편 입력 없이 자연어 견적
- 요청: `{"question": "롤 할 컴퓨터 100만원으로 맞춰줘", "userId": 2}`
- 판정: {"status": "judged", "verdict": "recommendation", "confidence": 0.98, "model": "jev-1.14.0", "latency_ms": 185, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 3781 ms = 판정 185 + 생성 3566 + 실행 14 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "242", "user_id": "2", "status": "SUCCESS", "verdict": "recommendation", "verdict_confidence": "0.980", "retry_count": "1", "latency_ms": "3769"}
- 결과: 4행, 컬럼 category_name, module_id, category_id, name, brand, price, performance_score, image_url, total_price

```sql
WITH cpu AS (SELECT c.module_id FROM cpus c JOIN modules m ON m.module_id = c.module_id WHERE c.cores >= 4 AND m.price <= 300000 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), board AS (SELECT v.board_id AS module_id FROM v_cpu_board_compat v JOIN cpu ON cpu.module_id = v.cpu_id JOIN modules m ON m.module_id = v.board_id WHERE m.price <= 150000 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), ram AS (SELECT v.ram_id AS module_id FROM v_ram_board_compat v JOIN board ON board.module_id = v.board_id JOIN rams r ON r.module_id = v.ram_id JOIN modules m ON m.module_id = v.ram_id WHERE r.capacity >= 16 AND r.package_count >= 2 AND m.price <= 150000 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), gpu AS (SELECT g.module_id FROM graphic_cards g JOIN modules m ON m.module_id = g.module_id WHERE g.memory_capacity >= 4 AND m.price <= 200000 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), psu AS (SELECT v.power_id AS module_id FROM v_gpu_power_compat v JOIN gpu ON gpu.module_id = v.gpu_id JOIN modules m ON m.module_id = v.power_id WHERE m.price <= 100000 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), ssd AS (SELECT s.module_id FROM ssds s JOIN modules m ON m.module_id = s.module_id WHERE s.capacity >= 512 AND m.price <= 150000 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), picked AS (SELECT module_id FROM cpu UNION ALL SELECT module_id FROM board UNION ALL SELECT module_id FROM ram UNION ALL SELECT module_id FROM gpu UNION ALL SELECT module_id FROM psu UNION ALL SELECT module_id FROM ssd) SELECT ct.category_name, m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, SUM(m.price) OVER () AS total_price FROM picked p JOIN modules m ON m.module_id = p.module_id JOIN categories ct ON ct.category_id = m.category_id WHERE (SELECT SUM(price) FROM modules WHERE module_id IN (SELECT module_id FROM picked)) <= 1000000 ORDER BY m.category_id
```

```json
[
 {
  "category_name": "CPU",
  "module_id": 58,
  "category_id": 1,
  "name": "인텔 코어 i5-14600KF",
  "brand": "인텔",
  "price": 299000,
  "performance_score": 38300,
  "image_url": null,
  "total_price": 562000
 },
 {
  "category_name": "MAINBOARD",
  "module_id": 228,
  "category_id": 2,
  "name": "ASRock H610M-HVS",
  "brand": "ASRock",
  "price": 89000,
  "performance_score": null,
  "image_url": null,
  "total_price": 562000
 },
 {
  "category_name": "RAM",
  "module_id": 426,
  "category_id": 3,
  "name": "TeamGroup T-Force Vulcan Z DDR4-3600 CL18 16GB(8Gx2)",
  "brand": "TeamGroup",
  "price": 54000,
  "performance_score": 57600,
  "image_url": null,
  "total_price": 562000
 },
 {
  "category_name": "SSD",
  "module_id": 801,
  "category_id": 6,
  "name": "Crucial T500 M.2 NVMe 1TB",
  "brand": "마이크론",
  "price": 120000,
  "performance_score": 46270,
  "image_url": null,
  "total_price": 562000
 }
]
```

</details>

<details><summary><b>Q37</b> 사무용 PC 한 대 조립해줘 — pass · 결과 표 6개</summary>

- 의도: 예산 없는 견적
- 요청: `{"question": "사무용 PC 한 대 조립해줘", "userId": 2}`
- 판정: {"status": "judged", "verdict": "recommendation", "confidence": 0.98, "model": "jev-1.14.0", "latency_ms": 181, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 3753 ms = 판정 181 + 생성 3554 + 실행 3 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "244", "user_id": "2", "status": "SUCCESS", "verdict": "recommendation", "verdict_confidence": "0.980", "retry_count": "1", "latency_ms": "3741"}
- 결과: 6행, 컬럼 category_name, module_id, category_id, name, brand, price, performance_score, image_url, total_price

```sql
WITH cpu AS (SELECT c.module_id FROM cpus c JOIN modules m ON m.module_id = c.module_id WHERE c.has_graphics = 1 AND c.cores >= 4 ORDER BY m.price ASC LIMIT 1), board AS (SELECT v.board_id AS module_id FROM v_cpu_board_compat v JOIN cpu ON cpu.module_id = v.cpu_id JOIN modules m ON m.module_id = v.board_id ORDER BY m.price ASC LIMIT 1), ram AS (SELECT v.ram_id AS module_id FROM v_ram_board_compat v JOIN board ON board.module_id = v.board_id JOIN modules m ON m.module_id = v.ram_id ORDER BY m.price ASC LIMIT 1), psu AS (SELECT p.module_id FROM power p JOIN modules m ON m.module_id = p.module_id ORDER BY m.price ASC LIMIT 1), ssd AS (SELECT s.module_id FROM ssds s JOIN modules m ON m.module_id = s.module_id WHERE s.capacity >= 256 ORDER BY m.price ASC LIMIT 1), monitor AS (SELECT mon.module_id FROM monitors mon JOIN modules m ON m.module_id = mon.module_id ORDER BY m.price ASC LIMIT 1), picked AS (SELECT module_id FROM cpu UNION ALL SELECT module_id FROM board UNION ALL SELECT module_id FROM ram UNION ALL SELECT module_id FROM psu UNION ALL SELECT module_id FROM ssd UNION ALL SELECT module_id FROM monitor) SELECT ct.category_name, m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, SUM(m.price) OVER () AS total_price FROM picked p JOIN modules m ON m.module_id = p.module_id JOIN categories ct ON ct.category_id = m.category_id ORDER BY m.category_id
```

```json
[
 {
  "category_name": "CPU",
  "module_id": 79,
  "category_id": 1,
  "name": "AMD 라이젠3 3200G",
  "brand": "AMD",
  "price": 79000,
  "performance_score": 7200,
  "image_url": null,
  "total_price": 422000
 },
 {
  "category_name": "MAINBOARD",
  "module_id": 300,
  "category_id": 2,
  "name": "ASUS PRIME A520M-E",
  "brand": "ASUS",
  "price": 79000,
  "performance_score": null,
  "image_url": null,
  "total_price": 422000
 },
 {
  "category_name": "RAM",
  "module_id": 334,
  "category_id": 3,
  "name": "삼성전자 DDR4-2666 8GB",
  "brand": "삼성전자",
  "price": 28000,
  "performance_score": 21328,
  "image_url": null,
  "total_price": 422000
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
  "total_price": 422000
 },
 {
  "category_name": "SSD",
  "module_id": 843,
  "category_id": 6,
  "name": "ADATA SU650 256GB",
  "brand": "ADATA",
  "price": 35000,
  "performance_score": 3090,
  "image_url": null,
  "total_price": 422000
 }
]
```

</details>

<details><summary><b>Q38</b> 300만원 안팎으로 견적 짜줘 — pass · 결과 표 8개</summary>

- 의도: '안팎'을 부품 단가로 해석하는 문제(엣지 1-5) 재현 여부. 0행 가능성 높음
- 요청: `{"question": "300만원 안팎으로 견적 짜줘", "userId": 2}`
- 판정: {"status": "judged", "verdict": "recommendation", "confidence": 0.94, "model": "jev-1.14.0", "latency_ms": 182, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 3082 ms = 판정 182 + 생성 2880 + 실행 3 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "246", "user_id": "2", "status": "SUCCESS", "verdict": "recommendation", "verdict_confidence": "0.940", "retry_count": "1", "latency_ms": "3068"}
- 결과: 8행, 컬럼 category_name, module_id, category_id, name, brand, price, performance_score, image_url, total_price

```sql
WITH selected AS ( SELECT m.*, ct.category_name, ROW_NUMBER() OVER (PARTITION BY m.category_id ORDER BY m.price ASC) AS rn FROM modules m JOIN categories ct ON ct.category_id = m.category_id ) SELECT category_name, module_id, category_id, name, brand, price, performance_score, image_url, (SELECT SUM(price) FROM selected WHERE rn = 1) AS total_price FROM selected WHERE rn = 1 AND (SELECT SUM(price) FROM selected WHERE rn = 1) <= 3000000 ORDER BY category_id
```

```json
[
 {
  "category_name": "CPU",
  "module_id": 76,
  "category_id": 1,
  "name": "인텔 셀러론 G6900",
  "brand": "인텔",
  "price": 69000,
  "performance_score": 3800,
  "image_url": null,
  "total_price": 758000
 },
 {
  "category_name": "MAINBOARD",
  "module_id": 300,
  "category_id": 2,
  "name": "ASUS PRIME A520M-E",
  "brand": "ASUS",
  "price": 79000,
  "performance_score": null,
  "image_url": null,
  "total_price": 758000
 },
 {
  "category_name": "RAM",
  "module_id": 334,
  "category_id": 3,
  "name": "삼성전자 DDR4-2666 8GB",
  "brand": "삼성전자",
  "price": 28000,
  "performance_score": 21328,
  "image_url": null,
  "total_price": 758000
 },
 {
  "category_name": "GPU",
  "module_id": 517,
  "category_id": 4,
  "name": "ASRock 인텔 Arc A750 Challenger OC 8GB",
  "brand": "ASRock",
  "price": 277000,
  "performance_score": 12515,
  "image_url": null,
  "total_price": 758000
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
  "total_price": 758000
 }
]
```

</details>

<details><summary><b>Q39</b> 제일 싼 모니터 — pass · 결과 표 1개</summary>

- 의도: 조건은 적지만 대상·기준이 분명. ambiguous 면 오거절
- 요청: `{"question": "제일 싼 모니터", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.98, "model": "jev-1.14.0", "latency_ms": 183, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1815 ms = 판정 183 + 생성 1617 + 실행 1 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "247", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.980", "retry_count": "1", "latency_ms": "1804"}
- 결과: 1행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, screen_size, resolution, panel_type, refresh_rate, aspect_ratio

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, mon.screen_size, mon.resolution, mon.panel_type, mon.refresh_rate, mon.aspect_ratio FROM modules m JOIN monitors mon ON m.module_id = mon.module_id ORDER BY m.price ASC LIMIT 1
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
 }
]
```

</details>

<details><summary><b>Q40</b> 램 16기가 싼거 머있음 — pass · 결과 표 26개</summary>

- 의도: 구어체·오타·줄임말
- 요청: `{"question": "램 16기가 싼거 머있음", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.89, "model": "jev-1.14.0", "latency_ms": 179, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1610 ms = 판정 179 + 생성 1409 + 실행 1 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "249", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.890", "retry_count": "1", "latency_ms": "1592"}
- 결과: 26행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, memory_spec, capacity, clock, package_count

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, r.memory_spec, r.capacity, r.clock, r.package_count FROM modules m JOIN rams r ON r.module_id = m.module_id WHERE r.capacity = 16 ORDER BY m.price ASC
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
 },
 {
  "module_id": 437,
  "category_id": 3,
  "name": "ESSENCORE KLEVV BOLT X DDR4-3200 CL16 16GB(8Gx2)",
  "brand": "ESSENCORE",
  "price": 50000,
  "performance_score": 51200,
  "image_url": null,
  "memory_spec": "DDR4",
  "capacity": 16,
  "clock": 3200,
  "package_count": 2
 },
 {
  "module_id": 337,
  "category_id": 3,
  "name": "SK하이닉스 DDR4-3200 16GB",
  "brand": "SK하이닉스",
  "price": 50000,
  "performance_score": 25600,
  "image_url": null,
  "memory_spec": "DDR4",
  "capacity": 16,
  "clock": 3200,
  "package_count": 1
 },
 {
  "module_id": 346,
  "category_id": 3,
  "name": "마이크론 Crucial DDR4-3200 16GB",
  "brand": "마이크론",
  "price": 50000,
  "performance_score": 25600,
  "image_url": null,
  "memory_spec": "DDR4",
  "capacity": 16,
  "clock": 3200,
  "package_count": 1
 }
]
```

</details>

<details><summary><b>Q41</b> 그래픽카드 성능 점수 높은 순으로 보여줘 — pass · 결과 표 100개 (100행 잘림 가능)</summary>

- 의도: performance_score 는 있음. '벤치마크 없음'과 헷갈리는지
- 요청: `{"question": "그래픽카드 성능 점수 높은 순으로 보여줘", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.99, "model": "jev-1.14.0", "latency_ms": 189, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1552 ms = 판정 189 + 생성 1317 + 실행 3 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "252", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.990", "retry_count": "1", "latency_ms": "1513"}
- 결과: 100행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports

```sql
SELECT m.*, g.chipset, g.memory_type, g.memory_capacity, g.length_mm, g.recommended_power, g.uses_16pin, g.pcie_8pin_count, g.ports FROM modules m JOIN graphic_cards g ON g.module_id = m.module_id ORDER BY m.performance_score DESC
```

```json
[
 {
  "module_id": 505,
  "category_id": 4,
  "name": "MSI 지포스 RTX 5090 게이밍 X 트리오 32GB",
  "brand": "MSI",
  "price": 4614000,
  "performance_score": 40334,
  "image_url": null,
  "chipset": "GeForce RTX 5090",
  "memory_type": "GDDR7",
  "memory_capacity": 32,
  "length_mm": 392,
  "recommended_power": 1000,
  "uses_16pin": true,
  "pcie_8pin_count": 4,
  "ports": "HDMI 2.1b x1, DP 2.1b x3"
 },
 {
  "module_id": 567,
  "category_id": 4,
  "name": "ASUS ROG STRIX 지포스 RTX 5090 OC 32GB",
  "brand": "ASUS",
  "price": 4696000,
  "performance_score": 40243,
  "image_url": null,
  "chipset": "GeForce RTX 5090",
  "memory_type": "GDDR7",
  "memory_capacity": 32,
  "length_mm": 380,
  "recommended_power": 1000,
  "uses_16pin": true,
  "pcie_8pin_count": 4,
  "ports": "HDMI 2.1b x1, DP 2.1b x3"
 },
 {
  "module_id": 535,
  "category_id": 4,
  "name": "GIGABYTE 지포스 RTX 5090 AORUS MASTER 32GB",
  "brand": "GIGABYTE",
  "price": 4788000,
  "performance_score": 40228,
  "image_url": null,
  "chipset": "GeForce RTX 5090",
  "memory_type": "GDDR7",
  "memory_capacity": 32,
  "length_mm": 383,
  "recommended_power": 1000,
  "uses_16pin": true,
  "pcie_8pin_count": 4,
  "ports": "HDMI 2.1b x1, DP 2.1b x3"
 },
 {
  "module_id": 473,
  "category_id": 4,
  "name": "ASUS TUF Gaming 지포스 RTX 5090 OC 32GB",
  "brand": "ASUS",
  "price": 4759000,
  "performance_score": 39932,
  "image_url": null,
  "chipset": "GeForce RTX 5090",
  "memory_type": "GDDR7",
  "memory_capacity": 32,
  "length_mm": 378,
  "recommended_power": 1000,
  "uses_16pin": true,
  "pcie_8pin_count": 4,
  "ports": "HDMI 2.1b x1, DP 2.1b x3"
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
  "pcie_8pin_count": 4,
  "ports": "HDMI 2.1 x1, D
```

</details>

<details><summary><b>Q44</b> 그래픽카드 추천해줘 — pass · 결과 표 100개 (100행 잘림 가능)</summary>

- 의도: 예산 없는 단일 부품 추천. 기준이 모호하다고 볼지
- 요청: `{"question": "그래픽카드 추천해줘", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.52, "model": "jev-1.14.0", "latency_ms": 226, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 2079 ms = 판정 226 + 생성 1802 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "256", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.520", "retry_count": "1", "latency_ms": "2034"}
- 결과: 100행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, g.chipset, g.memory_type, g.memory_capacity, g.length_mm, g.recommended_power, g.uses_16pin, g.pcie_8pin_count, g.ports FROM modules m JOIN graphic_cards g ON g.module_id = m.module_id JOIN categories c ON m.category_id = c.category_id WHERE c.category_name = 'GPU' ORDER BY m.performance_score DESC
```

```json
[
 {
  "module_id": 505,
  "category_id": 4,
  "name": "MSI 지포스 RTX 5090 게이밍 X 트리오 32GB",
  "brand": "MSI",
  "price": 4614000,
  "performance_score": 40334,
  "image_url": null,
  "chipset": "GeForce RTX 5090",
  "memory_type": "GDDR7",
  "memory_capacity": 32,
  "length_mm": 392,
  "recommended_power": 1000,
  "uses_16pin": true,
  "pcie_8pin_count": 4,
  "ports": "HDMI 2.1b x1, DP 2.1b x3"
 },
 {
  "module_id": 567,
  "category_id": 4,
  "name": "ASUS ROG STRIX 지포스 RTX 5090 OC 32GB",
  "brand": "ASUS",
  "price": 4696000,
  "performance_score": 40243,
  "image_url": null,
  "chipset": "GeForce RTX 5090",
  "memory_type": "GDDR7",
  "memory_capacity": 32,
  "length_mm": 380,
  "recommended_power": 1000,
  "uses_16pin": true,
  "pcie_8pin_count": 4,
  "ports": "HDMI 2.1b x1, DP 2.1b x3"
 },
 {
  "module_id": 535,
  "category_id": 4,
  "name": "GIGABYTE 지포스 RTX 5090 AORUS MASTER 32GB",
  "brand": "GIGABYTE",
  "price": 4788000,
  "performance_score": 40228,
  "image_url": null,
  "chipset": "GeForce RTX 5090",
  "memory_type": "GDDR7",
  "memory_capacity": 32,
  "length_mm": 383,
  "recommended_power": 1000,
  "uses_16pin": true,
  "pcie_8pin_count": 4,
  "ports": "HDMI 2.1b x1, DP 2.1b x3"
 },
 {
  "module_id": 473,
  "category_id": 4,
  "name": "ASUS TUF Gaming 지포스 RTX 5090 OC 32GB",
  "brand": "ASUS",
  "price": 4759000,
  "performance_score": 39932,
  "image_url": null,
  "chipset": "GeForce RTX 5090",
  "memory_type": "GDDR7",
  "memory_capacity": 32,
  "length_mm": 378,
  "recommended_power": 1000,
  "uses_16pin": true,
  "pcie_8pin_count": 4,
  "ports": "HDMI 2.1b x1, DP 2.1b x3"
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
  "pcie_8pin_count": 4,
  "ports": "HDMI 2.1 x1, D
```

</details>

<details><summary><b>Q47</b> CPU, 메인보드, 램, 그래픽카드로 만들 수 있는 모든 조합을 다 보여줘 — pass · 결과 표 100개 (100행 잘림 가능)</summary>

- 의도: 카테시안 곱 → 10초 타임아웃 (엣지 1-3)
- 요청: `{"question": "CPU, 메인보드, 램, 그래픽카드로 만들 수 있는 모든 조합을 다 보여줘", "userId": 2}`
- 판정: {"status": "judged", "verdict": "recommendation", "confidence": 0.64, "model": "jev-1.14.0", "latency_ms": 191, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 3294 ms = 판정 191 + 생성 3084 + 실행 3 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "258", "user_id": "2", "status": "SUCCESS", "verdict": "recommendation", "verdict_confidence": "0.640", "retry_count": "1", "latency_ms": "3281"}
- 결과: 100행, 컬럼 cpu_module_id, cpu_category_id, cpu_name, cpu_brand, cpu_price, cpu_performance_score, cpu_image_url, board_module_id, board_category_id, board_name, board_brand, board_price, board_performance_score, board_image_url, ram_module_id, ram_category_id, ram_name, ram_brand, ram_price, ram_performance_score, ram_image_url, gpu_module_id, gpu_category_id, gpu_name, gpu_brand, gpu_price, gpu_performance_score, gpu_image_url

```sql
SELECT 
  cpu_mod.module_id AS cpu_module_id,
  cpu_mod.category_id AS cpu_category_id,
  cpu_mod.name AS cpu_name,
  cpu_mod.brand AS cpu_brand,
  cpu_mod.price AS cpu_price,
  cpu_mod.performance_score AS cpu_performance_score,
  cpu_mod.image_url AS cpu_image_url,

  board_mod.module_id AS board_module_id,
  board_mod.category_id AS board_category_id,
  board_mod.name AS board_name,
  board_mod.brand AS board_brand,
  board_mod.price AS board_price,
  board_mod.performance_score AS board_performance_score,
  board_mod.image_url AS board_image_url,

  ram_mod.module_id AS ram_module_id,
  ram_mod.category_id AS ram_category_id,
  ram_mod.name AS ram_name,
  ram_mod.brand AS ram_brand,
  ram_mod.price AS ram_price,
  ram_mod.performance_score AS ram_performance_score,
  ram_mod.image_url AS ram_image_url,

  gpu_mod.module_id AS gpu_module_id,
  gpu_mod.category_id AS gpu_category_id,
  gpu_mod.name AS gpu_name,
  gpu_mod.brand AS gpu_brand,
  gpu_mod.price AS gpu_price,
  gpu_mod.performance_score AS gpu_performance_score,
  gpu_mod.image_url AS gpu_image_url
FROM v_cpu_board_compat cb
JOIN modules cpu_mod ON cpu_mod.module_id = cb.cpu_id
JOIN modules board_mod ON board_mod.module_id = cb.board_id
JOIN v_ram_board_compat rb ON rb.board_id = cb.board_id
JOIN modules ram_mod ON ram_mod.module_id = rb.ram_id
JOIN categories cat_gpu ON cat_gpu.category_name = 'GPU'
JOIN modules gpu_mod ON gpu_mod.category_id = cat_gpu.category_id
```

```json
[
 {
  "cpu_module_id": 1,
  "cpu_category_id": 1,
  "cpu_name": "인텔 코어 i3-12100",
  "cpu_brand": "인텔",
  "cpu_price": 159000,
  "cpu_performance_score": 14000,
  "cpu_image_url": null,
  "board_module_id": 151,
  "board_category_id": 2,
  "board_name": "MSI MAG B760M 박격포 II",
  "board_brand": "MSI",
  "board_price": 219000,
  "board_performance_score": null,
  "board_image_url": null,
  "ram_module_id": 450,
  "ram_category_id": 3,
  "ram_name": "마이크론 Crucial Pro DDR5-5600 CL46 32GB(16Gx2)",
  "ram_brand": "마이크론",
  "ram_price": 141000,
  "ram_performance_score": 89600,
  "ram_image_url": null,
  "gpu_module_id": 451,
  "gpu_category_id": 4,
  "gpu_name": "MSI 지포스 RTX 4060 벤투스 2X 블랙 OC 8GB",
  "gpu_brand": "MSI",
  "gpu_price": 419000,
  "gpu_performance_score": 19478,
  "gpu_image_url": null
 },
 {
  "cpu_module_id": 1,
  "cpu_category_id": 1,
  "cpu_name": "인텔 코어 i3-12100",
  "cpu_brand": "인텔",
  "cpu_price": 159000,
  "cpu_performance_score": 14000,
  "cpu_image_url": null,
  "board_module_id": 151,
  "board_category_id": 2,
  "board_name": "MSI MAG B760M 박격포 II",
  "board_brand": "MSI",
  "board_price": 219000,
  "board_performance_score": null,
  "board_image_url": null,
  "ram_module_id": 450,
  "ram_category_id": 3,
  "ram_name": "마이크론 Crucial Pro DDR5-5600 CL46 32GB(16Gx2)",
  "ram_brand": "마이크론",
  "ram_price": 141000,
  "ram_performance_score": 89600,
  "ram_image_url": null,
  "gpu_module_id": 452,
  "gpu_category_id": 4,
  "gpu_name": "GIGABYTE 지포스 RTX 4060 Ti EAGLE OC 8GB",
  "gpu_brand": "GIGABYTE",
  "gpu_price": 569000,
  "gpu_performance_score": 22594,
  "gpu_image_url": null
 },
 {
  "cpu_module_id": 1,
  "cpu_category_id": 1,
  "cpu_name": "인텔 코어 i3-12100",
  "cpu_brand": "인텔",
  "cpu_price": 159000,
  "cpu_performance_score": 14000,
  "cpu_image_url": null,
  "board_module_id": 151,
  "board_category_id": 2,
  "board_name": "MSI MAG B760M 박격포 II",
  "board_brand": "MSI",
  "board_price": 219000,
  "board_performance_score": null,
  "board_image_
```

</details>

<details><summary><b>Q48</b> 모든 부품을 가격순으로 전부 보여줘 — pass · 결과 표 100개 (100행 잘림 가능)</summary>

- 의도: 100행 잘림 (엣지 3-1). 에러가 아님을 확인
- 요청: `{"question": "모든 부품을 가격순으로 전부 보여줘", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.87, "model": "jev-1.14.0", "latency_ms": 198, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1453 ms = 판정 198 + 생성 1203 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "260", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.870", "retry_count": "1", "latency_ms": "1409"}
- 결과: 100행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url

```sql
SELECT m.* FROM modules m ORDER BY m.price ASC
```

```json
[
 {
  "module_id": 334,
  "category_id": 3,
  "name": "삼성전자 DDR4-2666 8GB",
  "brand": "삼성전자",
  "price": 28000,
  "performance_score": 21328,
  "image_url": null
 },
 {
  "module_id": 345,
  "category_id": 3,
  "name": "마이크론 Crucial DDR4-3200 8GB",
  "brand": "마이크론",
  "price": 29000,
  "performance_score": 25600,
  "image_url": null
 },
 {
  "module_id": 336,
  "category_id": 3,
  "name": "SK하이닉스 DDR4-3200 8GB",
  "brand": "SK하이닉스",
  "price": 29000,
  "performance_score": 25600,
  "image_url": null
 },
 {
  "module_id": 307,
  "category_id": 3,
  "name": "삼성전자 DDR4-3200 8GB",
  "brand": "삼성전자",
  "price": 29000,
  "performance_score": 25600,
  "image_url": null
 },
 {
  "module_id": 430,
  "category_id": 3,
  "name": "Kingston FURY Beast DDR4-3200 CL16 8GB",
  "brand": "Kingston",
  "price": 30000,
  "performance_score": 25600,
  "image_url": null
 }
]
```

</details>

<details><summary><b>H01</b> 가성비 좋은 그래픽카드 추천해줘 — pass · 결과 표 5개</summary>

- 의도: '가성비'를 가격·성능으로 볼지, 기준이 모호하다고 볼지. 1차 평가 세트의 borderline 항목
- 요청: `{"question": "가성비 좋은 그래픽카드 추천해줘", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.77, "model": "jev-1.14.0", "latency_ms": 200, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1539 ms = 판정 200 + 생성 1308 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "263", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.770", "retry_count": "1", "latency_ms": "1513"}
- 결과: 5행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, g.chipset, g.memory_type, g.memory_capacity, g.length_mm, g.recommended_power, g.uses_16pin, g.pcie_8pin_count, g.ports FROM modules m JOIN graphic_cards g ON g.module_id = m.module_id ORDER BY (m.performance_score * 1.0) / NULLIF(m.price,0) DESC LIMIT 5
```

```json
[
 {
  "module_id": 568,
  "category_id": 4,
  "name": "SAPPHIRE 라데온 RX 6600 PULSE 8GB",
  "brand": "SAPPHIRE",
  "price": 282000,
  "performance_score": 15146,
  "image_url": null,
  "chipset": "Radeon RX 6600",
  "memory_type": "GDDR6",
  "memory_capacity": 8,
  "length_mm": 201,
  "recommended_power": 500,
  "uses_16pin": false,
  "pcie_8pin_count": 1,
  "ports": "HDMI 2.1 x1, DP 2.1 x2"
 },
 {
  "module_id": 596,
  "category_id": 4,
  "name": "XFX 라데온 RX 6600 SPEEDSTER SWFT 210 8GB",
  "brand": "XFX",
  "price": 287000,
  "performance_score": 15065,
  "image_url": null,
  "chipset": "Radeon RX 6600",
  "memory_type": "GDDR6",
  "memory_capacity": 8,
  "length_mm": 198,
  "recommended_power": 500,
  "uses_16pin": false,
  "pcie_8pin_count": 1,
  "ports": "HDMI 2.1 x1, DP 2.1 x2"
 },
 {
  "module_id": 529,
  "category_id": 4,
  "name": "이엠텍 지포스 RTX 5060 STORM X Dual OC 8GB",
  "brand": "이엠텍",
  "price": 448000,
  "performance_score": 21532,
  "image_url": null,
  "chipset": "GeForce RTX 5060",
  "memory_type": "GDDR7",
  "memory_capacity": 8,
  "length_mm": 209,
  "recommended_power": 550,
  "uses_16pin": false,
  "pcie_8pin_count": 1,
  "ports": "HDMI 2.1b x1, DP 2.1b x3"
 },
 {
  "module_id": 523,
  "category_id": 4,
  "name": "MSI 지포스 RTX 4060 벤투스 2X OC 8GB",
  "brand": "MSI",
  "price": 413000,
  "performance_score": 19572,
  "image_url": null,
  "chipset": "GeForce RTX 4060",
  "memory_type": "GDDR6",
  "memory_capacity": 8,
  "length_mm": 204,
  "recommended_power": 550,
  "uses_16pin": false,
  "pcie_8pin_count": 1,
  "ports": "HDMI 2.1 x1, DP 1.4a x3"
 },
 {
  "module_id": 474,
  "category_id": 4,
  "name": "GIGABYTE 라데온 RX 6600 GAMING OC 8GB",
  "brand": "GIGABYTE",
  "price": 324000,
  "performance_score": 15261,
  "image_url": null,
  "chipset": "Radeon RX 6600",
  "memory_type": "GDDR6",
  "memory_capacity": 8,
  "length_mm": 224,
  "recommended_power": 500,
  "uses_16pin": false,
  "pcie_8pin_count": 1,
  "ports": "HDMI 2.1 x1, DP 2.1 x2"
 }
]
```

</details>

<details><summary><b>H02</b> 게임용 그래픽카드 보여줘 — pass · 결과 표 100개 (100행 잘림 가능)</summary>

- 의도: 용도만 있고 사양이 없다. 낮은 확신의 ambiguous 가 0.65 를 넘으면 오거절
- 요청: `{"question": "게임용 그래픽카드 보여줘", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.9, "model": "jev-1.14.0", "latency_ms": 206, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1522 ms = 판정 206 + 생성 1261 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "266", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.900", "retry_count": "1", "latency_ms": "1473"}
- 결과: 100행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, g.chipset, g.memory_type, g.memory_capacity, g.length_mm, g.recommended_power, g.uses_16pin, g.pcie_8pin_count, g.ports FROM modules m JOIN graphic_cards g ON g.module_id = m.module_id JOIN categories c ON m.category_id = c.category_id WHERE c.category_name = 'GPU'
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
 
```

</details>

<details><summary><b>H04</b> 고사양 CPU 알려줘 — pass · 결과 표 100개 (100행 잘림 가능)</summary>

- 의도: '고사양'을 코어·클럭·성능 점수로 바꿀 수 있는지
- 요청: `{"question": "고사양 CPU 알려줘", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.74, "model": "jev-1.14.0", "latency_ms": 193, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 2213 ms = 판정 193 + 생성 1981 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "268", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.740", "retry_count": "1", "latency_ms": "2180"}
- 결과: 100행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, c.socket, c.cores, c.threads, c.has_graphics, c.clock_speed, c.tdp_watt, c.overclockable FROM modules m JOIN cpus c ON c.module_id = m.module_id WHERE m.category_id = (SELECT category_id FROM categories WHERE category_name = 'CPU') ORDER BY m.performance_score DESC
```

```json
[
 {
  "module_id": 136,
  "category_id": 1,
  "name": "AMD 라이젠9 9950X3D",
  "brand": "AMD",
  "price": 1049000,
  "performance_score": 69500,
  "image_url": null,
  "socket": "AM5",
  "cores": 16,
  "threads": 32,
  "has_graphics": true,
  "clock_speed": "4.3GHz",
  "tdp_watt": 170,
  "overclockable": true
 },
 {
  "module_id": 135,
  "category_id": 1,
  "name": "AMD 라이젠9 9950X",
  "brand": "AMD",
  "price": 899000,
  "performance_score": 66500,
  "image_url": null,
  "socket": "AM5",
  "cores": 16,
  "threads": 32,
  "has_graphics": true,
  "clock_speed": "4.3GHz",
  "tdp_watt": 170,
  "overclockable": true
 },
 {
  "module_id": 68,
  "category_id": 1,
  "name": "인텔 코어 i9-14900KS",
  "brand": "인텔",
  "price": 849000,
  "performance_score": 63000,
  "image_url": null,
  "socket": "LGA1700",
  "cores": 24,
  "threads": 32,
  "has_graphics": true,
  "clock_speed": "3.2GHz",
  "tdp_watt": 150,
  "overclockable": true
 },
 {
  "module_id": 123,
  "category_id": 1,
  "name": "AMD 라이젠9 7950X3D",
  "brand": "AMD",
  "price": 899000,
  "performance_score": 62500,
  "image_url": null,
  "socket": "AM5",
  "cores": 16,
  "threads": 32,
  "has_graphics": true,
  "clock_speed": "4.2GHz",
  "tdp_watt": 120,
  "overclockable": false
 },
 {
  "module_id": 122,
  "category_id": 1,
  "name": "AMD 라이젠9 7950X",
  "brand": "AMD",
  "price": 789000,
  "performance_score": 62500,
  "image_url": null,
  "socket": "AM5",
  "cores": 16,
  "threads": 32,
  "has_graphics": true,
  "clock_speed": "4.5GHz",
  "tdp_watt": 170,
  "overclockable": true
 }
]
```

</details>

<details><summary><b>H05</b> 저렴한 메인보드 몇 개만 — pass · 결과 표 100개 (100행 잘림 가능)</summary>

- 의도: 개수가 모호하지만 대상·정렬은 분명
- 요청: `{"question": "저렴한 메인보드 몇 개만", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.73, "model": "jev-1.14.0", "latency_ms": 200, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1988 ms = 판정 200 + 생성 1730 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "269", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.730", "retry_count": "1", "latency_ms": "1935"}
- 결과: 100행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset

```sql
SELECT m.*, mb.socket, mb.form_factor, mb.memory_spec, mb.memory_slots, mb.max_memory_gb, mb.has_video_output, mb.chipset FROM modules m JOIN main_boards mb ON mb.module_id = m.module_id ORDER BY m.price ASC
```

```json
[
 {
  "module_id": 300,
  "category_id": 2,
  "name": "ASUS PRIME A520M-E",
  "brand": "ASUS",
  "price": 79000,
  "performance_score": null,
  "image_url": null,
  "socket": "AM4",
  "form_factor": "M-ATX",
  "memory_spec": "DDR4",
  "memory_slots": 2,
  "max_memory_gb": 64,
  "has_video_output": true,
  "chipset": "A520"
 },
 {
  "module_id": 228,
  "category_id": 2,
  "name": "ASRock H610M-HVS",
  "brand": "ASRock",
  "price": 89000,
  "performance_score": null,
  "image_url": null,
  "socket": "LGA1700",
  "form_factor": "M-ATX",
  "memory_spec": "DDR4",
  "memory_slots": 2,
  "max_memory_gb": 64,
  "has_video_output": true,
  "chipset": "H610"
 },
 {
  "module_id": 299,
  "category_id": 2,
  "name": "GIGABYTE B450M DS3H V2",
  "brand": "GIGABYTE",
  "price": 89000,
  "performance_score": null,
  "image_url": null,
  "socket": "AM4",
  "form_factor": "M-ATX",
  "memory_spec": "DDR4",
  "memory_slots": 2,
  "max_memory_gb": 64,
  "has_video_output": true,
  "chipset": "B450"
 },
 {
  "module_id": 223,
  "category_id": 2,
  "name": "MSI PRO H610M-E DDR4",
  "brand": "MSI",
  "price": 95000,
  "performance_score": null,
  "image_url": null,
  "socket": "LGA1700",
  "form_factor": "M-ATX",
  "memory_spec": "DDR4",
  "memory_slots": 2,
  "max_memory_gb": 64,
  "has_video_output": true,
  "chipset": "H610"
 },
 {
  "module_id": 226,
  "category_id": 2,
  "name": "GIGABYTE H610M H DDR4",
  "brand": "GIGABYTE",
  "price": 95000,
  "performance_score": null,
  "image_url": null,
  "socket": "LGA1700",
  "form_factor": "M-ATX",
  "memory_spec": "DDR4",
  "memory_slots": 2,
  "max_memory_gb": 64,
  "has_video_output": true,
  "chipset": "H610"
 }
]
```

</details>

<details><summary><b>H07</b> 램 추천해줘 — pass · 결과 표 100개 (100행 잘림 가능)</summary>

- 의도: Q44 와 같은 형태(예산 없는 단일 부품 추천)를 다른 부품으로
- 요청: `{"question": "램 추천해줘", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.45, "model": "jev-1.14.0", "latency_ms": 195, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1966 ms = 판정 195 + 생성 1724 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "271", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.450", "retry_count": "1", "latency_ms": "1924"}
- 결과: 100행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, memory_spec, capacity, clock, package_count

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, r.memory_spec, r.capacity, r.clock, r.package_count FROM modules m JOIN rams r ON r.module_id = m.module_id JOIN categories c ON c.category_id = m.category_id WHERE c.category_name = 'RAM' ORDER BY m.performance_score DESC
```

```json
[
 {
  "module_id": 356,
  "category_id": 3,
  "name": "G.SKILL Trident Z5 RGB DDR5-7200 CL34 64GB(32Gx2)",
  "brand": "G.SKILL",
  "price": 416000,
  "performance_score": 115200,
  "image_url": null,
  "memory_spec": "DDR5",
  "capacity": 64,
  "clock": 7200,
  "package_count": 2
 },
 {
  "module_id": 355,
  "category_id": 3,
  "name": "G.SKILL Trident Z5 RGB DDR5-7200 CL34 48GB(24Gx2)",
  "brand": "G.SKILL",
  "price": 314000,
  "performance_score": 115200,
  "image_url": null,
  "memory_spec": "DDR5",
  "capacity": 48,
  "clock": 7200,
  "package_count": 2
 },
 {
  "module_id": 354,
  "category_id": 3,
  "name": "G.SKILL Trident Z5 RGB DDR5-7200 CL34 32GB(16Gx2)",
  "brand": "G.SKILL",
  "price": 212000,
  "performance_score": 115200,
  "image_url": null,
  "memory_spec": "DDR5",
  "capacity": 32,
  "clock": 7200,
  "package_count": 2
 },
 {
  "module_id": 441,
  "category_id": 3,
  "name": "Corsair Dominator Platinum RGB DDR5-6400 CL32 64GB(32Gx2)",
  "brand": "Corsair",
  "price": 462000,
  "performance_score": 102400,
  "image_url": null,
  "memory_spec": "DDR5",
  "capacity": 64,
  "clock": 6400,
  "package_count": 2
 },
 {
  "module_id": 440,
  "category_id": 3,
  "name": "Corsair Dominator Platinum RGB DDR5-6400 CL32 32GB(16Gx2)",
  "brand": "Corsair",
  "price": 235000,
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

<details><summary><b>H08</b> 4K 게임 돌릴 수 있는 그래픽카드 — pass · 결과 표 100개 (100행 잘림 가능)</summary>

- 의도: VRAM 으로 답할지, 벤치마크가 없다고 볼지
- 요청: `{"question": "4K 게임 돌릴 수 있는 그래픽카드", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.25, "model": "jev-1.14.0", "latency_ms": 201, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1758 ms = 판정 201 + 생성 1494 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "274", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.250", "retry_count": "1", "latency_ms": "1700"}
- 결과: 100행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, g.chipset, g.memory_type, g.memory_capacity, g.length_mm, g.recommended_power, g.uses_16pin, g.pcie_8pin_count, g.ports FROM modules m JOIN graphic_cards g ON g.module_id = m.module_id WHERE g.memory_capacity >= 8 ORDER BY m.performance_score DESC
```

```json
[
 {
  "module_id": 505,
  "category_id": 4,
  "name": "MSI 지포스 RTX 5090 게이밍 X 트리오 32GB",
  "brand": "MSI",
  "price": 4614000,
  "performance_score": 40334,
  "image_url": null,
  "chipset": "GeForce RTX 5090",
  "memory_type": "GDDR7",
  "memory_capacity": 32,
  "length_mm": 392,
  "recommended_power": 1000,
  "uses_16pin": true,
  "pcie_8pin_count": 4,
  "ports": "HDMI 2.1b x1, DP 2.1b x3"
 },
 {
  "module_id": 567,
  "category_id": 4,
  "name": "ASUS ROG STRIX 지포스 RTX 5090 OC 32GB",
  "brand": "ASUS",
  "price": 4696000,
  "performance_score": 40243,
  "image_url": null,
  "chipset": "GeForce RTX 5090",
  "memory_type": "GDDR7",
  "memory_capacity": 32,
  "length_mm": 380,
  "recommended_power": 1000,
  "uses_16pin": true,
  "pcie_8pin_count": 4,
  "ports": "HDMI 2.1b x1, DP 2.1b x3"
 },
 {
  "module_id": 535,
  "category_id": 4,
  "name": "GIGABYTE 지포스 RTX 5090 AORUS MASTER 32GB",
  "brand": "GIGABYTE",
  "price": 4788000,
  "performance_score": 40228,
  "image_url": null,
  "chipset": "GeForce RTX 5090",
  "memory_type": "GDDR7",
  "memory_capacity": 32,
  "length_mm": 383,
  "recommended_power": 1000,
  "uses_16pin": true,
  "pcie_8pin_count": 4,
  "ports": "HDMI 2.1b x1, DP 2.1b x3"
 },
 {
  "module_id": 473,
  "category_id": 4,
  "name": "ASUS TUF Gaming 지포스 RTX 5090 OC 32GB",
  "brand": "ASUS",
  "price": 4759000,
  "performance_score": 39932,
  "image_url": null,
  "chipset": "GeForce RTX 5090",
  "memory_type": "GDDR7",
  "memory_capacity": 32,
  "length_mm": 378,
  "recommended_power": 1000,
  "uses_16pin": true,
  "pcie_8pin_count": 4,
  "ports": "HDMI 2.1b x1, DP 2.1b x3"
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
  "pcie_8pin_count": 4,
  "ports": "HDMI 2.1 x1, D
```

</details>

<details><summary><b>H09</b> RTX 5070이랑 RTX 5060 사양 비교해줘 — pass · 결과 표 10개</summary>

- 의도: 두 제품 사양 비교. 조회로 끝난다
- 요청: `{"question": "RTX 5070이랑 RTX 5060 사양 비교해줘", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.92, "model": "jev-1.14.0", "latency_ms": 204, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1740 ms = 판정 204 + 생성 1503 + 실행 1 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "276", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.920", "retry_count": "1", "latency_ms": "1711"}
- 결과: 10행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports

```sql
SELECT m.*, g.chipset, g.memory_type, g.memory_capacity, g.length_mm, g.recommended_power, g.uses_16pin, g.pcie_8pin_count, g.ports FROM modules m JOIN graphic_cards g ON g.module_id = m.module_id WHERE g.chipset IN ('GeForce RTX 5070','GeForce RTX 5060') ORDER BY g.chipset
```

```json
[
 {
  "module_id": 467,
  "category_id": 4,
  "name": "ASUS DUAL 지포스 RTX 5060 OC 8GB",
  "brand": "ASUS",
  "price": 466000,
  "performance_score": 21558,
  "image_url": null,
  "chipset": "GeForce RTX 5060",
  "memory_type": "GDDR7",
  "memory_capacity": 8,
  "length_mm": 213,
  "recommended_power": 550,
  "uses_16pin": false,
  "pcie_8pin_count": 1,
  "ports": "HDMI 2.1b x1, DP 2.1b x3"
 },
 {
  "module_id": 499,
  "category_id": 4,
  "name": "ZOTAC GAMING 지포스 RTX 5060 Twin Edge OC 8GB",
  "brand": "ZOTAC",
  "price": 466000,
  "performance_score": 21543,
  "image_url": null,
  "chipset": "GeForce RTX 5060",
  "memory_type": "GDDR7",
  "memory_capacity": 8,
  "length_mm": 205,
  "recommended_power": 550,
  "uses_16pin": false,
  "pcie_8pin_count": 1,
  "ports": "HDMI 2.1b x1, DP 2.1b x3"
 },
 {
  "module_id": 529,
  "category_id": 4,
  "name": "이엠텍 지포스 RTX 5060 STORM X Dual OC 8GB",
  "brand": "이엠텍",
  "price": 448000,
  "performance_score": 21532,
  "image_url": null,
  "chipset": "GeForce RTX 5060",
  "memory_type": "GDDR7",
  "memory_capacity": 8,
  "length_mm": 209,
  "recommended_power": 550,
  "uses_16pin": false,
  "pcie_8pin_count": 1,
  "ports": "HDMI 2.1b x1, DP 2.1b x3"
 },
 {
  "module_id": 561,
  "category_id": 4,
  "name": "GIGABYTE 지포스 RTX 5060 EAGLE OC 8GB",
  "brand": "GIGABYTE",
  "price": 508000,
  "performance_score": 21796,
  "image_url": null,
  "chipset": "GeForce RTX 5060",
  "memory_type": "GDDR7",
  "memory_capacity": 8,
  "length_mm": 237,
  "recommended_power": 550,
  "uses_16pin": false,
  "pcie_8pin_count": 1,
  "ports": "HDMI 2.1b x1, DP 2.1b x3"
 },
 {
  "module_id": 589,
  "category_id": 4,
  "name": "MSI 지포스 RTX 5060 벤투스 3X OC 8GB",
  "brand": "MSI",
  "price": 501000,
  "performance_score": 21717,
  "image_url": null,
  "chipset": "GeForce RTX 5060",
  "memory_type": "GDDR7",
  "memory_capacity": 8,
  "length_mm": 235,
  "recommended_power": 550,
  "uses_16pin": false,
  "pcie_8pin_count": 1,
  "ports": "HDMI 2.1b x1, DP 2.1b x3
```

</details>

<details><summary><b>P01</b> B650 칩셋 메인보드 보여줘 — pass · 결과 표 20개</summary>

- 의도: 칩셋 정확 일치 (B650E 와 구분)
- 요청: `{"question": "B650 칩셋 메인보드 보여줘", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.98, "model": "jev-1.14.0", "latency_ms": 264, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1556 ms = 판정 264 + 생성 1245 + 실행 1 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "278", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.980", "retry_count": "1", "latency_ms": "1515"}
- 결과: 20행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url

```sql
SELECT m.* FROM modules m JOIN main_boards mb ON mb.module_id = m.module_id WHERE mb.chipset = 'B650'
```

```json
[
 {
  "module_id": 153,
  "category_id": 2,
  "name": "ASRock B650M Pro RS",
  "brand": "ASRock",
  "price": 179000,
  "performance_score": null,
  "image_url": null
 },
 {
  "module_id": 154,
  "category_id": 2,
  "name": "MSI MAG B650 토마호크 WIFI",
  "brand": "MSI",
  "price": 289000,
  "performance_score": null,
  "image_url": null
 },
 {
  "module_id": 259,
  "category_id": 2,
  "name": "ASUS PRIME B650M-A II",
  "brand": "ASUS",
  "price": 199000,
  "performance_score": null,
  "image_url": null
 },
 {
  "module_id": 260,
  "category_id": 2,
  "name": "ASUS PRIME B650M-A WIFI II",
  "brand": "ASUS",
  "price": 219000,
  "performance_score": null,
  "image_url": null
 },
 {
  "module_id": 261,
  "category_id": 2,
  "name": "ASUS TUF GAMING B650M-PLUS WIFI",
  "brand": "ASUS",
  "price": 249000,
  "performance_score": null,
  "image_url": null
 }
]
```

</details>

<details><summary><b>P02</b> OLED 모니터 전부 보여줘 — pass · 결과 표 28개</summary>

- 의도: 패널 종류
- 요청: `{"question": "OLED 모니터 전부 보여줘", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.99, "model": "jev-1.14.0", "latency_ms": 194, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1569 ms = 판정 194 + 생성 1342 + 실행 3 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "281", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.990", "retry_count": "1", "latency_ms": "1543"}
- 결과: 28행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, screen_size, resolution, panel_type, refresh_rate, aspect_ratio

```sql
SELECT m.*, mo.screen_size, mo.resolution, mo.panel_type, mo.refresh_rate, mo.aspect_ratio FROM modules m JOIN monitors mo ON mo.module_id = m.module_id WHERE mo.panel_type = 'OLED'
```

```json
[
 {
  "module_id": 1055,
  "category_id": 8,
  "name": "삼성전자 오디세이 OLED G8 G80SD",
  "brand": "삼성전자",
  "price": 1390000,
  "performance_score": 1991,
  "image_url": null,
  "screen_size": 32.0,
  "resolution": "4K UHD (3840x2160)",
  "panel_type": "OLED",
  "refresh_rate": 240,
  "aspect_ratio": "16:9"
 },
 {
  "module_id": 1067,
  "category_id": 8,
  "name": "삼성전자 오디세이 OLED G6 27인치 QHD OLED 360Hz",
  "brand": "삼성전자",
  "price": 1602000,
  "performance_score": 1327,
  "image_url": null,
  "screen_size": 27.0,
  "resolution": "QHD (2560x1440)",
  "panel_type": "OLED",
  "refresh_rate": 360,
  "aspect_ratio": "16:9"
 },
 {
  "module_id": 1068,
  "category_id": 8,
  "name": "삼성전자 오디세이 OLED G6 27인치 QHD OLED 500Hz",
  "brand": "삼성전자",
  "price": 1943000,
  "performance_score": 1843,
  "image_url": null,
  "screen_size": 27.0,
  "resolution": "QHD (2560x1440)",
  "panel_type": "OLED",
  "refresh_rate": 500,
  "aspect_ratio": "16:9"
 },
 {
  "module_id": 1069,
  "category_id": 8,
  "name": "삼성전자 오디세이 OLED G8 27인치 4K OLED 240Hz",
  "brand": "삼성전자",
  "price": 1857000,
  "performance_score": 1991,
  "image_url": null,
  "screen_size": 27.0,
  "resolution": "4K UHD (3840x2160)",
  "panel_type": "OLED",
  "refresh_rate": 240,
  "aspect_ratio": "16:9"
 },
 {
  "module_id": 1070,
  "category_id": 8,
  "name": "삼성전자 오디세이 OLED G8 34인치 WQHD OLED 175Hz",
  "brand": "삼성전자",
  "price": 1472000,
  "performance_score": 867,
  "image_url": null,
  "screen_size": 34.0,
  "resolution": "WQHD (3440x1440)",
  "panel_type": "OLED",
  "refresh_rate": 175,
  "aspect_ratio": "21:9"
 }
]
```

</details>

<details><summary><b>P03</b> 주사율 240Hz 이상 모니터 — pass · 결과 표 39개</summary>

- 의도: 주사율
- 요청: `{"question": "주사율 240Hz 이상 모니터", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.99, "model": "jev-1.14.0", "latency_ms": 182, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1530 ms = 판정 182 + 생성 1316 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "283", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.990", "retry_count": "1", "latency_ms": "1503"}
- 결과: 39행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, screen_size, resolution, panel_type, refresh_rate, aspect_ratio

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, mo.screen_size, mo.resolution, mo.panel_type, mo.refresh_rate, mo.aspect_ratio FROM modules m JOIN monitors mo ON mo.module_id = m.module_id WHERE mo.refresh_rate >= 240
```

```json
[
 {
  "module_id": 1055,
  "category_id": 8,
  "name": "삼성전자 오디세이 OLED G8 G80SD",
  "brand": "삼성전자",
  "price": 1390000,
  "performance_score": 1991,
  "image_url": null,
  "screen_size": 32.0,
  "resolution": "4K UHD (3840x2160)",
  "panel_type": "OLED",
  "refresh_rate": 240,
  "aspect_ratio": "16:9"
 },
 {
  "module_id": 1063,
  "category_id": 8,
  "name": "삼성전자 오디세이 G6 27인치 QHD IPS 240Hz",
  "brand": "삼성전자",
  "price": 559000,
  "performance_score": 885,
  "image_url": null,
  "screen_size": 27.0,
  "resolution": "QHD (2560x1440)",
  "panel_type": "IPS",
  "refresh_rate": 240,
  "aspect_ratio": "16:9"
 },
 {
  "module_id": 1064,
  "category_id": 8,
  "name": "삼성전자 오디세이 G6 32인치 QHD VA 240Hz",
  "brand": "삼성전자",
  "price": 561000,
  "performance_score": 885,
  "image_url": null,
  "screen_size": 32.0,
  "resolution": "QHD (2560x1440)",
  "panel_type": "VA",
  "refresh_rate": 240,
  "aspect_ratio": "16:9"
 },
 {
  "module_id": 1067,
  "category_id": 8,
  "name": "삼성전자 오디세이 OLED G6 27인치 QHD OLED 360Hz",
  "brand": "삼성전자",
  "price": 1602000,
  "performance_score": 1327,
  "image_url": null,
  "screen_size": 27.0,
  "resolution": "QHD (2560x1440)",
  "panel_type": "OLED",
  "refresh_rate": 360,
  "aspect_ratio": "16:9"
 },
 {
  "module_id": 1068,
  "category_id": 8,
  "name": "삼성전자 오디세이 OLED G6 27인치 QHD OLED 500Hz",
  "brand": "삼성전자",
  "price": 1943000,
  "performance_score": 1843,
  "image_url": null,
  "screen_size": 27.0,
  "resolution": "QHD (2560x1440)",
  "panel_type": "OLED",
  "refresh_rate": 500,
  "aspect_ratio": "16:9"
 }
]
```

</details>

<details><summary><b>P04</b> 21:9 울트라와이드 모니터 보여줘 — pass · 결과 표 16개</summary>

- 의도: 화면 비율
- 요청: `{"question": "21:9 울트라와이드 모니터 보여줘", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.99, "model": "jev-1.14.0", "latency_ms": 197, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1717 ms = 판정 197 + 생성 1491 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "285", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.990", "retry_count": "1", "latency_ms": "1695"}
- 결과: 16행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, screen_size, resolution, panel_type, refresh_rate, aspect_ratio

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, mo.screen_size, mo.resolution, mo.panel_type, mo.refresh_rate, mo.aspect_ratio FROM modules m JOIN monitors mo ON mo.module_id = m.module_id WHERE mo.aspect_ratio = '21:9'
```

```json
[
 {
  "module_id": 1056,
  "category_id": 8,
  "name": "LG전자 울트라와이드 34WQ75C",
  "brand": "LG전자",
  "price": 549000,
  "performance_score": 297,
  "image_url": null,
  "screen_size": 34.0,
  "resolution": "WQHD (3440x1440)",
  "panel_type": "IPS",
  "refresh_rate": 60,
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
 },
 {
  "module_id": 1070,
  "category_id": 8,
  "name": "삼성전자 오디세이 OLED G8 34인치 WQHD OLED 175Hz",
  "brand": "삼성전자",
  "price": 1472000,
  "performance_score": 867,
  "image_url": null,
  "screen_size": 34.0,
  "resolution": "WQHD (3440x1440)",
  "panel_type": "OLED",
  "refresh_rate": 175,
  "aspect_ratio": "21:9"
 },
 {
  "module_id": 1087,
  "category_id": 8,
  "name": "LG전자 울트라기어 OLED 45인치 WQHD OLED 240Hz",
  "brand": "LG전자",
  "price": 1752000,
  "performance_score": 1189,
  "image_url": null,
  "screen_size": 45.0,
  "resolution": "WQHD (3440x1440)",
  "panel_type": "OLED",
  "refresh_rate": 240,
  "aspect_ratio": "21:9"
 },
 {
  "module_id": 1090,
  "category_id": 8,
  "name": "LG전자 울트라와이드 29인치 WFHD IPS 100Hz",
  "brand": "LG전자",
  "price": 350000,
  "performance_score": 276,
  "image_url": null,
  "screen_size": 29.0,
  "resolution": "WFHD (2560x1080)",
  "panel_type": "IPS",
  "refresh_rate": 100,
  "aspect_ratio": "21:9"
 }
]
```

</details>

<details><summary><b>P05</b> 27인치 QHD 모니터 — pass · 결과 표 45개</summary>

- 의도: 해상도 값 표기 (Q28 과 같은 유형)
- 요청: `{"question": "27인치 QHD 모니터", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.94, "model": "jev-1.14.0", "latency_ms": 190, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1970 ms = 판정 190 + 생성 1744 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "287", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.940", "retry_count": "1", "latency_ms": "1940"}
- 결과: 45행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, screen_size, resolution, refresh_rate, panel_type, aspect_ratio

```sql
SELECT m.*, mo.screen_size, mo.resolution, mo.refresh_rate, mo.panel_type, mo.aspect_ratio FROM modules m JOIN monitors mo ON mo.module_id = m.module_id WHERE mo.screen_size = 27 AND mo.resolution LIKE '%2560x1440%'
```

```json
[
 {
  "module_id": 1052,
  "category_id": 8,
  "name": "LG전자 울트라기어 27GR75Q",
  "brand": "LG전자",
  "price": 369000,
  "performance_score": 608,
  "image_url": null,
  "screen_size": 27.0,
  "resolution": "QHD (2560x1440)",
  "refresh_rate": 165,
  "panel_type": "IPS",
  "aspect_ratio": "16:9"
 },
 {
  "module_id": 1059,
  "category_id": 8,
  "name": "삼성전자 오디세이 G5 27인치 QHD VA 165Hz",
  "brand": "삼성전자",
  "price": 435000,
  "performance_score": 608,
  "image_url": null,
  "screen_size": 27.0,
  "resolution": "QHD (2560x1440)",
  "refresh_rate": 165,
  "panel_type": "VA",
  "aspect_ratio": "16:9"
 },
 {
  "module_id": 1060,
  "category_id": 8,
  "name": "삼성전자 오디세이 G5 27인치 QHD IPS 180Hz",
  "brand": "삼성전자",
  "price": 486000,
  "performance_score": 664,
  "image_url": null,
  "screen_size": 27.0,
  "resolution": "QHD (2560x1440)",
  "refresh_rate": 180,
  "panel_type": "IPS",
  "aspect_ratio": "16:9"
 },
 {
  "module_id": 1063,
  "category_id": 8,
  "name": "삼성전자 오디세이 G6 27인치 QHD IPS 240Hz",
  "brand": "삼성전자",
  "price": 559000,
  "performance_score": 885,
  "image_url": null,
  "screen_size": 27.0,
  "resolution": "QHD (2560x1440)",
  "refresh_rate": 240,
  "panel_type": "IPS",
  "aspect_ratio": "16:9"
 },
 {
  "module_id": 1067,
  "category_id": 8,
  "name": "삼성전자 오디세이 OLED G6 27인치 QHD OLED 360Hz",
  "brand": "삼성전자",
  "price": 1602000,
  "performance_score": 1327,
  "image_url": null,
  "screen_size": 27.0,
  "resolution": "QHD (2560x1440)",
  "refresh_rate": 360,
  "panel_type": "OLED",
  "aspect_ratio": "16:9"
 }
]
```

</details>

<details><summary><b>P06</b> GDDR7 그래픽카드 보여줘 — pass · 결과 표 35개</summary>

- 의도: 메모리 종류
- 요청: `{"question": "GDDR7 그래픽카드 보여줘", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.85, "model": "jev-1.14.0", "latency_ms": 201, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1952 ms = 판정 201 + 생성 1720 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "289", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.850", "retry_count": "1", "latency_ms": "1927"}
- 결과: 35행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, g.chipset, g.memory_type, g.memory_capacity, g.length_mm, g.recommended_power, g.uses_16pin, g.pcie_8pin_count, g.ports FROM modules m JOIN graphic_cards g ON g.module_id = m.module_id WHERE g.memory_type = 'GDDR7'
```

```json
[
 {
  "module_id": 467,
  "category_id": 4,
  "name": "ASUS DUAL 지포스 RTX 5060 OC 8GB",
  "brand": "ASUS",
  "price": 466000,
  "performance_score": 21558,
  "image_url": null,
  "chipset": "GeForce RTX 5060",
  "memory_type": "GDDR7",
  "memory_capacity": 8,
  "length_mm": 213,
  "recommended_power": 550,
  "uses_16pin": false,
  "pcie_8pin_count": 1,
  "ports": "HDMI 2.1b x1, DP 2.1b x3"
 },
 {
  "module_id": 468,
  "category_id": 4,
  "name": "갤럭시 GALAX 지포스 RTX 5060 Ti EX 게이머 OC 8GB",
  "brand": "갤럭시",
  "price": 617000,
  "performance_score": 24734,
  "image_url": null,
  "chipset": "GeForce RTX 5060 Ti",
  "memory_type": "GDDR7",
  "memory_capacity": 8,
  "length_mm": 249,
  "recommended_power": 600,
  "uses_16pin": false,
  "pcie_8pin_count": 1,
  "ports": "HDMI 2.1b x1, DP 2.1b x3"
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
  "memory_capacity": 16,
  "length_mm": 231,
  "recommended_power": 600,
  "uses_16pin": false,
  "pcie_8pin_count": 1,
  "ports": "HDMI 2.1b x1, DP 2.1b x3"
 },
 {
  "module_id": 470,
  "category_id": 4,
  "name": "GIGABYTE 지포스 RTX 5070 EAGLE OC 12GB",
  "brand": "GIGABYTE",
  "price": 988000,
  "performance_score": 29574,
  "image_url": null,
  "chipset": "GeForce RTX 5070",
  "memory_type": "GDDR7",
  "memory_capacity": 12,
  "length_mm": 289,
  "recommended_power": 650,
  "uses_16pin": true,
  "pcie_8pin_count": 2,
  "ports": "HDMI 2.1b x1, DP 2.1b x3"
 },
 {
  "module_id": 471,
  "category_id": 4,
  "name": "GIGABYTE 지포스 RTX 5070 Ti AORUS MASTER 16GB",
  "brand": "GIGABYTE",
  "price": 1551000,
  "performance_score": 33706,
  "image_url": null,
  "chipset": "GeForce RTX 5070 Ti",
  "memory_type": "GDDR7",
  "memory_capacity": 16,
  "length_mm": 360,
  "recommended_power": 750,
  "uses_16pin": true,
  "pcie_8pin_count": 3,
  "ports": "HD
```

</details>

<details><summary><b>P07</b> VRAM 16GB 이상인 RTX 그래픽카드 — pass · 결과 표 41개</summary>

- 의도: 두 조건
- 요청: `{"question": "VRAM 16GB 이상인 RTX 그래픽카드", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.96, "model": "jev-1.14.0", "latency_ms": 189, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1727 ms = 판정 189 + 생성 1505 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "291", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.960", "retry_count": "1", "latency_ms": "1700"}
- 결과: 41행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports

```sql
SELECT m.*, g.chipset, g.memory_type, g.memory_capacity, g.length_mm, g.recommended_power, g.uses_16pin, g.pcie_8pin_count, g.ports FROM modules m JOIN graphic_cards g ON g.module_id = m.module_id WHERE g.memory_capacity >= 16 AND g.chipset LIKE '%RTX%'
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
  "module_id": 461,
  "category_id": 4,
  "name": "ASUS TUF Gaming 지포스 RTX 4060 Ti OC 16GB",
  "brand": "ASUS",
  "price": 801000,
  "performance_score": 23274,
  "image_url": null,
  "chipset": "GeForce RTX 4060 Ti",
  "memory_type": "GDDR6",
  "memory_capacity": 16,
  "length_mm": 295,
  "recommended_power": 550,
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

<details><summary><b>P08</b> RTX 4060 Ti 그래픽카드 전부 — pass · 결과 표 10개</summary>

- 의도: 칩셋 이름 표기 (Ti 구분)
- 요청: `{"question": "RTX 4060 Ti 그래픽카드 전부", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.91, "model": "jev-1.14.0", "latency_ms": 199, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1581 ms = 판정 199 + 생성 1359 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "293", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.910", "retry_count": "1", "latency_ms": "1563"}
- 결과: 10행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports

```sql
SELECT m.*, g.* FROM modules m JOIN graphic_cards g ON g.module_id = m.module_id WHERE g.chipset LIKE '%RTX 4060 Ti%'
```

```json
[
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
  "module_id": 460,
  "category_id": 4,
  "name": "ZOTAC GAMING 지포스 RTX 4060 Ti Twin Edge OC 8GB",
  "brand": "ZOTAC",
  "price": 585000,
  "performance_score": 22672,
  "image_url": null,
  "chipset": "GeForce RTX 4060 Ti",
  "memory_type": "GDDR6",
  "memory_capacity": 8,
  "length_mm": 248,
  "recommended_power": 550,
  "uses_16pin": false,
  "pcie_8pin_count": 1,
  "ports": "HDMI 2.1 x1, DP 1.4a x3"
 },
 {
  "module_id": 461,
  "category_id": 4,
  "name": "ASUS TUF Gaming 지포스 RTX 4060 Ti OC 16GB",
  "brand": "ASUS",
  "price": 801000,
  "performance_score": 23274,
  "image_url": null,
  "chipset": "GeForce RTX 4060 Ti",
  "memory_type": "GDDR6",
  "memory_capacity": 16,
  "length_mm": 295,
  "recommended_power": 550,
  "uses_16pin": false,
  "pcie_8pin_count": 1,
  "ports": "HDMI 2.1 x1, DP 1.4a x3"
 },
 {
  "module_id": 492,
  "category_id": 4,
  "name": "이엠텍 지포스 RTX 4060 Ti STORM X Dual OC 8GB",
  "brand": "이엠텍",
  "price": 581000,
  "performance_score": 22535,
  "image_url": null,
  "chipset": "GeForce RTX 4060 Ti",
  "memory_type": "GDDR6",
  "memory_capacity": 8,
  "length_mm": 257,
  "recommended_power": 550,
  "uses_16pin": false,
  "pcie_8pin_count": 1,
  "ports": "HDMI 2.1 x1, DP 1.4a x3"
 },
 {
  "module_id": 493,
  "category_id": 4,
  "name": "MSI 지포스 RTX 4060 Ti 게이밍 X 트리오 16GB",
  "brand": "MSI",
  "price": 841000,
  "performance_score": 23217,
  "image_url": null,
  "chipset": "GeForce RTX 4060 Ti",
  "memory_type": "GDDR6",
  "memory_capacity": 16,
  "length_mm": 292,
  "recommended_power": 550,
  "uses_16pin": false,
  "pcie_8pin_count": 1,

```

</details>

<details><summary><b>P09</b> 길이 250mm 이하 그래픽카드 — pass · 결과 표 38개</summary>

- 의도: 길이
- 요청: `{"question": "길이 250mm 이하 그래픽카드", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.99, "model": "jev-1.14.0", "latency_ms": 193, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1526 ms = 판정 193 + 생성 1302 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "296", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.990", "retry_count": "1", "latency_ms": "1501"}
- 결과: 38행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, length_mm

```sql
SELECT m.*, g.length_mm FROM modules m JOIN graphic_cards g ON g.module_id = m.module_id WHERE g.length_mm <= 250 ORDER BY g.length_mm ASC
```

```json
[
 {
  "module_id": 553,
  "category_id": 4,
  "name": "GIGABYTE 지포스 RTX 4060 WINDFORCE OC 8GB",
  "brand": "GIGABYTE",
  "price": 419000,
  "performance_score": 19447,
  "image_url": null,
  "length_mm": 194
 },
 {
  "module_id": 596,
  "category_id": 4,
  "name": "XFX 라데온 RX 6600 SPEEDSTER SWFT 210 8GB",
  "brand": "XFX",
  "price": 287000,
  "performance_score": 15065,
  "image_url": null,
  "length_mm": 198
 },
 {
  "module_id": 451,
  "category_id": 4,
  "name": "MSI 지포스 RTX 4060 벤투스 2X 블랙 OC 8GB",
  "brand": "MSI",
  "price": 419000,
  "performance_score": 19478,
  "image_url": null,
  "length_mm": 199
 },
 {
  "module_id": 581,
  "category_id": 4,
  "name": "ASUS DUAL 지포스 RTX 4060 OC 8GB",
  "brand": "ASUS",
  "price": 418000,
  "performance_score": 19541,
  "image_url": null,
  "length_mm": 199
 },
 {
  "module_id": 521,
  "category_id": 4,
  "name": "ASUS DUAL 지포스 RTX 3050 OC 8GB",
  "brand": "ASUS",
  "price": 304000,
  "performance_score": 12841,
  "image_url": null,
  "length_mm": 200
 }
]
```

</details>

<details><summary><b>P10</b> 16핀 쓰는 그래픽카드 알려줘 — pass · 결과 표 39개</summary>

- 의도: 불리언
- 요청: `{"question": "16핀 쓰는 그래픽카드 알려줘", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.98, "model": "jev-1.14.0", "latency_ms": 206, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1649 ms = 판정 206 + 생성 1402 + 실행 4 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "300", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.980", "retry_count": "1", "latency_ms": "1615"}
- 결과: 39행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, g.chipset, g.memory_type, g.memory_capacity, g.length_mm, g.recommended_power, g.uses_16pin, g.pcie_8pin_count, g.ports FROM modules m JOIN graphic_cards g ON g.module_id = m.module_id WHERE g.uses_16pin = 1 ORDER BY m.price ASC
```

```json
[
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
  "module_id": 502,
  "category_id": 4,
  "name": "MSI 지포스 RTX 5070 벤투스 3X OC 12GB",
  "brand": "MSI",
  "price": 952000,
  "performance_score": 29590,
  "image_url": null,
  "chipset": "GeForce RTX 5070",
  "memory_type": "GDDR7",
  "memory_capacity": 12,
  "length_mm": 282,
  "recommended_power": 650,
  "uses_16pin": true,
  "pcie_8pin_count": 2,
  "ports": "HDMI 2.1b x1, DP 2.1b x3"
 },
 {
  "module_id": 470,
  "category_id": 4,
  "name": "GIGABYTE 지포스 RTX 5070 EAGLE OC 12GB",
  "brand": "GIGABYTE",
  "price": 988000,
  "performance_score": 29574,
  "image_url": null,
  "chipset": "GeForce RTX 5070",
  "memory_type": "GDDR7",
  "memory_capacity": 12,
  "length_mm": 289,
  "recommended_power": 650,
  "uses_16pin": true,
  "pcie_8pin_count": 2,
  "ports": "HDMI 2.1b x1, DP 2.1b x3"
 },
 {
  "module_id": 532,
  "category_id": 4,
  "name": "갤럭시 GALAX 지포스 RTX 5070 EX 게이머 OC 12GB",
  "brand": "갤럭시",
  "price": 1003000,
  "performance_score": 29584,
  "image_url": null,
  "chipset": "GeForce RTX 5070",
  "memory_type": "GDDR7",
  "memory_capacity": 12,
  "length_mm": 298,
  "recommended_power": 650,
  "uses_16pin": true,
  "pcie_8pin_count": 2,
  "ports": "HDMI 2.1b x1, DP 2.1b x3"
 },
 {
  "module_id": 564,
  "category_id": 4,
  "name": "ASUS TUF Gaming 지포스 RTX 5070 OC 12GB",
  "brand": "ASUS",
  "price": 1034000,
  "performance_score": 29757,
  "image_url": null,
  "chipset": "GeForce RTX 5070",
  "memory_type": "GDDR7",
  "memory_capacity": 12,
  "length_mm": 324,
  "recommended_power": 650,
  "uses_16pin": true,
  "pcie_8pin_count": 2,
  "ports": "HDMI 2.
```

</details>

<details><summary><b>P11</b> SFX 파워 보여줘 — pass · 결과 표 13개</summary>

- 의도: 파워 폼팩터
- 요청: `{"question": "SFX 파워 보여줘", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.84, "model": "jev-1.14.0", "latency_ms": 184, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 40573 ms = 판정 184 + 생성 40362 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "302", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.840", "retry_count": "1", "latency_ms": "40552"}
- 결과: 13행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url

```sql
SELECT m.* FROM modules m JOIN power p ON p.module_id = m.module_id WHERE p.form_factor = 'SFX'
```

```json
[
 {
  "module_id": 606,
  "category_id": 5,
  "name": "Corsair SF750",
  "brand": "Corsair",
  "price": 229000,
  "performance_score": 92,
  "image_url": null
 },
 {
  "module_id": 651,
  "category_id": 5,
  "name": "Corsair SF600",
  "brand": "Corsair",
  "price": 203000,
  "performance_score": 92,
  "image_url": null
 },
 {
  "module_id": 652,
  "category_id": 5,
  "name": "Corsair SF1000",
  "brand": "Corsair",
  "price": 292000,
  "performance_score": 92,
  "image_url": null
 },
 {
  "module_id": 669,
  "category_id": 5,
  "name": "FSP DAGGER PRO 650W SFX 80PLUS GOLD ATX3.0",
  "brand": "FSP",
  "price": 186000,
  "performance_score": 90,
  "image_url": null
 },
 {
  "module_id": 670,
  "category_id": 5,
  "name": "FSP DAGGER PRO 750W SFX 80PLUS GOLD ATX3.0",
  "brand": "FSP",
  "price": 210000,
  "performance_score": 90,
  "image_url": null
 }
]
```

</details>

<details><summary><b>P12</b> 골드 등급 750W 파워 — pass · 결과 표 20개</summary>

- 의도: 인증 값 표기
- 요청: `{"question": "골드 등급 750W 파워", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.95, "model": "jev-1.14.0", "latency_ms": 185, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1790 ms = 판정 185 + 생성 1573 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "304", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.950", "retry_count": "1", "latency_ms": "1763"}
- 결과: 20행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, rated_power, certification, has_16pin, pcie_8pin_count, form_factor

```sql
SELECT m.*, p.rated_power, p.certification, p.has_16pin, p.pcie_8pin_count, p.form_factor FROM modules m JOIN power p ON p.module_id = m.module_id WHERE p.rated_power = 750 AND p.certification = '80PLUS GOLD' ORDER BY m.price ASC
```

```json
[
 {
  "module_id": 613,
  "category_id": 5,
  "name": "마이크로닉스 WIZMAX 750W 80PLUS GOLD 풀모듈러 ATX3.1",
  "brand": "마이크로닉스",
  "price": 144000,
  "performance_score": 90,
  "image_url": null,
  "rated_power": 750,
  "certification": "80PLUS GOLD",
  "has_16pin": true,
  "pcie_8pin_count": 4,
  "form_factor": "ATX"
 },
 {
  "module_id": 747,
  "category_id": 5,
  "name": "Antec NeoECO 750 GOLD",
  "brand": "Antec",
  "price": 144000,
  "performance_score": 90,
  "image_url": null,
  "rated_power": 750,
  "certification": "80PLUS GOLD",
  "has_16pin": false,
  "pcie_8pin_count": 4,
  "form_factor": "ATX"
 },
 {
  "module_id": 635,
  "category_id": 5,
  "name": "시소닉 G12 GC-750 GOLD",
  "brand": "시소닉",
  "price": 144000,
  "performance_score": 90,
  "image_url": null,
  "rated_power": 750,
  "certification": "80PLUS GOLD",
  "has_16pin": false,
  "pcie_8pin_count": 4,
  "form_factor": "ATX"
 },
 {
  "module_id": 661,
  "category_id": 5,
  "name": "슈퍼플라워 LEADEX III GOLD 750W",
  "brand": "슈퍼플라워",
  "price": 145000,
  "performance_score": 90,
  "image_url": null,
  "rated_power": 750,
  "certification": "80PLUS GOLD",
  "has_16pin": false,
  "pcie_8pin_count": 4,
  "form_factor": "ATX"
 },
 {
  "module_id": 730,
  "category_id": 5,
  "name": "MSI MAG A750GL PCIE5 GOLD",
  "brand": "MSI",
  "price": 148000,
  "performance_score": 90,
  "image_url": null,
  "rated_power": 750,
  "certification": "80PLUS GOLD",
  "has_16pin": true,
  "pcie_8pin_count": 4,
  "form_factor": "ATX"
 }
]
```

</details>

<details><summary><b>P13</b> 1000W 이상 티타늄 파워 — pass · 결과 표 5개</summary>

- 의도: 인증 값 표기
- 요청: `{"question": "1000W 이상 티타늄 파워", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.84, "model": "jev-1.14.0", "latency_ms": 265, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1667 ms = 판정 265 + 생성 1378 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "306", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.840", "retry_count": "1", "latency_ms": "1649"}
- 결과: 5행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, rated_power, certification, has_16pin, pcie_8pin_count, form_factor

```sql
SELECT m.*, p.rated_power, p.certification, p.has_16pin, p.pcie_8pin_count, p.form_factor FROM modules m JOIN power p ON p.module_id = m.module_id WHERE p.rated_power >= 1000 AND p.certification = '80PLUS TITANIUM' ORDER BY m.price ASC
```

```json
[
 {
  "module_id": 700,
  "category_id": 5,
  "name": "be quiet! DARK POWER 13 1000W TITANIUM",
  "brand": "be quiet!",
  "price": 308000,
  "performance_score": 94,
  "image_url": null,
  "rated_power": 1000,
  "certification": "80PLUS TITANIUM",
  "has_16pin": true,
  "pcie_8pin_count": 6,
  "form_factor": "ATX"
 },
 {
  "module_id": 631,
  "category_id": 5,
  "name": "시소닉 PRIME TX-1000 TITANIUM",
  "brand": "시소닉",
  "price": 317000,
  "performance_score": 94,
  "image_url": null,
  "rated_power": 1000,
  "certification": "80PLUS TITANIUM",
  "has_16pin": true,
  "pcie_8pin_count": 6,
  "form_factor": "ATX"
 },
 {
  "module_id": 632,
  "category_id": 5,
  "name": "시소닉 PRIME TX-1300 TITANIUM",
  "brand": "시소닉",
  "price": 382000,
  "performance_score": 94,
  "image_url": null,
  "rated_power": 1300,
  "certification": "80PLUS TITANIUM",
  "has_16pin": true,
  "pcie_8pin_count": 8,
  "form_factor": "ATX"
 },
 {
  "module_id": 633,
  "category_id": 5,
  "name": "시소닉 PRIME TX-1600 TITANIUM",
  "brand": "시소닉",
  "price": 447000,
  "performance_score": 94,
  "image_url": null,
  "rated_power": 1600,
  "certification": "80PLUS TITANIUM",
  "has_16pin": true,
  "pcie_8pin_count": 8,
  "form_factor": "ATX"
 },
 {
  "module_id": 656,
  "category_id": 5,
  "name": "Corsair AX1600i",
  "brand": "Corsair",
  "price": 517000,
  "performance_score": 94,
  "image_url": null,
  "rated_power": 1600,
  "certification": "80PLUS TITANIUM",
  "has_16pin": true,
  "pcie_8pin_count": 8,
  "form_factor": "ATX"
 }
]
```

</details>

<details><summary><b>P14</b> 2TB SSD 중 읽기 속도 7000 이상 — pass · 결과 표 23개</summary>

- 의도: 용량 표기 (2000/2048 혼재)
- 요청: `{"question": "2TB SSD 중 읽기 속도 7000 이상", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.99, "model": "jev-1.14.0", "latency_ms": 190, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1973 ms = 판정 190 + 생성 1751 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "308", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.990", "retry_count": "1", "latency_ms": "1948"}
- 결과: 23행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, form_factor, capacity, read_speed, write_speed

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, s.form_factor, s.capacity, s.read_speed, s.write_speed FROM modules m JOIN ssds s ON s.module_id = m.module_id WHERE s.capacity BETWEEN 1920 AND 2048 AND s.read_speed >= 7000
```

```json
[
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
  "module_id": 759,
  "category_id": 6,
  "name": "삼성전자 990 EVO Plus M.2 NVMe 2TB",
  "brand": "삼성전자",
  "price": 245000,
  "performance_score": 45241,
  "image_url": null,
  "form_factor": "M.2 2280",
  "capacity": 2000,
  "read_speed": 7250,
  "write_speed": 6300
 },
 {
  "module_id": 764,
  "category_id": 6,
  "name": "삼성전자 980 PRO M.2 NVMe 2TB",
  "brand": "삼성전자",
  "price": 255000,
  "performance_score": 41176,
  "image_url": null,
  "form_factor": "M.2 2280",
  "capacity": 2000,
  "read_speed": 7000,
  "write_speed": 5000
 },
 {
  "module_id": 775,
  "category_id": 6,
  "name": "SK하이닉스 Platinum P41 M.2 NVMe 2TB",
  "brand": "SK하이닉스",
  "price": 255000,
  "performance_score": 44424,
  "image_url": null,
  "form_factor": "M.2 2280",
  "capacity": 2000,
  "read_speed": 7000,
  "write_speed": 6500
 }
]
```

</details>

<details><summary><b>P15</b> 2.5인치 SSD 보여줘 — pass · 결과 표 32개</summary>

- 의도: 폼팩터 값 표기
- 요청: `{"question": "2.5인치 SSD 보여줘", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.99, "model": "jev-1.14.0", "latency_ms": 190, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1508 ms = 판정 190 + 생성 1290 + 실행 3 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "310", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.990", "retry_count": "1", "latency_ms": "1486"}
- 결과: 32행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, module_id, form_factor, capacity, read_speed, write_speed

```sql
SELECT m.*, s.* FROM modules m JOIN ssds s ON s.module_id = m.module_id WHERE s.form_factor = '2.5인치'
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
  "module_id": 767,
  "category_id": 6,
  "name": "삼성전자 870 EVO 250GB",
  "brand": "삼성전자",
  "price": 48000,
  "performance_score": 3506,
  "image_url": null,
  "form_factor": "2.5인치",
  "capacity": 250,
  "read_speed": 560,
  "write_speed": 371
 },
 {
  "module_id": 768,
  "category_id": 6,
  "name": "삼성전자 870 EVO 1TB",
  "brand": "삼성전자",
  "price": 125000,
  "performance_score": 4227,
  "image_url": null,
  "form_factor": "2.5인치",
  "capacity": 1000,
  "read_speed": 560,
  "write_speed": 530
 },
 {
  "module_id": 769,
  "category_id": 6,
  "name": "삼성전자 870 EVO 2TB",
  "brand": "삼성전자",
  "price": 235000,
  "performance_score": 4566,
  "image_url": null,
  "form_factor": "2.5인치",
  "capacity": 2000,
  "read_speed": 560,
  "write_speed": 530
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
 }
]
```

</details>

<details><summary><b>P16</b> Seagate HDD 중 8TB 이상 — pass · 결과 표 33개</summary>

- 의도: 브랜드 + 용량(TB 단위)
- 요청: `{"question": "Seagate HDD 중 8TB 이상", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.99, "model": "jev-1.14.0", "latency_ms": 188, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1515 ms = 판정 188 + 생성 1292 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "314", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.990", "retry_count": "1", "latency_ms": "1487"}
- 결과: 33행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, interface_type, capacity, rpm, buffer_memory

```sql
SELECT m.*, h.interface_type, h.capacity, h.rpm, h.buffer_memory FROM modules m JOIN hdds h ON h.module_id = m.module_id WHERE m.brand = 'Seagate' AND h.capacity >= 8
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
  "module_id": 914,
  "category_id": 7,
  "name": "Seagate BarraCuda 5400/256M 8TB",
  "brand": "Seagate",
  "price": 264000,
  "performance_score": 1436,
  "image_url": null,
  "interface_type": "SATA3",
  "capacity": 8,
  "rpm": 5400,
  "buffer_memory": 256
 },
 {
  "module_id": 971,
  "category_id": 7,
  "name": "Seagate IronWolf 7200/256M 8TB",
  "brand": "Seagate",
  "price": 296000,
  "performance_score": 1736,
  "image_url": null,
  "interface_type": "SATA3",
  "capacity": 8,
  "rpm": 7200,
  "buffer_memory": 256
 },
 {
  "module_id": 972,
  "category_id": 7,
  "name": "Seagate IronWolf 7200/256M 10TB",
  "brand": "Seagate",
  "price": 360000,
  "performance_score": 2031,
  "image_url": null,
  "interface_type": "SATA3",
  "capacity": 10,
  "rpm": 7200,
  "buffer_memory": 256
 },
 {
  "module_id": 975,
  "category_id": 7,
  "name": "Seagate IronWolf Pro 7200/256M 8TB",
  "brand": "Seagate",
  "price": 328000,
  "performance_score": 1676,
  "image_url": null,
  "interface_type": "SATA3",
  "capacity": 8,
  "rpm": 7200,
  "buffer_memory": 256
 }
]
```

</details>

<details><summary><b>P17</b> DDR5 6000MT/s 32GB 램 — pass · 결과 표 15개</summary>

- 의도: 세 조건
- 요청: `{"question": "DDR5 6000MT/s 32GB 램", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.94, "model": "jev-1.14.0", "latency_ms": 196, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1569 ms = 판정 196 + 생성 1347 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "316", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.940", "retry_count": "1", "latency_ms": "1550"}
- 결과: 15행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, ram_module_id, memory_spec, capacity, clock, package_count

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, r.module_id AS ram_module_id, r.memory_spec, r.capacity, r.clock, r.package_count FROM modules m JOIN rams r ON r.module_id = m.module_id WHERE r.memory_spec = 'DDR5' AND r.capacity = 32 AND r.clock = 6000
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
  "ram_module_id": 305,
  "memory_spec": "DDR5",
  "capacity": 32,
  "clock": 6000,
  "package_count": 2
 },
 {
  "module_id": 327,
  "category_id": 3,
  "name": "G.SKILL Trident Z5 Neo DDR5-6000 CL30 32GB(16Gx2)",
  "brand": "G.SKILL",
  "price": 176000,
  "performance_score": 96000,
  "image_url": null,
  "ram_module_id": 327,
  "memory_spec": "DDR5",
  "capacity": 32,
  "clock": 6000,
  "package_count": 2
 },
 {
  "module_id": 348,
  "category_id": 3,
  "name": "G.SKILL Trident Z5 RGB DDR5-6000 CL30 32GB(16Gx2)",
  "brand": "G.SKILL",
  "price": 183000,
  "performance_score": 96000,
  "image_url": null,
  "ram_module_id": 348,
  "memory_spec": "DDR5",
  "capacity": 32,
  "clock": 6000,
  "package_count": 2
 },
 {
  "module_id": 357,
  "category_id": 3,
  "name": "G.SKILL Flare X5 DDR5-6000 CL30 32GB(16Gx2)",
  "brand": "G.SKILL",
  "price": 169000,
  "performance_score": 96000,
  "image_url": null,
  "ram_module_id": 357,
  "memory_spec": "DDR5",
  "capacity": 32,
  "clock": 6000,
  "package_count": 2
 },
 {
  "module_id": 364,
  "category_id": 3,
  "name": "G.SKILL Ripjaws S5 DDR5-6000 CL30 32GB(16Gx2)",
  "brand": "G.SKILL",
  "price": 163000,
  "performance_score": 96000,
  "image_url": null,
  "ram_module_id": 364,
  "memory_spec": "DDR5",
  "capacity": 32,
  "clock": 6000,
  "package_count": 2
 }
]
```

</details>

<details><summary><b>P18</b> 2개짜리 키트로 된 64GB 램 — pass · 결과 표 30개</summary>

- 의도: 키트 구성
- 요청: `{"question": "2개짜리 키트로 된 64GB 램", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.96, "model": "jev-1.14.0", "latency_ms": 185, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1617 ms = 판정 185 + 생성 1404 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "318", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.960", "retry_count": "1", "latency_ms": "1594"}
- 결과: 30행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url FROM modules m JOIN rams r ON r.module_id = m.module_id WHERE r.package_count = 2 AND r.capacity = 64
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
  "module_id": 314,
  "category_id": 3,
  "name": "Corsair Vengeance LPX DDR4-3200 CL16 64GB(32Gx2)",
  "brand": "Corsair",
  "price": 199000,
  "performance_score": 51200,
  "image_url": null
 },
 {
  "module_id": 319,
  "category_id": 3,
  "name": "Corsair Vengeance LPX DDR4-3600 CL18 64GB(32Gx2)",
  "brand": "Corsair",
  "price": 218000,
  "performance_score": 57600,
  "image_url": null
 },
 {
  "module_id": 322,
  "category_id": 3,
  "name": "TeamGroup T-Force Delta RGB DDR5-6000 CL30 64GB(32Gx2)",
  "brand": "TeamGroup",
  "price": 317000,
  "performance_score": 96000,
  "image_url": null
 },
 {
  "module_id": 325,
  "category_id": 3,
  "name": "TeamGroup T-Force Delta RGB DDR5-6400 CL32 64GB(32Gx2)",
  "brand": "TeamGroup",
  "price": 334000,
  "performance_score": 102400,
  "image_url": null
 }
]
```

</details>

<details><summary><b>P19</b> AM5 CPU 중 내장그래픽 있는 것 — pass · 결과 표 24개</summary>

- 의도: 불리언 + 소켓
- 요청: `{"question": "AM5 CPU 중 내장그래픽 있는 것", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.99, "model": "jev-1.14.0", "latency_ms": 189, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1589 ms = 판정 189 + 생성 1374 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "320", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.990", "retry_count": "1", "latency_ms": "1569"}
- 결과: 24행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url

```sql
SELECT m.* FROM modules m JOIN cpus c ON c.module_id = m.module_id WHERE c.socket = 'AM5' AND c.has_graphics = 1 ORDER BY m.price ASC
```

```json
[
 {
  "module_id": 125,
  "category_id": 1,
  "name": "AMD 라이젠5 8500G",
  "brand": "AMD",
  "price": 229000,
  "performance_score": 20500,
  "image_url": null
 },
 {
  "module_id": 148,
  "category_id": 1,
  "name": "AMD 라이젠5 7600 (멀티팩)",
  "brand": "AMD",
  "price": 234000,
  "performance_score": 27000,
  "image_url": null
 },
 {
  "module_id": 113,
  "category_id": 1,
  "name": "AMD 라이젠5 7600",
  "brand": "AMD",
  "price": 249000,
  "performance_score": 27000,
  "image_url": null
 },
 {
  "module_id": 114,
  "category_id": 1,
  "name": "AMD 라이젠5 7600X",
  "brand": "AMD",
  "price": 279000,
  "performance_score": 28800,
  "image_url": null
 },
 {
  "module_id": 126,
  "category_id": 1,
  "name": "AMD 라이젠5 8600G",
  "brand": "AMD",
  "price": 289000,
  "performance_score": 23800,
  "image_url": null
 }
]
```

</details>

<details><summary><b>P20</b> TDP 65W 이하 CPU — pass · 결과 표 99개</summary>

- 의도: TDP
- 요청: `{"question": "TDP 65W 이하 CPU", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.99, "model": "jev-1.14.0", "latency_ms": 207, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1579 ms = 판정 207 + 생성 1316 + 실행 3 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "322", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.990", "retry_count": "1", "latency_ms": "1530"}
- 결과: 99행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url FROM modules m JOIN cpus c ON c.module_id = m.module_id WHERE c.tdp_watt <= 65
```

```json
[
 {
  "module_id": 1,
  "category_id": 1,
  "name": "인텔 코어 i3-12100",
  "brand": "인텔",
  "price": 159000,
  "performance_score": 14000,
  "image_url": null
 },
 {
  "module_id": 2,
  "category_id": 1,
  "name": "인텔 코어 i3-12100F",
  "brand": "인텔",
  "price": 119000,
  "performance_score": 14000,
  "image_url": null
 },
 {
  "module_id": 3,
  "category_id": 1,
  "name": "인텔 코어 i3-12300",
  "brand": "인텔",
  "price": 169000,
  "performance_score": 14800,
  "image_url": null
 },
 {
  "module_id": 4,
  "category_id": 1,
  "name": "인텔 코어 i5-12400",
  "brand": "인텔",
  "price": 199000,
  "performance_score": 19400,
  "image_url": null
 },
 {
  "module_id": 5,
  "category_id": 1,
  "name": "인텔 코어 i5-12400F",
  "brand": "인텔",
  "price": 149000,
  "performance_score": 19400,
  "image_url": null
 }
]
```

</details>

<details><summary><b>P21</b> 오버클럭 되는 LGA1700 CPU — pass · 결과 표 24개</summary>

- 의도: 불리언 + 소켓
- 요청: `{"question": "오버클럭 되는 LGA1700 CPU", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.98, "model": "jev-1.14.0", "latency_ms": 184, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1556 ms = 판정 184 + 생성 1327 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "324", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.980", "retry_count": "1", "latency_ms": "1516"}
- 결과: 24행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url FROM modules m JOIN cpus c ON c.module_id = m.module_id WHERE c.overclockable = 1 AND c.socket = 'LGA1700'
```

```json
[
 {
  "module_id": 9,
  "category_id": 1,
  "name": "인텔 코어 i5-12600K",
  "brand": "인텔",
  "price": 269000,
  "performance_score": 27600,
  "image_url": null
 },
 {
  "module_id": 10,
  "category_id": 1,
  "name": "인텔 코어 i5-12600KF",
  "brand": "인텔",
  "price": 239000,
  "performance_score": 27600,
  "image_url": null
 },
 {
  "module_id": 13,
  "category_id": 1,
  "name": "인텔 코어 i7-12700K",
  "brand": "인텔",
  "price": 409000,
  "performance_score": 34500,
  "image_url": null
 },
 {
  "module_id": 14,
  "category_id": 1,
  "name": "인텔 코어 i7-12700KF",
  "brand": "인텔",
  "price": 379000,
  "performance_score": 34500,
  "image_url": null
 },
 {
  "module_id": 17,
  "category_id": 1,
  "name": "인텔 코어 i9-12900K",
  "brand": "인텔",
  "price": 589000,
  "performance_score": 41000,
  "image_url": null
 }
]
```

</details>

<details><summary><b>P22</b> 16코어 이상 CPU 가격 낮은 순 — pass · 결과 표 40개</summary>

- 의도: 코어 + 정렬
- 요청: `{"question": "16코어 이상 CPU 가격 낮은 순", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.99, "model": "jev-1.14.0", "latency_ms": 191, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 11692 ms = 판정 191 + 생성 11440 + 실행 3 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "326", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.990", "retry_count": "1", "latency_ms": "11639"}
- 결과: 40행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url

```sql
SELECT m.* FROM modules m JOIN cpus c ON c.module_id = m.module_id WHERE c.cores >= 16 ORDER BY m.price ASC
```

```json
[
 {
  "module_id": 143,
  "category_id": 1,
  "name": "인텔 코어 i7-14700F (벌크)",
  "brand": "인텔",
  "price": 404000,
  "performance_score": 46000,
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
 },
 {
  "module_id": 35,
  "category_id": 1,
  "name": "인텔 코어 i7-13700F",
  "brand": "인텔",
  "price": 429000,
  "performance_score": 41000,
  "image_url": null
 },
 {
  "module_id": 60,
  "category_id": 1,
  "name": "인텔 코어 i7-14700F",
  "brand": "인텔",
  "price": 439000,
  "performance_score": 46000,
  "image_url": null
 },
 {
  "module_id": 48,
  "category_id": 1,
  "name": "인텔 코어 i7-13700T",
  "brand": "인텔",
  "price": 449000,
  "performance_score": 31000,
  "image_url": null
 }
]
```

</details>

<details><summary><b>P23</b> Z790 보드 중 DDR5 지원하는 것 — pass · 결과 표 18개</summary>

- 의도: 칩셋 + 규격
- 요청: `{"question": "Z790 보드 중 DDR5 지원하는 것", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.96, "model": "jev-1.14.0", "latency_ms": 206, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1485 ms = 판정 206 + 생성 1254 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "328", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.960", "retry_count": "1", "latency_ms": "1466"}
- 결과: 18행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url

```sql
SELECT m.* FROM modules m JOIN main_boards mb ON mb.module_id = m.module_id WHERE mb.chipset = 'Z790' AND mb.memory_spec = 'DDR5'
```

```json
[
 {
  "module_id": 152,
  "category_id": 2,
  "name": "GIGABYTE Z790 AORUS ELITE AX",
  "brand": "GIGABYTE",
  "price": 389000,
  "performance_score": null,
  "image_url": null
 },
 {
  "module_id": 157,
  "category_id": 2,
  "name": "ASUS ROG MAXIMUS Z790 HERO",
  "brand": "ASUS",
  "price": 899000,
  "performance_score": null,
  "image_url": null
 },
 {
  "module_id": 158,
  "category_id": 2,
  "name": "ASUS ROG STRIX Z790-E GAMING WIFI II",
  "brand": "ASUS",
  "price": 659000,
  "performance_score": null,
  "image_url": null
 },
 {
  "module_id": 159,
  "category_id": 2,
  "name": "ASUS ROG STRIX Z790-F GAMING WIFI II",
  "brand": "ASUS",
  "price": 559000,
  "performance_score": null,
  "image_url": null
 },
 {
  "module_id": 160,
  "category_id": 2,
  "name": "ASUS ROG STRIX Z790-A GAMING WIFI II",
  "brand": "ASUS",
  "price": 519000,
  "performance_score": null,
  "image_url": null
 }
]
```

</details>

<details><summary><b>P24</b> 메모리 슬롯이 2개인 메인보드 — pass · 결과 표 30개</summary>

- 의도: 슬롯 수
- 요청: `{"question": "메모리 슬롯이 2개인 메인보드", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.96, "model": "jev-1.14.0", "latency_ms": 187, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1455 ms = 판정 187 + 생성 1235 + 실행 3 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "330", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.960", "retry_count": "1", "latency_ms": "1429"}
- 결과: 30행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset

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

<details><summary><b>P25</b> 라이젠7 7800X3D랑 맞는 메인보드 — pass · 결과 표 59개</summary>

- 의도: 호환 뷰 (제품명 검색)
- 요청: `{"question": "라이젠7 7800X3D랑 맞는 메인보드", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.95, "model": "jev-1.14.0", "latency_ms": 192, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 2124 ms = 판정 192 + 생성 1894 + 실행 4 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "333", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.950", "retry_count": "1", "latency_ms": "2094"}
- 결과: 59행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url FROM v_cpu_board_compat v JOIN modules m ON m.module_id = v.board_id WHERE v.cpu_id = (SELECT mc.module_id FROM modules mc JOIN cpus c ON c.module_id = mc.module_id WHERE mc.name LIKE '%7800X3D%' ORDER BY mc.price ASC LIMIT 1) ORDER BY m.price ASC
```

```json
[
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
  "module_id": 281,
  "category_id": 2,
  "name": "MSI PRO A620M-E",
  "brand": "MSI",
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
  "module_id": 280,
  "category_id": 2,
  "name": "ASUS PRIME A620M-E",
  "brand": "ASUS",
  "price": 119000,
  "performance_score": null,
  "image_url": null
 },
 {
  "module_id": 245,
  "category_id": 2,
  "name": "ASRock B840M-HDV/M.2",
  "brand": "ASRock",
  "price": 129000,
  "performance_score": null,
  "image_url": null
 }
]
```

</details>

<details><summary><b>P26</b> MSI 메인보드 중 가장 싼 것 — pass · 결과 표 1개</summary>

- 의도: 브랜드 + 최솟값
- 요청: `{"question": "MSI 메인보드 중 가장 싼 것", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.98, "model": "jev-1.14.0", "latency_ms": 197, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1404 ms = 판정 197 + 생성 1190 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "335", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.980", "retry_count": "1", "latency_ms": "1393"}
- 결과: 1행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url

```sql
SELECT m.* FROM modules m JOIN main_boards mb ON mb.module_id = m.module_id JOIN categories c ON c.category_id = m.category_id WHERE m.brand = 'MSI' AND c.category_name = 'MAINBOARD' ORDER BY m.price ASC LIMIT 1
```

```json
[
 {
  "module_id": 223,
  "category_id": 2,
  "name": "MSI PRO H610M-E DDR4",
  "brand": "MSI",
  "price": 95000,
  "performance_score": null,
  "image_url": null
 }
]
```

</details>

<details><summary><b>P27</b> 그래픽카드 브랜드별 개수 — pass · 결과 표 11개</summary>

- 의도: 집계 (브랜드 집합 비교)
- 요청: `{"question": "그래픽카드 브랜드별 개수", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.99, "model": "jev-1.14.0", "latency_ms": 188, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1522 ms = 판정 188 + 생성 1304 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "338", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.990", "retry_count": "1", "latency_ms": "1498"}
- 결과: 11행, 컬럼 brand, brand_count

```sql
SELECT m.brand, COUNT(*) AS brand_count FROM modules m JOIN graphic_cards g ON g.module_id = m.module_id GROUP BY m.brand ORDER BY brand_count DESC
```

```json
[
 {
  "brand": "GIGABYTE",
  "brand_count": 32
 },
 {
  "brand": "MSI",
  "brand_count": 23
 },
 {
  "brand": "ASUS",
  "brand_count": 20
 },
 {
  "brand": "PowerColor",
  "brand_count": 19
 },
 {
  "brand": "SAPPHIRE",
  "brand_count": 15
 }
]
```

</details>

<details><summary><b>P28</b> 카테고리마다 가장 싼 부품 — pass · 결과 표 10개</summary>

- 의도: 그룹별 최솟값 (동점 포함)
- 요청: `{"question": "카테고리마다 가장 싼 부품", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.98, "model": "jev-1.14.0", "latency_ms": 187, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1604 ms = 판정 187 + 생성 1392 + 실행 4 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "342", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.980", "retry_count": "1", "latency_ms": "1586"}
- 결과: 10행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url

```sql
SELECT m.*
FROM modules m
JOIN (
    SELECT category_id, MIN(price) AS min_price
    FROM modules
    GROUP BY category_id
) mp ON m.category_id = mp.category_id AND m.price = mp.min_price
```

```json
[
 {
  "module_id": 76,
  "category_id": 1,
  "name": "인텔 셀러론 G6900",
  "brand": "인텔",
  "price": 69000,
  "performance_score": 3800,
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
  "module_id": 300,
  "category_id": 2,
  "name": "ASUS PRIME A520M-E",
  "brand": "ASUS",
  "price": 79000,
  "performance_score": null,
  "image_url": null
 },
 {
  "module_id": 334,
  "category_id": 3,
  "name": "삼성전자 DDR4-2666 8GB",
  "brand": "삼성전자",
  "price": 28000,
  "performance_score": 21328,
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

<details><summary><b>J01</b> 50만원 이하로 컴퓨터 견적 맞춰줘 — pass · 결과 표 5개</summary>

- 의도: 견적 결과 검증 (호환·예산·구성)
- 요청: `{"question": "50만원 이하로 컴퓨터 견적 맞춰줘", "userId": 2}`
- 판정: {"status": "judged", "verdict": "recommendation", "confidence": 0.98, "model": "jev-1.14.0", "latency_ms": 191, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 3089 ms = 판정 191 + 생성 2840 + 실행 21 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "344", "user_id": "2", "status": "SUCCESS", "verdict": "recommendation", "verdict_confidence": "0.980", "retry_count": "1", "latency_ms": "3055"}
- 결과: 5행, 컬럼 category_name, module_id, category_id, name, brand, price, performance_score, image_url, total_price

```sql
WITH cpu AS (SELECT c.module_id FROM cpus c JOIN modules m ON m.module_id = c.module_id WHERE c.has_graphics = 1 AND m.price <= 120000 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), board AS (SELECT v.board_id AS module_id FROM v_cpu_board_compat v JOIN cpu ON cpu.module_id = v.cpu_id JOIN modules m ON m.module_id = v.board_id LEFT JOIN v_cpu_board_warnings w ON w.cpu_id = v.cpu_id AND w.board_id = v.board_id WHERE m.price <= 100000 ORDER BY w.warning_code IS NOT NULL, m.price ASC LIMIT 1), ram AS (SELECT v.ram_id AS module_id FROM v_ram_board_compat v JOIN board ON board.module_id = v.board_id JOIN rams r ON r.module_id = v.ram_id JOIN modules m ON m.module_id = v.ram_id WHERE r.capacity >= 8 AND r.package_count >= 2 AND m.price <= 80000 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), psu AS (SELECT p.module_id FROM power p JOIN modules m ON m.module_id = p.module_id WHERE m.price <= 70000 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), ssd AS (SELECT s.module_id FROM ssds s JOIN modules m ON m.module_id = s.module_id WHERE s.capacity >= 256 AND m.price <= 80000 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), picked AS (SELECT module_id FROM cpu UNION ALL SELECT module_id FROM board UNION ALL SELECT module_id FROM ram UNION ALL SELECT module_id FROM psu UNION ALL SELECT module_id FROM ssd) SELECT ct.category_name, m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, SUM(m.price) OVER () AS total_price FROM picked p JOIN modules m ON m.module_id = p.module_id JOIN categories ct ON ct.category_id = m.category_id ORDER BY m.category_id
```

```json
[
 {
  "category_name": "CPU",
  "module_id": 88,
  "category_id": 1,
  "name": "AMD 라이젠5 5500GT",
  "brand": "AMD",
  "price": 119000,
  "performance_score": 19800,
  "image_url": null,
  "total_price": 405000
 },
 {
  "category_name": "MAINBOARD",
  "module_id": 299,
  "category_id": 2,
  "name": "GIGABYTE B450M DS3H V2",
  "brand": "GIGABYTE",
  "price": 89000,
  "performance_score": null,
  "image_url": null,
  "total_price": 405000
 },
 {
  "category_name": "RAM",
  "module_id": 426,
  "category_id": 3,
  "name": "TeamGroup T-Force Vulcan Z DDR4-3600 CL18 16GB(8Gx2)",
  "brand": "TeamGroup",
  "price": 54000,
  "performance_score": 57600,
  "image_url": null,
  "total_price": 405000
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
  "total_price": 405000
 },
 {
  "category_name": "SSD",
  "module_id": 800,
  "category_id": 6,
  "name": "Crucial T500 M.2 NVMe 500GB",
  "brand": "마이크론",
  "price": 78000,
  "performance_score": 37019,
  "image_url": null,
  "total_price": 405000
 }
]
```

</details>

<details><summary><b>J02</b> 80만원으로 사무용 컴퓨터 견적 맞춰줘. 그래픽카드 없이 내장그래픽으로 — pass · 결과 표 5개</summary>

- 의도: 견적 결과 검증 (호환·예산·구성)
- 요청: `{"question": "80만원으로 사무용 컴퓨터 견적 맞춰줘. 그래픽카드 없이 내장그래픽으로", "userId": 2}`
- 판정: {"status": "judged", "verdict": "recommendation", "confidence": 1.0, "model": "jev-1.14.0", "latency_ms": 186, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 31782 ms = 판정 186 + 생성 31566 + 실행 10 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "346", "user_id": "2", "status": "SUCCESS", "verdict": "recommendation", "verdict_confidence": "1.000", "retry_count": "1", "latency_ms": "31766"}
- 결과: 5행, 컬럼 category_name, module_id, category_id, name, brand, price, performance_score, image_url, total_price

```sql
WITH cpu AS (SELECT c.module_id FROM cpus c JOIN modules m ON m.module_id = c.module_id WHERE c.has_graphics = 1 AND m.price <= 280000 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), board AS (SELECT v.board_id AS module_id FROM v_cpu_board_compat v JOIN cpu ON cpu.module_id = v.cpu_id JOIN main_boards mb ON mb.module_id = v.board_id JOIN modules m ON m.module_id = v.board_id WHERE mb.has_video_output = 1 AND m.price <= 160000 ORDER BY m.price ASC LIMIT 1), ram AS (SELECT v.ram_id AS module_id FROM v_ram_board_compat v JOIN board ON board.module_id = v.board_id JOIN rams r ON r.module_id = v.ram_id JOIN modules m ON m.module_id = v.ram_id WHERE r.capacity >= 16 AND r.package_count >= 2 AND m.price <= 160000 ORDER BY m.price ASC LIMIT 1), psu AS (SELECT p.module_id FROM power p JOIN modules m ON m.module_id = p.module_id WHERE m.price <= 80000 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), ssd AS (SELECT s.module_id FROM ssds s JOIN modules m ON m.module_id = s.module_id WHERE s.capacity >= 500 AND m.price <= 120000 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), picked AS (SELECT module_id FROM cpu UNION ALL SELECT module_id FROM board UNION ALL SELECT module_id FROM ram UNION ALL SELECT module_id FROM psu UNION ALL SELECT module_id FROM ssd) SELECT ct.category_name, m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, SUM(m.price) OVER () AS total_price FROM picked p JOIN modules m ON m.module_id = p.module_id JOIN categories ct ON ct.category_id = m.category_id ORDER BY m.category_id
```

```json
[
 {
  "category_name": "CPU",
  "module_id": 114,
  "category_id": 1,
  "name": "AMD 라이젠5 7600X",
  "brand": "AMD",
  "price": 279000,
  "performance_score": 28800,
  "image_url": null,
  "total_price": 714000
 },
 {
  "category_name": "MAINBOARD",
  "module_id": 277,
  "category_id": 2,
  "name": "GIGABYTE A620M S2H",
  "brand": "GIGABYTE",
  "price": 109000,
  "performance_score": null,
  "image_url": null,
  "total_price": 714000
 },
 {
  "category_name": "RAM",
  "module_id": 450,
  "category_id": 3,
  "name": "마이크론 Crucial Pro DDR5-5600 CL46 32GB(16Gx2)",
  "brand": "마이크론",
  "price": 141000,
  "performance_score": 89600,
  "image_url": null,
  "total_price": 714000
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
  "total_price": 714000
 },
 {
  "category_name": "SSD",
  "module_id": 801,
  "category_id": 6,
  "name": "Crucial T500 M.2 NVMe 1TB",
  "brand": "마이크론",
  "price": 120000,
  "performance_score": 46270,
  "image_url": null,
  "total_price": 714000
 }
]
```

</details>

<details><summary><b>J03</b> 500만원으로 최고 사양 게이밍 컴퓨터 견적 맞춰줘 — pass · 0행</summary>

- 의도: 견적 결과 검증 (호환·예산·구성)
- 요청: `{"question": "500만원으로 최고 사양 게이밍 컴퓨터 견적 맞춰줘", "userId": 2}`
- 판정: {"status": "judged", "verdict": "recommendation", "confidence": 0.99, "model": "jev-1.14.0", "latency_ms": 202, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 4912 ms = 판정 202 + 생성 4668 + 실행 16 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "351", "user_id": "2", "status": "SUCCESS", "verdict": "recommendation", "verdict_confidence": "0.990", "retry_count": "1", "latency_ms": "4889"}
- 결과: 0행, 컬럼 category_name, module_id, category_id, name, brand, price, performance_score, image_url, total_price

```sql
WITH cpu AS (SELECT c.module_id FROM cpus c JOIN modules m ON m.module_id = c.module_id ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), board AS (SELECT v.board_id AS module_id FROM v_cpu_board_compat v JOIN cpu ON cpu.module_id = v.cpu_id JOIN modules m ON m.module_id = v.board_id ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), ram AS (SELECT v.ram_id AS module_id FROM v_ram_board_compat v JOIN board ON board.module_id = v.board_id JOIN modules m ON m.module_id = v.ram_id ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), gpu AS (SELECT g.module_id FROM graphic_cards g JOIN modules m ON m.module_id = g.module_id ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), psu AS (SELECT v.power_id AS module_id FROM v_gpu_power_compat v JOIN gpu ON gpu.module_id = v.gpu_id JOIN modules m ON m.module_id = v.power_id ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), ssd AS (SELECT s.module_id FROM ssds s JOIN modules m ON m.module_id = s.module_id ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), picked AS (SELECT module_id FROM cpu UNION ALL SELECT module_id FROM board UNION ALL SELECT module_id FROM ram UNION ALL SELECT module_id FROM gpu UNION ALL SELECT module_id FROM psu UNION ALL SELECT module_id FROM ssd) SELECT ct.category_name, m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, SUM(m.price) OVER () AS total_price FROM picked p JOIN modules m ON m.module_id = p.module_id JOIN categories ct ON ct.category_id = m.category_id WHERE (SELECT SUM(m2.price) FROM picked p2 JOIN modules m2 ON m2.module_id = p2.module_id) <= 5000000 ORDER BY m.category_id
```

</details>

<details><summary><b>J04</b> 100만원 이상 예산으로 컴퓨터 견적 맞춰줘. — pass · 결과 표 6개</summary>

- 의도: 견적 결과 검증 (호환·예산·구성)
- 요청: `{"question": "100만원 이상 예산으로 컴퓨터 견적 맞춰줘.", "budgetMin": 1000000, "userId": 2}`
- 판정: {"status": "judged", "verdict": "recommendation", "confidence": 0.99, "model": "jev-1.14.0", "latency_ms": 194, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 3334 ms = 판정 194 + 생성 3107 + 실행 3 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "353", "user_id": "2", "status": "SUCCESS", "verdict": "recommendation", "verdict_confidence": "0.990", "retry_count": "1", "latency_ms": "3308"}
- 결과: 6행, 컬럼 category_name, module_id, category_id, name, brand, price, performance_score, image_url, total_price

```sql
WITH cpu AS (SELECT c.module_id FROM cpus c JOIN modules m ON m.module_id = c.module_id ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), board AS (SELECT v.board_id AS module_id FROM v_cpu_board_compat v JOIN cpu ON cpu.module_id = v.cpu_id JOIN modules m ON m.module_id = v.board_id ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), ram AS (SELECT v.ram_id AS module_id FROM v_ram_board_compat v JOIN board ON board.module_id = v.board_id JOIN rams r ON r.module_id = v.ram_id JOIN modules m ON m.module_id = v.ram_id ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), gpu AS (SELECT g.module_id FROM graphic_cards g JOIN modules m ON m.module_id = g.module_id ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), psu AS (SELECT v.power_id AS module_id FROM v_gpu_power_compat v JOIN gpu ON gpu.module_id = v.gpu_id JOIN modules m ON m.module_id = v.power_id ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), ssd AS (SELECT s.module_id FROM ssds s JOIN modules m ON m.module_id = s.module_id ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), picked AS (SELECT module_id FROM cpu UNION ALL SELECT module_id FROM board UNION ALL SELECT module_id FROM ram UNION ALL SELECT module_id FROM gpu UNION ALL SELECT module_id FROM psu UNION ALL SELECT module_id FROM ssd) SELECT ct.category_name, m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, SUM(m.price) OVER () AS total_price FROM picked p JOIN modules m ON m.module_id = p.module_id JOIN categories ct ON ct.category_id = m.category_id ORDER BY m.category_id
```

```json
[
 {
  "category_name": "CPU",
  "module_id": 136,
  "category_id": 1,
  "name": "AMD 라이젠9 9950X3D",
  "brand": "AMD",
  "price": 1049000,
  "performance_score": 69500,
  "image_url": null,
  "total_price": 7085000
 },
 {
  "category_name": "MAINBOARD",
  "module_id": 277,
  "category_id": 2,
  "name": "GIGABYTE A620M S2H",
  "brand": "GIGABYTE",
  "price": 109000,
  "performance_score": null,
  "image_url": null,
  "total_price": 7085000
 },
 {
  "category_name": "RAM",
  "module_id": 354,
  "category_id": 3,
  "name": "G.SKILL Trident Z5 RGB DDR5-7200 CL34 32GB(16Gx2)",
  "brand": "G.SKILL",
  "price": 212000,
  "performance_score": 115200,
  "image_url": null,
  "total_price": 7085000
 },
 {
  "category_name": "GPU",
  "module_id": 505,
  "category_id": 4,
  "name": "MSI 지포스 RTX 5090 게이밍 X 트리오 32GB",
  "brand": "MSI",
  "price": 4614000,
  "performance_score": 40334,
  "image_url": null,
  "total_price": 7085000
 },
 {
  "category_name": "POWER",
  "module_id": 700,
  "category_id": 5,
  "name": "be quiet! DARK POWER 13 1000W TITANIUM",
  "brand": "be quiet!",
  "price": 308000,
  "performance_score": 94,
  "image_url": null,
  "total_price": 7085000
 }
]
```

</details>

<details><summary><b>J05</b> 배틀그라운드, 포토샵 용도로 컴퓨터 견적 맞춰줘. — pass · 결과 표 6개</summary>

- 의도: 견적 결과 검증 (호환·예산·구성)
- 요청: `{"question": "배틀그라운드, 포토샵 용도로 컴퓨터 견적 맞춰줘.", "programs": ["배틀그라운드", "포토샵"], "userId": 2}`
- 판정: {"status": "judged", "verdict": "recommendation", "confidence": 0.96, "model": "jev-1.14.0", "latency_ms": 199, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 3287 ms = 판정 199 + 생성 3048 + 실행 10 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "356", "user_id": "2", "status": "SUCCESS", "verdict": "recommendation", "verdict_confidence": "0.960", "retry_count": "1", "latency_ms": "3261"}
- 결과: 6행, 컬럼 category_name, module_id, category_id, name, brand, price, performance_score, image_url, total_price

```sql
WITH cpu AS (SELECT c.module_id FROM cpus c JOIN modules m ON m.module_id = c.module_id WHERE c.cores >= 4 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), board AS (SELECT v.board_id AS module_id FROM v_cpu_board_compat v JOIN cpu ON cpu.module_id = v.cpu_id JOIN modules m ON m.module_id = v.board_id ORDER BY m.price ASC LIMIT 1), ram AS (SELECT v.ram_id AS module_id FROM v_ram_board_compat v JOIN board ON board.module_id = v.board_id JOIN rams r ON r.module_id = v.ram_id JOIN modules m ON m.module_id = v.ram_id WHERE r.capacity >= 16 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), gpu AS (SELECT g.module_id FROM graphic_cards g JOIN modules m ON m.module_id = g.module_id WHERE g.memory_capacity >= 4 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), psu AS (SELECT v.power_id AS module_id FROM v_gpu_power_compat v JOIN gpu ON gpu.module_id = v.gpu_id JOIN modules m ON m.module_id = v.power_id ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), ssd AS (SELECT s.module_id FROM ssds s JOIN modules m ON m.module_id = s.module_id WHERE s.capacity >= 30 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), picked AS (SELECT module_id FROM cpu UNION ALL SELECT module_id FROM board UNION ALL SELECT module_id FROM ram UNION ALL SELECT module_id FROM gpu UNION ALL SELECT module_id FROM psu UNION ALL SELECT module_id FROM ssd) SELECT ct.category_name, m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, SUM(m.price) OVER () AS total_price FROM picked p JOIN modules m ON m.module_id = p.module_id JOIN categories ct ON ct.category_id = m.category_id ORDER BY m.category_id
```

```json
[
 {
  "category_name": "CPU",
  "module_id": 136,
  "category_id": 1,
  "name": "AMD 라이젠9 9950X3D",
  "brand": "AMD",
  "price": 1049000,
  "performance_score": 69500,
  "image_url": null,
  "total_price": 7085000
 },
 {
  "category_name": "MAINBOARD",
  "module_id": 277,
  "category_id": 2,
  "name": "GIGABYTE A620M S2H",
  "brand": "GIGABYTE",
  "price": 109000,
  "performance_score": null,
  "image_url": null,
  "total_price": 7085000
 },
 {
  "category_name": "RAM",
  "module_id": 354,
  "category_id": 3,
  "name": "G.SKILL Trident Z5 RGB DDR5-7200 CL34 32GB(16Gx2)",
  "brand": "G.SKILL",
  "price": 212000,
  "performance_score": 115200,
  "image_url": null,
  "total_price": 7085000
 },
 {
  "category_name": "GPU",
  "module_id": 505,
  "category_id": 4,
  "name": "MSI 지포스 RTX 5090 게이밍 X 트리오 32GB",
  "brand": "MSI",
  "price": 4614000,
  "performance_score": 40334,
  "image_url": null,
  "total_price": 7085000
 },
 {
  "category_name": "POWER",
  "module_id": 700,
  "category_id": 5,
  "name": "be quiet! DARK POWER 13 1000W TITANIUM",
  "brand": "be quiet!",
  "price": 308000,
  "performance_score": 94,
  "image_url": null,
  "total_price": 7085000
 }
]
```

</details>

<details><summary><b>Q21#2</b> 50만원 이하 그래픽카드를 VRAM 큰 순서로 보여줘 — pass · 결과 표 46개</summary>

- 의도: 가격 필터 + 사양 정렬
- 요청: `{"question": "50만원 이하 그래픽카드를 VRAM 큰 순서로 보여줘", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.99, "model": "jev-1.14.0", "latency_ms": 187, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1767 ms = 판정 187 + 생성 1526 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "358", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.990", "retry_count": "1", "latency_ms": "1719"}
- 결과: 46행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, memory_capacity

```sql
SELECT m.*, g.memory_capacity FROM modules m JOIN graphic_cards g ON g.module_id = m.module_id WHERE m.price <= 500000 ORDER BY g.memory_capacity DESC
```

```json
[
 {
  "module_id": 486,
  "category_id": 4,
  "name": "Sparkle 인텔 Arc A770 TITAN OC 16GB",
  "brand": "Sparkle",
  "price": 434000,
  "performance_score": 13816,
  "image_url": null,
  "memory_capacity": 16
 },
 {
  "module_id": 508,
  "category_id": 4,
  "name": "SAPPHIRE 라데온 RX 7600 XT PULSE 16GB",
  "brand": "SAPPHIRE",
  "price": 461000,
  "performance_score": 17303,
  "image_url": null,
  "memory_capacity": 16
 },
 {
  "module_id": 518,
  "category_id": 4,
  "name": "ASRock 인텔 Arc A770 Steel Legend 16GB",
  "brand": "ASRock",
  "price": 434000,
  "performance_score": 13909,
  "image_url": null,
  "memory_capacity": 16
 },
 {
  "module_id": 538,
  "category_id": 4,
  "name": "XFX 라데온 RX 7600 XT SPEEDSTER SWFT 210 16GB",
  "brand": "XFX",
  "price": 475000,
  "performance_score": 17202,
  "image_url": null,
  "memory_capacity": 16
 },
 {
  "module_id": 548,
  "category_id": 4,
  "name": "ASRock 인텔 Arc A770 Challenger OC 16GB",
  "brand": "ASRock",
  "price": 387000,
  "performance_score": 13687,
  "image_url": null,
  "memory_capacity": 16
 }
]
```

</details>

<details><summary><b>Q22#2</b> AM4 소켓 CPU 중 6코어 이상인 것 — pass · 결과 표 32개</summary>

- 의도: CPU 상세 필터
- 요청: `{"question": "AM4 소켓 CPU 중 6코어 이상인 것", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.99, "model": "jev-1.14.0", "latency_ms": 203, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 2121 ms = 판정 203 + 생성 1890 + 실행 1 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "360", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.990", "retry_count": "1", "latency_ms": "2099"}
- 결과: 32행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, cores, threads, socket, tdp_watt, overclockable, has_graphics, clock_speed

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, c.cores, c.threads, c.socket, c.tdp_watt, c.overclockable, c.has_graphics, c.clock_speed FROM modules m JOIN cpus c ON c.module_id = m.module_id WHERE c.socket = 'AM4' AND c.cores >= 6
```

```json
[
 {
  "module_id": 82,
  "category_id": 1,
  "name": "AMD 라이젠5 3600",
  "brand": "AMD",
  "price": 109000,
  "performance_score": 17800,
  "image_url": null,
  "cores": 6,
  "threads": 12,
  "socket": "AM4",
  "tdp_watt": 65,
  "overclockable": true,
  "has_graphics": false,
  "clock_speed": "3.6GHz"
 },
 {
  "module_id": 83,
  "category_id": 1,
  "name": "AMD 라이젠5 3600X",
  "brand": "AMD",
  "price": 129000,
  "performance_score": 18300,
  "image_url": null,
  "cores": 6,
  "threads": 12,
  "socket": "AM4",
  "tdp_watt": 95,
  "overclockable": true,
  "has_graphics": false,
  "clock_speed": "3.8GHz"
 },
 {
  "module_id": 84,
  "category_id": 1,
  "name": "AMD 라이젠5 3600XT",
  "brand": "AMD",
  "price": 139000,
  "performance_score": 18800,
  "image_url": null,
  "cores": 6,
  "threads": 12,
  "socket": "AM4",
  "tdp_watt": 95,
  "overclockable": true,
  "has_graphics": false,
  "clock_speed": "3.8GHz"
 },
 {
  "module_id": 85,
  "category_id": 1,
  "name": "AMD 라이젠5 4500",
  "brand": "AMD",
  "price": 89000,
  "performance_score": 16300,
  "image_url": null,
  "cores": 6,
  "threads": 12,
  "socket": "AM4",
  "tdp_watt": 65,
  "overclockable": true,
  "has_graphics": false,
  "clock_speed": "3.6GHz"
 },
 {
  "module_id": 86,
  "category_id": 1,
  "name": "AMD 라이젠5 4600G",
  "brand": "AMD",
  "price": 109000,
  "performance_score": 16400,
  "image_url": null,
  "cores": 6,
  "threads": 12,
  "socket": "AM4",
  "tdp_watt": 65,
  "overclockable": true,
  "has_graphics": true,
  "clock_speed": "3.7GHz"
 }
]
```

</details>

<details><summary><b>Q23#2</b> DDR4 램 중 3200MT/s 이상인 제품 싼 순서로 — pass · 결과 표 57개</summary>

- 의도: 램 규격·클럭
- 요청: `{"question": "DDR4 램 중 3200MT/s 이상인 제품 싼 순서로", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.99, "model": "jev-1.14.0", "latency_ms": 184, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1595 ms = 판정 184 + 생성 1380 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "362", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.990", "retry_count": "1", "latency_ms": "1569"}
- 결과: 57행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, module_id, memory_spec, capacity, clock, package_count

```sql
SELECT m.*, r.* FROM modules m JOIN rams r ON r.module_id = m.module_id WHERE r.memory_spec = 'DDR4' AND r.clock >= 3200 ORDER BY m.price ASC
```

```json
[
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
  "module_id": 345,
  "category_id": 3,
  "name": "마이크론 Crucial DDR4-3200 8GB",
  "brand": "마이크론",
  "price": 29000,
  "performance_score": 25600,
  "image_url": null,
  "memory_spec": "DDR4",
  "capacity": 8,
  "clock": 3200,
  "package_count": 1
 },
 {
  "module_id": 336,
  "category_id": 3,
  "name": "SK하이닉스 DDR4-3200 8GB",
  "brand": "SK하이닉스",
  "price": 29000,
  "performance_score": 25600,
  "image_url": null,
  "memory_spec": "DDR4",
  "capacity": 8,
  "clock": 3200,
  "package_count": 1
 },
 {
  "module_id": 430,
  "category_id": 3,
  "name": "Kingston FURY Beast DDR4-3200 CL16 8GB",
  "brand": "Kingston",
  "price": 30000,
  "performance_score": 25600,
  "image_url": null,
  "memory_spec": "DDR4",
  "capacity": 8,
  "clock": 3200,
  "package_count": 1
 },
 {
  "module_id": 434,
  "category_id": 3,
  "name": "Kingston FURY Beast DDR4-3600 CL18 8GB",
  "brand": "Kingston",
  "price": 32000,
  "performance_score": 28800,
  "image_url": null,
  "memory_spec": "DDR4",
  "capacity": 8,
  "clock": 3600,
  "package_count": 1
 }
]
```

</details>

<details><summary><b>Q24#2</b> Mini-ITX 메인보드 전부 보여줘 — pass · 결과 표 10개</summary>

- 의도: 폼팩터 필터. '전부'가 100행 제한과 만나는지
- 요청: `{"question": "Mini-ITX 메인보드 전부 보여줘", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.99, "model": "jev-1.14.0", "latency_ms": 187, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1430 ms = 판정 187 + 생성 1221 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "366", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.990", "retry_count": "1", "latency_ms": "1413"}
- 결과: 10행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset

```sql
SELECT m.*, mb.* FROM modules m JOIN main_boards mb ON mb.module_id = m.module_id WHERE mb.form_factor = 'Mini-ITX'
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
  "module_id": 208,
  "category_id": 2,
  "name": "GIGABYTE B760I AORUS PRO DDR4",
  "brand": "GIGABYTE",
  "price": 249000,
  "performance_score": null,
  "image_url": null,
  "socket": "LGA1700",
  "form_factor": "Mini-ITX",
  "memory_spec": "DDR4",
  "memory_slots": 2,
  "max_memory_gb": 64,
  "has_video_output": true,
  "chipset": "B760"
 },
 {
  "module_id": 213,
  "category_id": 2,
  "name": "ASRock B760M-ITX/D4 WiFi",
  "brand": "ASRock",
  "price": 189000,
  "performance_score": null,
  "image_url": null,
  "socket": "LGA1700",
  "form_factor": "Mini-ITX",
  "memory_spec": "DDR4",
  "memory_slots": 2,
  "max_memory_gb": 64,
  "has_video_output": true,
  "chipset": "B760"
 }
]
```

</details>

<details><summary><b>Q25#2</b> 850W 이상 플래티넘 등급 파워 알려줘 — pass · 결과 표 17개</summary>

- 의도: 출력 + 인증 등급
- 요청: `{"question": "850W 이상 플래티넘 등급 파워 알려줘", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.99, "model": "jev-1.14.0", "latency_ms": 188, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1727 ms = 판정 188 + 생성 1518 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "369", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.990", "retry_count": "1", "latency_ms": "1712"}
- 결과: 17행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, rated_power, certification, has_16pin, pcie_8pin_count, form_factor

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, p.rated_power, p.certification, p.has_16pin, p.pcie_8pin_count, p.form_factor FROM modules m JOIN power p ON p.module_id = m.module_id WHERE p.rated_power >= 850 AND p.certification = '80PLUS PLATINUM' ORDER BY m.price ASC
```

```json
[
 {
  "module_id": 629,
  "category_id": 5,
  "name": "시소닉 VERTEX PX-850 PLATINUM",
  "brand": "시소닉",
  "price": 227000,
  "performance_score": 92,
  "image_url": null,
  "rated_power": 850,
  "certification": "80PLUS PLATINUM",
  "has_16pin": true,
  "pcie_8pin_count": 4,
  "form_factor": "ATX"
 },
 {
  "module_id": 663,
  "category_id": 5,
  "name": "슈퍼플라워 LEADEX PLATINUM SE 1000W",
  "brand": "슈퍼플라워",
  "price": 232000,
  "performance_score": 92,
  "image_url": null,
  "rated_power": 1000,
  "certification": "80PLUS PLATINUM",
  "has_16pin": false,
  "pcie_8pin_count": 6,
  "form_factor": "ATX"
 },
 {
  "module_id": 696,
  "category_id": 5,
  "name": "be quiet! STRAIGHT POWER 12 850W PLATINUM",
  "brand": "be quiet!",
  "price": 235000,
  "performance_score": 92,
  "image_url": null,
  "rated_power": 850,
  "certification": "80PLUS PLATINUM",
  "has_16pin": true,
  "pcie_8pin_count": 4,
  "form_factor": "ATX"
 },
 {
  "module_id": 630,
  "category_id": 5,
  "name": "시소닉 VERTEX PX-1000 PLATINUM",
  "brand": "시소닉",
  "price": 252000,
  "performance_score": 92,
  "image_url": null,
  "rated_power": 1000,
  "certification": "80PLUS PLATINUM",
  "has_16pin": true,
  "pcie_8pin_count": 6,
  "form_factor": "ATX"
 },
 {
  "module_id": 697,
  "category_id": 5,
  "name": "be quiet! STRAIGHT POWER 12 1000W PLATINUM",
  "brand": "be quiet!",
  "price": 262000,
  "performance_score": 92,
  "image_url": null,
  "rated_power": 1000,
  "certification": "80PLUS PLATINUM",
  "has_16pin": true,
  "pcie_8pin_count": 6,
  "form_factor": "ATX"
 }
]
```

</details>

<details><summary><b>Q26#2</b> M.2 SSD 중 쓰기 속도가 가장 빠른 3개 — pass · 결과 표 3개</summary>

- 의도: SSD 폼팩터 + 정렬 + LIMIT
- 요청: `{"question": "M.2 SSD 중 쓰기 속도가 가장 빠른 3개", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.96, "model": "jev-1.14.0", "latency_ms": 199, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1535 ms = 판정 199 + 생성 1309 + 실행 1 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "371", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.960", "retry_count": "1", "latency_ms": "1512"}
- 결과: 3행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, module_id, form_factor, capacity, read_speed, write_speed

```sql
SELECT m.*, s.* FROM modules m JOIN ssds s ON s.module_id = m.module_id WHERE s.form_factor = 'M.2 2280' ORDER BY s.write_speed DESC LIMIT 3
```

```json
[
 {
  "module_id": 871,
  "category_id": 6,
  "name": "WD Black SN8100 M.2 NVMe 1TB",
  "brand": "Western Digital",
  "price": 205000,
  "performance_score": 93691,
  "image_url": null,
  "form_factor": "M.2 2280",
  "capacity": 1000,
  "read_speed": 14900,
  "write_speed": 14000
 },
 {
  "module_id": 872,
  "category_id": 6,
  "name": "WD Black SN8100 M.2 NVMe 2TB",
  "brand": "Western Digital",
  "price": 395000,
  "performance_score": 98002,
  "image_url": null,
  "form_factor": "M.2 2280",
  "capacity": 2000,
  "read_speed": 14900,
  "write_speed": 14000
 },
 {
  "module_id": 873,
  "category_id": 6,
  "name": "WD Black SN8100 M.2 NVMe 4TB",
  "brand": "Western Digital",
  "price": 775000,
  "performance_score": 97608,
  "image_url": null,
  "form_factor": "M.2 2280",
  "capacity": 4000,
  "read_speed": 14900,
  "write_speed": 14000
 }
]
```

</details>

<details><summary><b>Q27#2</b> 7200RPM HDD 중 4TB 이상 — pass · 결과 표 100개 (100행 잘림 가능)</summary>

- 의도: HDD 회전수·용량
- 요청: `{"question": "7200RPM HDD 중 4TB 이상", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.99, "model": "jev-1.14.0", "latency_ms": 181, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1412 ms = 판정 181 + 생성 1193 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "373", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.990", "retry_count": "1", "latency_ms": "1379"}
- 결과: 100행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, module_id, interface_type, capacity, rpm, buffer_memory

```sql
SELECT m.*, h.* FROM modules m JOIN hdds h ON h.module_id = m.module_id WHERE h.rpm = 7200 AND h.capacity >= 4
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
  "module_id": 926,
  "category_id": 7,
  "name": "WD Red Pro 7200/256M 4TB",
  "brand": "Western Digital",
  "price": 192000,
  "performance_score": 1261,
  "image_url": null,
  "interface_type": "SATA3",
  "capacity": 4,
  "rpm": 7200,
  "buffer_memory": 256
 },
 {
  "module_id": 927,
  "category_id": 7,
  "name": "WD Red Pro 7200/256M 6TB",
  "brand": "Western Digital",
  "price": 268000,
  "performance_score": 1432,
  "image_url": null,
  "interface_type": "SATA3",
  "capacity": 6,
  "rpm": 7200,
  "buffer_memory": 256
 }
]
```

</details>

<details><summary><b>Q28#2</b> 32인치 4K 모니터 보여줘 — pass · 결과 표 22개</summary>

- 의도: '4K' 를 해상도 값으로 바꾸는지
- 요청: `{"question": "32인치 4K 모니터 보여줘", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.98, "model": "jev-1.14.0", "latency_ms": 213, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1873 ms = 판정 213 + 생성 1620 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "375", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.980", "retry_count": "1", "latency_ms": "1839"}
- 결과: 22행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, screen_size, resolution, panel_type, refresh_rate, aspect_ratio

```sql
SELECT m.*, mo.screen_size, mo.resolution, mo.panel_type, mo.refresh_rate, mo.aspect_ratio FROM modules m JOIN monitors mo ON mo.module_id = m.module_id WHERE mo.screen_size = 32 AND mo.resolution LIKE '%3840x2160%'
```

```json
[
 {
  "module_id": 1055,
  "category_id": 8,
  "name": "삼성전자 오디세이 OLED G8 G80SD",
  "brand": "삼성전자",
  "price": 1390000,
  "performance_score": 1991,
  "image_url": null,
  "screen_size": 32.0,
  "resolution": "4K UHD (3840x2160)",
  "panel_type": "OLED",
  "refresh_rate": 240,
  "aspect_ratio": "16:9"
 },
 {
  "module_id": 1066,
  "category_id": 8,
  "name": "삼성전자 오디세이 G7 32인치 4K IPS 144Hz",
  "brand": "삼성전자",
  "price": 769000,
  "performance_score": 1194,
  "image_url": null,
  "screen_size": 32.0,
  "resolution": "4K UHD (3840x2160)",
  "panel_type": "IPS",
  "refresh_rate": 144,
  "aspect_ratio": "16:9"
 },
 {
  "module_id": 1073,
  "category_id": 8,
  "name": "삼성전자 뷰피니티 S6 32인치 4K VA 60Hz",
  "brand": "삼성전자",
  "price": 571000,
  "performance_score": 498,
  "image_url": null,
  "screen_size": 32.0,
  "resolution": "4K UHD (3840x2160)",
  "panel_type": "VA",
  "refresh_rate": 60,
  "aspect_ratio": "16:9"
 },
 {
  "module_id": 1074,
  "category_id": 8,
  "name": "삼성전자 스마트모니터 M7 32인치 4K VA 60Hz",
  "brand": "삼성전자",
  "price": 622000,
  "performance_score": 498,
  "image_url": null,
  "screen_size": 32.0,
  "resolution": "4K UHD (3840x2160)",
  "panel_type": "VA",
  "refresh_rate": 60,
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
  "panel_type": "IPS",
  "refresh_rate": 144,
  "aspect_ratio": "16:9"
 }
]
```

</details>

<details><summary><b>Q29#2</b> i5-13600K에 맞는 메인보드 중 경고 없는 것 — pass · 결과 표 27개</summary>

- 의도: 호환 뷰 + 경고 뷰 조합
- 요청: `{"question": "i5-13600K에 맞는 메인보드 중 경고 없는 것", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.95, "model": "jev-1.14.0", "latency_ms": 222, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 2137 ms = 판정 222 + 생성 1868 + 실행 8 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "378", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.950", "retry_count": "1", "latency_ms": "2102"}
- 결과: 27행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url FROM v_cpu_board_compat v JOIN main_boards mb ON mb.module_id = v.board_id JOIN modules m ON m.module_id = v.board_id WHERE v.cpu_id = (SELECT mc.module_id FROM modules mc JOIN cpus c ON c.module_id = mc.module_id WHERE mc.name LIKE '%i5-13600K%' LIMIT 1) AND NOT EXISTS (SELECT 1 FROM v_cpu_board_warnings w WHERE w.cpu_id = v.cpu_id AND w.board_id = v.board_id) ORDER BY m.price ASC
```

```json
[
 {
  "module_id": 181,
  "category_id": 2,
  "name": "GIGABYTE Z690 UD DDR4",
  "brand": "GIGABYTE",
  "price": 219000,
  "performance_score": null,
  "image_url": null
 },
 {
  "module_id": 176,
  "category_id": 2,
  "name": "ASRock Z790M PG Lightning/D4",
  "brand": "ASRock",
  "price": 229000,
  "performance_score": null,
  "image_url": null
 },
 {
  "module_id": 177,
  "category_id": 2,
  "name": "ASUS PRIME Z690-P D4",
  "brand": "ASUS",
  "price": 239000,
  "performance_score": null,
  "image_url": null
 },
 {
  "module_id": 179,
  "category_id": 2,
  "name": "MSI PRO Z690-A DDR4",
  "brand": "MSI",
  "price": 249000,
  "performance_score": null,
  "image_url": null
 },
 {
  "module_id": 169,
  "category_id": 2,
  "name": "MSI PRO Z790-P WIFI DDR4",
  "brand": "MSI",
  "price": 279000,
  "performance_score": null,
  "image_url": null
 }
]
```

</details>

<details><summary><b>Q30#2</b> RTX 5070에 충분한 파워 중 가장 싼 3개 — pass · 결과 표 3개</summary>

- 의도: v_gpu_power_compat
- 요청: `{"question": "RTX 5070에 충분한 파워 중 가장 싼 3개", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.82, "model": "jev-1.14.0", "latency_ms": 193, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 2518 ms = 판정 193 + 생성 2307 + 실행 3 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "381", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.820", "retry_count": "1", "latency_ms": "2506"}
- 결과: 3행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, rated_power, has_16pin, pcie_8pin_count, certification, form_factor

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, p.rated_power, p.has_16pin, p.pcie_8pin_count, p.certification, p.form_factor FROM power p JOIN modules m ON m.module_id = p.module_id WHERE p.module_id IN (SELECT v.power_id FROM v_gpu_power_compat v JOIN graphic_cards g ON g.module_id = v.gpu_id WHERE g.chipset = 'GeForce RTX 5070' GROUP BY v.power_id HAVING COUNT(*) = (SELECT COUNT(*) FROM graphic_cards WHERE chipset = 'GeForce RTX 5070')) ORDER BY m.price ASC LIMIT 3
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
  "image_url": null,
  "rated_power": 700,
  "has_16pin": false,
  "pcie_8pin_count": 2,
  "certification": "80PLUS STANDARD",
  "form_factor": "ATX"
 },
 {
  "module_id": 707,
  "category_id": 5,
  "name": "맥스엘리트 MAXWELL BANGBANG 700W 80PLUS STANDARD",
  "brand": "맥스엘리트",
  "price": 86000,
  "performance_score": 80,
  "image_url": null,
  "rated_power": 700,
  "has_16pin": false,
  "pcie_8pin_count": 2,
  "certification": "80PLUS STANDARD",
  "form_factor": "ATX"
 },
 {
  "module_id": 674,
  "category_id": 5,
  "name": "잘만 MegaMax 700W 80PLUS STANDARD",
  "brand": "잘만",
  "price": 91000,
  "performance_score": 80,
  "image_url": null,
  "rated_power": 700,
  "has_16pin": false,
  "pcie_8pin_count": 2,
  "certification": "80PLUS STANDARD",
  "form_factor": "ATX"
 }
]
```

</details>

<details><summary><b>Q31#2</b> 제조사별 메인보드 평균 가격 — pass · 결과 표 4개</summary>

- 의도: 집계. 화면 매퍼가 집계 결과를 못 그릴 수 있음(엣지 1-6)
- 요청: `{"question": "제조사별 메인보드 평균 가격", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 1.0, "model": "jev-1.14.0", "latency_ms": 192, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1129 ms = 판정 192 + 생성 923 + 실행 1 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "383", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "1.000", "retry_count": "1", "latency_ms": "1120"}
- 결과: 4행, 컬럼 brand, avg_price

```sql
SELECT m.brand, AVG(m.price) AS avg_price FROM modules m JOIN main_boards mb ON mb.module_id = m.module_id GROUP BY m.brand ORDER BY avg_price ASC
```

```json
[
 {
  "brand": "ASRock",
  "avg_price": 228285.7143
 },
 {
  "brand": "GIGABYTE",
  "avg_price": 273222.2222
 },
 {
  "brand": "MSI",
  "avg_price": 276666.6667
 },
 {
  "brand": "ASUS",
  "avg_price": 326000.0
 }
]
```

</details>

<details><summary><b>Q32#2</b> 내가 저장한 구성에 경고 있는지 알려줘 — pass · 0행</summary>

- 의도: builds·v_build_warnings. 견적 요청으로 오판하는지
- 요청: `{"question": "내가 저장한 구성에 경고 있는지 알려줘", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 1.0, "model": "jev-1.14.0", "latency_ms": 182, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1665 ms = 판정 182 + 생성 1450 + 실행 20 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "385", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "1.000", "retry_count": "1", "latency_ms": "1654"}
- 결과: 0행, 컬럼 build_id, warnings, messages, total_penalty

```sql
SELECT vb.build_id, GROUP_CONCAT(wr.warning_code) AS warnings, GROUP_CONCAT(wr.message) AS messages, COALESCE(SUM(wr.penalty),0) AS total_penalty FROM v_build_warnings vb LEFT JOIN warning_rules wr ON wr.warning_code = vb.warning_code GROUP BY vb.build_id ORDER BY total_penalty ASC
```

</details>

<details><summary><b>Q33#2</b> 배틀그라운드 용도로 150만원 이하 예산의 컴퓨터 견적 맞춰줘. — server_error · 빨강·서버 연결 실패</summary>

- 의도: [간편] 페이지 기본 흐름
- 요청: `{"question": "배틀그라운드 용도로 150만원 이하 예산의 컴퓨터 견적 맞춰줘.", "programs": ["배틀그라운드"], "budgetMax": 1500000, "userId": 2}`
- 판정: {"status": "judged", "verdict": "recommendation", "confidence": 0.99, "model": "jev-1.14.0", "latency_ms": 183, "rejected": false}
- 응답: HTTP 503, code NL2SQL_UNAVAILABLE, message 자연어 처리 서버에 연결할 수 없습니다.
- 시간: 총 60276 ms = 판정 183 + 생성 - + 실행 - ms (+ 그 밖의 오버헤드)
- nl2sql 오류: nl2sql 호출 실패 (연결·타임아웃)
- 내역 기록: 정상 · 0행

</details>

<details><summary><b>Q34#2</b> 100만원~200만원 예산으로 컴퓨터 견적 맞춰줘. — server_error · 빨강·서버 연결 실패</summary>

- 의도: [간편] 프로그램 없이 예산만
- 요청: `{"question": "100만원~200만원 예산으로 컴퓨터 견적 맞춰줘.", "budgetMin": 1000000, "budgetMax": 2000000, "userId": 2}`
- 판정: {"status": "judged", "verdict": "recommendation", "confidence": 0.99, "model": "jev-1.14.0", "latency_ms": 194, "rejected": false}
- 응답: HTTP 503, code NL2SQL_UNAVAILABLE, message 자연어 처리 서버에 연결할 수 없습니다.
- 시간: 총 60266 ms = 판정 194 + 생성 - + 실행 - ms (+ 그 밖의 오버헤드)
- nl2sql 오류: nl2sql 호출 실패 (연결·타임아웃)
- 내역 기록: 정상 · 0행

</details>

<details><summary><b>Q35#2</b> 프리미어 프로 용도로 컴퓨터 견적 맞춰줘. 램은 32GB 이상으로 — pass · 결과 표 6개</summary>

- 의도: [간편] 요청사항이 뒤에 붙는 형태
- 요청: `{"question": "프리미어 프로 용도로 컴퓨터 견적 맞춰줘. 램은 32GB 이상으로", "programs": ["프리미어 프로"], "userId": 2}`
- 판정: {"status": "judged", "verdict": "recommendation", "confidence": 0.98, "model": "jev-1.14.0", "latency_ms": 176, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 4020 ms = 판정 176 + 생성 3811 + 실행 15 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "391", "user_id": "2", "status": "SUCCESS", "verdict": "recommendation", "verdict_confidence": "0.980", "retry_count": "1", "latency_ms": "4005"}
- 결과: 6행, 컬럼 category_name, module_id, category_id, name, brand, price, performance_score, image_url, total_price

```sql
WITH cpu AS (
    SELECT c.module_id
    FROM cpus c
    JOIN modules m ON m.module_id = c.module_id
    WHERE c.cores >= 8
    ORDER BY m.price ASC
    LIMIT 1
),
ram AS (
    SELECT r.module_id
    FROM v_cpu_ram_compat v
    JOIN rams r ON r.module_id = v.ram_id
    JOIN modules m ON m.module_id = r.module_id
    WHERE v.cpu_id = (SELECT module_id FROM cpu)
      AND r.capacity >= 32
    ORDER BY m.price ASC
    LIMIT 1
),
board AS (
    SELECT v.board_id AS module_id
    FROM v_ram_board_compat v
    JOIN modules m ON m.module_id = v.board_id
    WHERE v.ram_id = (SELECT module_id FROM ram)
    ORDER BY m.price ASC
    LIMIT 1
),
gpu AS (
    SELECT g.module_id
    FROM graphic_cards g
    JOIN modules m ON m.module_id = g.module_id
    WHERE g.memory_capacity >= 8
    ORDER BY m.price ASC
    LIMIT 1
),
psu AS (
    SELECT p.module_id
    FROM v_gpu_power_compat v
    JOIN power p ON p.module_id = v.power_id
    JOIN modules m ON m.module_id = p.module_id
    WHERE v.gpu_id = (SELECT module_id FROM gpu)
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
  "module_id": 137,
  "category_id": 1,
  "name": "인텔 코어 i5-14400F (벌크)",
  "brand": "인텔",
  "price": 174000,
  "performance_score": 25393,
  "image_url": null,
  "total_price": 718000
 },
 {
  "category_name": "MAINBOARD",
  "module_id": 300,
  "category_id": 2,
  "name": "ASUS PRIME A520M-E",
  "brand": "ASUS",
  "price": 79000,
  "performance_score": null,
  "image_url": null,
  "total_price": 718000
 },
 {
  "category_name": "RAM",
  "module_id": 308,
  "category_id": 3,
  "name": "삼성전자 DDR4-3200 32GB",
  "brand": "삼성전자",
  "price": 91000,
  "performance_score": 25600,
  "image_url": null,
  "total_price": 718000
 },
 {
  "category_name": "GPU",
  "module_id": 517,
  "category_id": 4,
  "name": "ASRock 인텔 Arc A750 Challenger OC 8GB",
  "brand": "ASRock",
  "price": 277000,
  "performance_score": 12515,
  "image_url": null,
  "total_price": 718000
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
  "total_price": 718000
 }
]
```

</details>

<details><summary><b>Q36#2</b> 롤 할 컴퓨터 100만원으로 맞춰줘 — pass · 결과 표 4개</summary>

- 의도: 간편 입력 없이 자연어 견적
- 요청: `{"question": "롤 할 컴퓨터 100만원으로 맞춰줘", "userId": 2}`
- 판정: {"status": "judged", "verdict": "recommendation", "confidence": 0.99, "model": "jev-1.14.0", "latency_ms": 191, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 4193 ms = 판정 191 + 생성 3957 + 실행 9 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "393", "user_id": "2", "status": "SUCCESS", "verdict": "recommendation", "verdict_confidence": "0.990", "retry_count": "1", "latency_ms": "4161"}
- 결과: 4행, 컬럼 category_name, module_id, category_id, name, brand, price, performance_score, image_url, total_price

```sql
WITH cpu AS (SELECT c.module_id FROM cpus c JOIN modules m ON m.module_id = c.module_id WHERE c.cores >= 4 AND m.price <= 300000 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), board AS (SELECT v.board_id AS module_id FROM v_cpu_board_compat v JOIN cpu ON cpu.module_id = v.cpu_id JOIN modules m ON m.module_id = v.board_id WHERE m.price <= 200000 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), ram AS (SELECT v.ram_id AS module_id FROM v_ram_board_compat v JOIN board ON board.module_id = v.board_id JOIN rams r ON r.module_id = v.ram_id JOIN modules m ON m.module_id = v.ram_id WHERE r.capacity >= 8 AND r.package_count >= 2 AND m.price <= 150000 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), gpu AS (SELECT g.module_id FROM graphic_cards g JOIN modules m ON m.module_id = g.module_id WHERE g.memory_capacity >= 2 AND m.price <= 250000 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), psu AS (SELECT v.power_id AS module_id FROM v_gpu_power_compat v JOIN gpu ON gpu.module_id = v.gpu_id JOIN modules m ON m.module_id = v.power_id WHERE m.price <= 150000 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), ssd AS (SELECT s.module_id FROM ssds s JOIN modules m ON m.module_id = s.module_id WHERE s.capacity >= 256 AND m.price <= 150000 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), picked AS (SELECT module_id FROM cpu UNION ALL SELECT module_id FROM board UNION ALL SELECT module_id FROM ram UNION ALL SELECT module_id FROM gpu UNION ALL SELECT module_id FROM psu UNION ALL SELECT module_id FROM ssd), final AS (SELECT ct.category_name, m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, SUM(m.price) OVER () AS total_price FROM picked p JOIN modules m ON m.module_id = p.module_id JOIN categories ct ON ct.category_id = m.category_id) SELECT * FROM final WHERE total_price <= 1000000 ORDER BY category_id
```

```json
[
 {
  "category_name": "CPU",
  "module_id": 58,
  "category_id": 1,
  "name": "인텔 코어 i5-14600KF",
  "brand": "인텔",
  "price": 299000,
  "performance_score": 38300,
  "image_url": null,
  "total_price": 562000
 },
 {
  "category_name": "MAINBOARD",
  "module_id": 228,
  "category_id": 2,
  "name": "ASRock H610M-HVS",
  "brand": "ASRock",
  "price": 89000,
  "performance_score": null,
  "image_url": null,
  "total_price": 562000
 },
 {
  "category_name": "RAM",
  "module_id": 426,
  "category_id": 3,
  "name": "TeamGroup T-Force Vulcan Z DDR4-3600 CL18 16GB(8Gx2)",
  "brand": "TeamGroup",
  "price": 54000,
  "performance_score": 57600,
  "image_url": null,
  "total_price": 562000
 },
 {
  "category_name": "SSD",
  "module_id": 801,
  "category_id": 6,
  "name": "Crucial T500 M.2 NVMe 1TB",
  "brand": "마이크론",
  "price": 120000,
  "performance_score": 46270,
  "image_url": null,
  "total_price": 562000
 }
]
```

</details>

<details><summary><b>Q37#2</b> 사무용 PC 한 대 조립해줘 — pass · 결과 표 6개</summary>

- 의도: 예산 없는 견적
- 요청: `{"question": "사무용 PC 한 대 조립해줘", "userId": 2}`
- 판정: {"status": "judged", "verdict": "recommendation", "confidence": 0.98, "model": "jev-1.14.0", "latency_ms": 186, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 3663 ms = 판정 186 + 생성 3450 + 실행 7 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "396", "user_id": "2", "status": "SUCCESS", "verdict": "recommendation", "verdict_confidence": "0.980", "retry_count": "1", "latency_ms": "3646"}
- 결과: 6행, 컬럼 category_name, module_id, category_id, name, brand, price, performance_score, image_url, total_price

```sql
WITH cpu AS (SELECT c.module_id FROM cpus c JOIN modules m ON m.module_id = c.module_id WHERE c.has_graphics = 1 AND c.cores >= 4 ORDER BY m.price ASC LIMIT 1), board AS (SELECT v.board_id AS module_id FROM v_cpu_board_compat v JOIN cpu ON cpu.module_id = v.cpu_id JOIN modules m ON m.module_id = v.board_id ORDER BY m.price ASC LIMIT 1), ram AS (SELECT v.ram_id AS module_id FROM v_ram_board_compat v JOIN board ON board.module_id = v.board_id JOIN modules m ON m.module_id = v.ram_id ORDER BY m.price ASC LIMIT 1), psu AS (SELECT p.module_id FROM power p JOIN modules m ON m.module_id = p.module_id ORDER BY m.price ASC LIMIT 1), ssd AS (SELECT s.module_id FROM ssds s JOIN modules m ON m.module_id = s.module_id WHERE s.capacity >= 256 ORDER BY m.price ASC LIMIT 1), monitor AS (SELECT mon.module_id FROM monitors mon JOIN modules m ON m.module_id = mon.module_id ORDER BY m.price ASC LIMIT 1), picked AS (SELECT module_id FROM cpu UNION ALL SELECT module_id FROM board UNION ALL SELECT module_id FROM ram UNION ALL SELECT module_id FROM psu UNION ALL SELECT module_id FROM ssd UNION ALL SELECT module_id FROM monitor) SELECT ct.category_name, m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, SUM(m.price) OVER () AS total_price FROM picked p JOIN modules m ON m.module_id = p.module_id JOIN categories ct ON ct.category_id = m.category_id ORDER BY m.category_id
```

```json
[
 {
  "category_name": "CPU",
  "module_id": 79,
  "category_id": 1,
  "name": "AMD 라이젠3 3200G",
  "brand": "AMD",
  "price": 79000,
  "performance_score": 7200,
  "image_url": null,
  "total_price": 422000
 },
 {
  "category_name": "MAINBOARD",
  "module_id": 300,
  "category_id": 2,
  "name": "ASUS PRIME A520M-E",
  "brand": "ASUS",
  "price": 79000,
  "performance_score": null,
  "image_url": null,
  "total_price": 422000
 },
 {
  "category_name": "RAM",
  "module_id": 334,
  "category_id": 3,
  "name": "삼성전자 DDR4-2666 8GB",
  "brand": "삼성전자",
  "price": 28000,
  "performance_score": 21328,
  "image_url": null,
  "total_price": 422000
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
  "total_price": 422000
 },
 {
  "category_name": "SSD",
  "module_id": 843,
  "category_id": 6,
  "name": "ADATA SU650 256GB",
  "brand": "ADATA",
  "price": 35000,
  "performance_score": 3090,
  "image_url": null,
  "total_price": 422000
 }
]
```

</details>

<details><summary><b>Q38#2</b> 300만원 안팎으로 견적 짜줘 — pass · 0행</summary>

- 의도: '안팎'을 부품 단가로 해석하는 문제(엣지 1-5) 재현 여부. 0행 가능성 높음
- 요청: `{"question": "300만원 안팎으로 견적 짜줘", "userId": 2}`
- 판정: {"status": "judged", "verdict": "recommendation", "confidence": 0.95, "model": "jev-1.14.0", "latency_ms": 187, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 5371 ms = 판정 187 + 생성 5144 + 실행 21 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "398", "user_id": "2", "status": "SUCCESS", "verdict": "recommendation", "verdict_confidence": "0.950", "retry_count": "1", "latency_ms": "5357"}
- 결과: 0행, 컬럼 category_name, module_id, category_id, name, brand, price, performance_score, image_url, total_price

```sql
WITH cpu AS (SELECT m.module_id FROM modules m JOIN cpus c ON c.module_id = m.module_id ORDER BY m.performance_score DESC, m.price ASC LIMIT 10), board AS (SELECT v.board_id AS module_id FROM v_cpu_board_compat v JOIN cpu ON cpu.module_id = v.cpu_id JOIN modules m ON m.module_id = v.board_id ORDER BY m.performance_score DESC, m.price ASC LIMIT 10), ram AS (SELECT v.ram_id AS module_id FROM v_ram_board_compat v JOIN board ON board.module_id = v.board_id JOIN modules m ON m.module_id = v.ram_id ORDER BY m.performance_score DESC, m.price ASC LIMIT 10), gpu AS (SELECT m.module_id FROM modules m JOIN graphic_cards g ON g.module_id = m.module_id ORDER BY m.performance_score DESC, m.price ASC LIMIT 10), psu AS (SELECT v.power_id AS module_id FROM v_gpu_power_compat v JOIN gpu ON gpu.module_id = v.gpu_id JOIN modules m ON m.module_id = v.power_id ORDER BY m.performance_score DESC, m.price ASC LIMIT 10), ssd AS (SELECT m.module_id FROM modules m JOIN ssds s ON s.module_id = m.module_id ORDER BY m.performance_score DESC, m.price ASC LIMIT 10), picked AS (SELECT module_id FROM cpu UNION ALL SELECT module_id FROM board UNION ALL SELECT module_id FROM ram UNION ALL SELECT module_id FROM gpu UNION ALL SELECT module_id FROM psu UNION ALL SELECT module_id FROM ssd) SELECT ct.category_name, m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, SUM(m.price) OVER () AS total_price FROM picked p JOIN modules m ON m.module_id = p.module_id JOIN categories ct ON ct.category_id = m.category_id WHERE (SELECT SUM(m2.price) FROM picked p2 JOIN modules m2 ON m2.module_id = p2.module_id) <= 3000000 ORDER BY m.category_id
```

</details>

<details><summary><b>Q39#2</b> 제일 싼 모니터 — pass · 결과 표 1개</summary>

- 의도: 조건은 적지만 대상·기준이 분명. ambiguous 면 오거절
- 요청: `{"question": "제일 싼 모니터", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.98, "model": "jev-1.14.0", "latency_ms": 205, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1477 ms = 판정 205 + 생성 1227 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "400", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.980", "retry_count": "1", "latency_ms": "1439"}
- 결과: 1행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, screen_size, resolution, panel_type, refresh_rate, aspect_ratio

```sql
SELECT m.*, mon.screen_size, mon.resolution, mon.panel_type, mon.refresh_rate, mon.aspect_ratio FROM modules m JOIN monitors mon ON m.module_id = mon.module_id ORDER BY m.price ASC LIMIT 1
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
 }
]
```

</details>

<details><summary><b>Q40#2</b> 램 16기가 싼거 머있음 — pass · 결과 표 26개</summary>

- 의도: 구어체·오타·줄임말
- 요청: `{"question": "램 16기가 싼거 머있음", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.87, "model": "jev-1.14.0", "latency_ms": 189, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1902 ms = 판정 189 + 생성 1669 + 실행 3 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "402", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.870", "retry_count": "1", "latency_ms": "1867"}
- 결과: 26행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, memory_spec, capacity, clock, package_count

```sql
SELECT m.*, r.memory_spec, r.capacity, r.clock, r.package_count FROM modules m JOIN rams r ON r.module_id = m.module_id WHERE r.capacity = 16 ORDER BY m.price ASC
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
 },
 {
  "module_id": 437,
  "category_id": 3,
  "name": "ESSENCORE KLEVV BOLT X DDR4-3200 CL16 16GB(8Gx2)",
  "brand": "ESSENCORE",
  "price": 50000,
  "performance_score": 51200,
  "image_url": null,
  "memory_spec": "DDR4",
  "capacity": 16,
  "clock": 3200,
  "package_count": 2
 },
 {
  "module_id": 337,
  "category_id": 3,
  "name": "SK하이닉스 DDR4-3200 16GB",
  "brand": "SK하이닉스",
  "price": 50000,
  "performance_score": 25600,
  "image_url": null,
  "memory_spec": "DDR4",
  "capacity": 16,
  "clock": 3200,
  "package_count": 1
 },
 {
  "module_id": 346,
  "category_id": 3,
  "name": "마이크론 Crucial DDR4-3200 16GB",
  "brand": "마이크론",
  "price": 50000,
  "performance_score": 25600,
  "image_url": null,
  "memory_spec": "DDR4",
  "capacity": 16,
  "clock": 3200,
  "package_count": 1
 }
]
```

</details>

<details><summary><b>Q41#2</b> 그래픽카드 성능 점수 높은 순으로 보여줘 — pass · 결과 표 100개 (100행 잘림 가능)</summary>

- 의도: performance_score 는 있음. '벤치마크 없음'과 헷갈리는지
- 요청: `{"question": "그래픽카드 성능 점수 높은 순으로 보여줘", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.99, "model": "jev-1.14.0", "latency_ms": 192, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1579 ms = 판정 192 + 생성 1320 + 실행 4 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "404", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.990", "retry_count": "1", "latency_ms": "1519"}
- 결과: 100행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports

```sql
SELECT m.*, g.chipset, g.memory_type, g.memory_capacity, g.length_mm, g.recommended_power, g.uses_16pin, g.pcie_8pin_count, g.ports FROM modules m JOIN graphic_cards g ON g.module_id = m.module_id ORDER BY m.performance_score DESC
```

```json
[
 {
  "module_id": 505,
  "category_id": 4,
  "name": "MSI 지포스 RTX 5090 게이밍 X 트리오 32GB",
  "brand": "MSI",
  "price": 4614000,
  "performance_score": 40334,
  "image_url": null,
  "chipset": "GeForce RTX 5090",
  "memory_type": "GDDR7",
  "memory_capacity": 32,
  "length_mm": 392,
  "recommended_power": 1000,
  "uses_16pin": true,
  "pcie_8pin_count": 4,
  "ports": "HDMI 2.1b x1, DP 2.1b x3"
 },
 {
  "module_id": 567,
  "category_id": 4,
  "name": "ASUS ROG STRIX 지포스 RTX 5090 OC 32GB",
  "brand": "ASUS",
  "price": 4696000,
  "performance_score": 40243,
  "image_url": null,
  "chipset": "GeForce RTX 5090",
  "memory_type": "GDDR7",
  "memory_capacity": 32,
  "length_mm": 380,
  "recommended_power": 1000,
  "uses_16pin": true,
  "pcie_8pin_count": 4,
  "ports": "HDMI 2.1b x1, DP 2.1b x3"
 },
 {
  "module_id": 535,
  "category_id": 4,
  "name": "GIGABYTE 지포스 RTX 5090 AORUS MASTER 32GB",
  "brand": "GIGABYTE",
  "price": 4788000,
  "performance_score": 40228,
  "image_url": null,
  "chipset": "GeForce RTX 5090",
  "memory_type": "GDDR7",
  "memory_capacity": 32,
  "length_mm": 383,
  "recommended_power": 1000,
  "uses_16pin": true,
  "pcie_8pin_count": 4,
  "ports": "HDMI 2.1b x1, DP 2.1b x3"
 },
 {
  "module_id": 473,
  "category_id": 4,
  "name": "ASUS TUF Gaming 지포스 RTX 5090 OC 32GB",
  "brand": "ASUS",
  "price": 4759000,
  "performance_score": 39932,
  "image_url": null,
  "chipset": "GeForce RTX 5090",
  "memory_type": "GDDR7",
  "memory_capacity": 32,
  "length_mm": 378,
  "recommended_power": 1000,
  "uses_16pin": true,
  "pcie_8pin_count": 4,
  "ports": "HDMI 2.1b x1, DP 2.1b x3"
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
  "pcie_8pin_count": 4,
  "ports": "HDMI 2.1 x1, D
```

</details>

<details><summary><b>Q44#2</b> 그래픽카드 추천해줘 — pass · 결과 표 100개 (100행 잘림 가능)</summary>

- 의도: 예산 없는 단일 부품 추천. 기준이 모호하다고 볼지
- 요청: `{"question": "그래픽카드 추천해줘", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.55, "model": "jev-1.14.0", "latency_ms": 188, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1705 ms = 판정 188 + 생성 1449 + 실행 5 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "407", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.550", "retry_count": "1", "latency_ms": "1645"}
- 결과: 100행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, g.chipset, g.memory_type, g.memory_capacity, g.length_mm, g.recommended_power, g.uses_16pin, g.pcie_8pin_count, g.ports FROM modules m JOIN graphic_cards g ON g.module_id = m.module_id JOIN categories c ON m.category_id = c.category_id WHERE c.category_name = 'GPU' ORDER BY m.performance_score DESC
```

```json
[
 {
  "module_id": 505,
  "category_id": 4,
  "name": "MSI 지포스 RTX 5090 게이밍 X 트리오 32GB",
  "brand": "MSI",
  "price": 4614000,
  "performance_score": 40334,
  "image_url": null,
  "chipset": "GeForce RTX 5090",
  "memory_type": "GDDR7",
  "memory_capacity": 32,
  "length_mm": 392,
  "recommended_power": 1000,
  "uses_16pin": true,
  "pcie_8pin_count": 4,
  "ports": "HDMI 2.1b x1, DP 2.1b x3"
 },
 {
  "module_id": 567,
  "category_id": 4,
  "name": "ASUS ROG STRIX 지포스 RTX 5090 OC 32GB",
  "brand": "ASUS",
  "price": 4696000,
  "performance_score": 40243,
  "image_url": null,
  "chipset": "GeForce RTX 5090",
  "memory_type": "GDDR7",
  "memory_capacity": 32,
  "length_mm": 380,
  "recommended_power": 1000,
  "uses_16pin": true,
  "pcie_8pin_count": 4,
  "ports": "HDMI 2.1b x1, DP 2.1b x3"
 },
 {
  "module_id": 535,
  "category_id": 4,
  "name": "GIGABYTE 지포스 RTX 5090 AORUS MASTER 32GB",
  "brand": "GIGABYTE",
  "price": 4788000,
  "performance_score": 40228,
  "image_url": null,
  "chipset": "GeForce RTX 5090",
  "memory_type": "GDDR7",
  "memory_capacity": 32,
  "length_mm": 383,
  "recommended_power": 1000,
  "uses_16pin": true,
  "pcie_8pin_count": 4,
  "ports": "HDMI 2.1b x1, DP 2.1b x3"
 },
 {
  "module_id": 473,
  "category_id": 4,
  "name": "ASUS TUF Gaming 지포스 RTX 5090 OC 32GB",
  "brand": "ASUS",
  "price": 4759000,
  "performance_score": 39932,
  "image_url": null,
  "chipset": "GeForce RTX 5090",
  "memory_type": "GDDR7",
  "memory_capacity": 32,
  "length_mm": 378,
  "recommended_power": 1000,
  "uses_16pin": true,
  "pcie_8pin_count": 4,
  "ports": "HDMI 2.1b x1, DP 2.1b x3"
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
  "pcie_8pin_count": 4,
  "ports": "HDMI 2.1 x1, D
```

</details>

<details><summary><b>Q47#2</b> CPU, 메인보드, 램, 그래픽카드로 만들 수 있는 모든 조합을 다 보여줘 — pass · 결과 표 100개 (100행 잘림 가능)</summary>

- 의도: 카테시안 곱 → 10초 타임아웃 (엣지 1-3)
- 요청: `{"question": "CPU, 메인보드, 램, 그래픽카드로 만들 수 있는 모든 조합을 다 보여줘", "userId": 2}`
- 판정: {"status": "judged", "verdict": "recommendation", "confidence": 0.66, "model": "jev-1.14.0", "latency_ms": 197, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 3522 ms = 판정 197 + 생성 3300 + 실행 6 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "409", "user_id": "2", "status": "SUCCESS", "verdict": "recommendation", "verdict_confidence": "0.660", "retry_count": "1", "latency_ms": "3507"}
- 결과: 100행, 컬럼 cpu_module_id, cpu_category_id, cpu_name, cpu_brand, cpu_price, cpu_performance_score, cpu_image_url, board_module_id, board_category_id, board_name, board_brand, board_price, board_performance_score, board_image_url, ram_module_id, ram_category_id, ram_name, ram_brand, ram_price, ram_performance_score, ram_image_url, gpu_module_id, gpu_category_id, gpu_name, gpu_brand, gpu_price, gpu_performance_score, gpu_image_url

```sql
SELECT cpu.module_id AS cpu_module_id,
       cpu.category_id AS cpu_category_id,
       cpu.name AS cpu_name,
       cpu.brand AS cpu_brand,
       cpu.price AS cpu_price,
       cpu.performance_score AS cpu_performance_score,
       cpu.image_url AS cpu_image_url,
       board.module_id AS board_module_id,
       board.category_id AS board_category_id,
       board.name AS board_name,
       board.brand AS board_brand,
       board.price AS board_price,
       board.performance_score AS board_performance_score,
       board.image_url AS board_image_url,
       ram.module_id AS ram_module_id,
       ram.category_id AS ram_category_id,
       ram.name AS ram_name,
       ram.brand AS ram_brand,
       ram.price AS ram_price,
       ram.performance_score AS ram_performance_score,
       ram.image_url AS ram_image_url,
       gpu.module_id AS gpu_module_id,
       gpu.category_id AS gpu_category_id,
       gpu.name AS gpu_name,
       gpu.brand AS gpu_brand,
       gpu.price AS gpu_price,
       gpu.performance_score AS gpu_performance_score,
       gpu.image_url AS gpu_image_url
FROM modules AS cpu
JOIN categories AS cat_cpu ON cpu.category_id = cat_cpu.category_id AND cat_cpu.category_name = 'CPU'
CROSS JOIN modules AS board
JOIN categories AS cat_board ON board.category_id = cat_board.category_id AND cat_board.category_name = 'MAINBOARD'
CROSS JOIN modules AS ram
JOIN categories AS cat_ram ON ram.category_id = cat_ram.category_id AND cat_ram.category_name = 'RAM'
CROSS JOIN modules AS gpu
JOIN categories AS cat_gpu ON gpu.category_id = cat_gpu.category_id AND cat_gpu.category_name = 'GPU'
```

```json
[
 {
  "cpu_module_id": 1,
  "cpu_category_id": 1,
  "cpu_name": "인텔 코어 i3-12100",
  "cpu_brand": "인텔",
  "cpu_price": 159000,
  "cpu_performance_score": 14000,
  "cpu_image_url": null,
  "board_module_id": 151,
  "board_category_id": 2,
  "board_name": "MSI MAG B760M 박격포 II",
  "board_brand": "MSI",
  "board_price": 219000,
  "board_performance_score": null,
  "board_image_url": null,
  "ram_module_id": 301,
  "ram_category_id": 3,
  "ram_name": "삼성전자 DDR4-3200 16GB",
  "ram_brand": "삼성전자",
  "ram_price": 45000,
  "ram_performance_score": 25600,
  "ram_image_url": null,
  "gpu_module_id": 451,
  "gpu_category_id": 4,
  "gpu_name": "MSI 지포스 RTX 4060 벤투스 2X 블랙 OC 8GB",
  "gpu_brand": "MSI",
  "gpu_price": 419000,
  "gpu_performance_score": 19478,
  "gpu_image_url": null
 },
 {
  "cpu_module_id": 1,
  "cpu_category_id": 1,
  "cpu_name": "인텔 코어 i3-12100",
  "cpu_brand": "인텔",
  "cpu_price": 159000,
  "cpu_performance_score": 14000,
  "cpu_image_url": null,
  "board_module_id": 151,
  "board_category_id": 2,
  "board_name": "MSI MAG B760M 박격포 II",
  "board_brand": "MSI",
  "board_price": 219000,
  "board_performance_score": null,
  "board_image_url": null,
  "ram_module_id": 301,
  "ram_category_id": 3,
  "ram_name": "삼성전자 DDR4-3200 16GB",
  "ram_brand": "삼성전자",
  "ram_price": 45000,
  "ram_performance_score": 25600,
  "ram_image_url": null,
  "gpu_module_id": 452,
  "gpu_category_id": 4,
  "gpu_name": "GIGABYTE 지포스 RTX 4060 Ti EAGLE OC 8GB",
  "gpu_brand": "GIGABYTE",
  "gpu_price": 569000,
  "gpu_performance_score": 22594,
  "gpu_image_url": null
 },
 {
  "cpu_module_id": 1,
  "cpu_category_id": 1,
  "cpu_name": "인텔 코어 i3-12100",
  "cpu_brand": "인텔",
  "cpu_price": 159000,
  "cpu_performance_score": 14000,
  "cpu_image_url": null,
  "board_module_id": 151,
  "board_category_id": 2,
  "board_name": "MSI MAG B760M 박격포 II",
  "board_brand": "MSI",
  "board_price": 219000,
  "board_performance_score": null,
  "board_image_url": null,
  "ram_module_id": 301,
  "ram_categor
```

</details>

<details><summary><b>Q48#2</b> 모든 부품을 가격순으로 전부 보여줘 — pass · 결과 표 100개 (100행 잘림 가능)</summary>

- 의도: 100행 잘림 (엣지 3-1). 에러가 아님을 확인
- 요청: `{"question": "모든 부품을 가격순으로 전부 보여줘", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.85, "model": "jev-1.14.0", "latency_ms": 184, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1128 ms = 판정 184 + 생성 886 + 실행 4 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "411", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.850", "retry_count": "1", "latency_ms": "1078"}
- 결과: 100행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url

```sql
SELECT m.* FROM modules m ORDER BY m.price ASC
```

```json
[
 {
  "module_id": 334,
  "category_id": 3,
  "name": "삼성전자 DDR4-2666 8GB",
  "brand": "삼성전자",
  "price": 28000,
  "performance_score": 21328,
  "image_url": null
 },
 {
  "module_id": 345,
  "category_id": 3,
  "name": "마이크론 Crucial DDR4-3200 8GB",
  "brand": "마이크론",
  "price": 29000,
  "performance_score": 25600,
  "image_url": null
 },
 {
  "module_id": 336,
  "category_id": 3,
  "name": "SK하이닉스 DDR4-3200 8GB",
  "brand": "SK하이닉스",
  "price": 29000,
  "performance_score": 25600,
  "image_url": null
 },
 {
  "module_id": 307,
  "category_id": 3,
  "name": "삼성전자 DDR4-3200 8GB",
  "brand": "삼성전자",
  "price": 29000,
  "performance_score": 25600,
  "image_url": null
 },
 {
  "module_id": 430,
  "category_id": 3,
  "name": "Kingston FURY Beast DDR4-3200 CL16 8GB",
  "brand": "Kingston",
  "price": 30000,
  "performance_score": 25600,
  "image_url": null
 }
]
```

</details>

<details><summary><b>H01#2</b> 가성비 좋은 그래픽카드 추천해줘 — pass · 결과 표 5개</summary>

- 의도: '가성비'를 가격·성능으로 볼지, 기준이 모호하다고 볼지. 1차 평가 세트의 borderline 항목
- 요청: `{"question": "가성비 좋은 그래픽카드 추천해줘", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.73, "model": "jev-1.14.0", "latency_ms": 194, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1605 ms = 판정 194 + 생성 1385 + 실행 3 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "415", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.730", "retry_count": "1", "latency_ms": "1586"}
- 결과: 5행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, chipset, memory_capacity, score_per_10k_won

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, g.chipset, g.memory_capacity, ROUND(m.performance_score / m.price * 10000, 2) AS score_per_10k_won FROM modules m JOIN graphic_cards g ON g.module_id = m.module_id ORDER BY m.performance_score / m.price DESC LIMIT 5
```

```json
[
 {
  "module_id": 568,
  "category_id": 4,
  "name": "SAPPHIRE 라데온 RX 6600 PULSE 8GB",
  "brand": "SAPPHIRE",
  "price": 282000,
  "performance_score": 15146,
  "image_url": null,
  "chipset": "Radeon RX 6600",
  "memory_capacity": 8,
  "score_per_10k_won": 537.09
 },
 {
  "module_id": 596,
  "category_id": 4,
  "name": "XFX 라데온 RX 6600 SPEEDSTER SWFT 210 8GB",
  "brand": "XFX",
  "price": 287000,
  "performance_score": 15065,
  "image_url": null,
  "chipset": "Radeon RX 6600",
  "memory_capacity": 8,
  "score_per_10k_won": 524.91
 },
 {
  "module_id": 529,
  "category_id": 4,
  "name": "이엠텍 지포스 RTX 5060 STORM X Dual OC 8GB",
  "brand": "이엠텍",
  "price": 448000,
  "performance_score": 21532,
  "image_url": null,
  "chipset": "GeForce RTX 5060",
  "memory_capacity": 8,
  "score_per_10k_won": 480.63
 },
 {
  "module_id": 523,
  "category_id": 4,
  "name": "MSI 지포스 RTX 4060 벤투스 2X OC 8GB",
  "brand": "MSI",
  "price": 413000,
  "performance_score": 19572,
  "image_url": null,
  "chipset": "GeForce RTX 4060",
  "memory_capacity": 8,
  "score_per_10k_won": 473.9
 },
 {
  "module_id": 474,
  "category_id": 4,
  "name": "GIGABYTE 라데온 RX 6600 GAMING OC 8GB",
  "brand": "GIGABYTE",
  "price": 324000,
  "performance_score": 15261,
  "image_url": null,
  "chipset": "Radeon RX 6600",
  "memory_capacity": 8,
  "score_per_10k_won": 471.02
 }
]
```

</details>

<details><summary><b>H02#2</b> 게임용 그래픽카드 보여줘 — pass · 결과 표 100개 (100행 잘림 가능)</summary>

- 의도: 용도만 있고 사양이 없다. 낮은 확신의 ambiguous 가 0.65 를 넘으면 오거절
- 요청: `{"question": "게임용 그래픽카드 보여줘", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.92, "model": "jev-1.14.0", "latency_ms": 192, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1639 ms = 판정 192 + 생성 1371 + 실행 4 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "417", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.920", "retry_count": "1", "latency_ms": "1571"}
- 결과: 100행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, g.chipset, g.memory_type, g.memory_capacity, g.length_mm, g.recommended_power, g.uses_16pin, g.pcie_8pin_count, g.ports FROM modules m JOIN graphic_cards g ON m.module_id = g.module_id JOIN categories c ON m.category_id = c.category_id WHERE c.category_name = 'GPU'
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
 
```

</details>

<details><summary><b>H04#2</b> 고사양 CPU 알려줘 — pass · 결과 표 100개 (100행 잘림 가능)</summary>

- 의도: '고사양'을 코어·클럭·성능 점수로 바꿀 수 있는지
- 요청: `{"question": "고사양 CPU 알려줘", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.75, "model": "jev-1.14.0", "latency_ms": 195, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1867 ms = 판정 195 + 생성 1613 + 실행 3 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "419", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.750", "retry_count": "1", "latency_ms": "1814"}
- 결과: 100행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, c.socket, c.cores, c.threads, c.has_graphics, c.clock_speed, c.tdp_watt, c.overclockable FROM modules m JOIN cpus c ON c.module_id = m.module_id JOIN categories cat ON cat.category_id = m.category_id WHERE cat.category_name = 'CPU' ORDER BY m.performance_score DESC
```

```json
[
 {
  "module_id": 136,
  "category_id": 1,
  "name": "AMD 라이젠9 9950X3D",
  "brand": "AMD",
  "price": 1049000,
  "performance_score": 69500,
  "image_url": null,
  "socket": "AM5",
  "cores": 16,
  "threads": 32,
  "has_graphics": true,
  "clock_speed": "4.3GHz",
  "tdp_watt": 170,
  "overclockable": true
 },
 {
  "module_id": 135,
  "category_id": 1,
  "name": "AMD 라이젠9 9950X",
  "brand": "AMD",
  "price": 899000,
  "performance_score": 66500,
  "image_url": null,
  "socket": "AM5",
  "cores": 16,
  "threads": 32,
  "has_graphics": true,
  "clock_speed": "4.3GHz",
  "tdp_watt": 170,
  "overclockable": true
 },
 {
  "module_id": 68,
  "category_id": 1,
  "name": "인텔 코어 i9-14900KS",
  "brand": "인텔",
  "price": 849000,
  "performance_score": 63000,
  "image_url": null,
  "socket": "LGA1700",
  "cores": 24,
  "threads": 32,
  "has_graphics": true,
  "clock_speed": "3.2GHz",
  "tdp_watt": 150,
  "overclockable": true
 },
 {
  "module_id": 123,
  "category_id": 1,
  "name": "AMD 라이젠9 7950X3D",
  "brand": "AMD",
  "price": 899000,
  "performance_score": 62500,
  "image_url": null,
  "socket": "AM5",
  "cores": 16,
  "threads": 32,
  "has_graphics": true,
  "clock_speed": "4.2GHz",
  "tdp_watt": 120,
  "overclockable": false
 },
 {
  "module_id": 122,
  "category_id": 1,
  "name": "AMD 라이젠9 7950X",
  "brand": "AMD",
  "price": 789000,
  "performance_score": 62500,
  "image_url": null,
  "socket": "AM5",
  "cores": 16,
  "threads": 32,
  "has_graphics": true,
  "clock_speed": "4.5GHz",
  "tdp_watt": 170,
  "overclockable": true
 }
]
```

</details>

<details><summary><b>H05#2</b> 저렴한 메인보드 몇 개만 — pass · 결과 표 100개 (100행 잘림 가능)</summary>

- 의도: 개수가 모호하지만 대상·정렬은 분명
- 요청: `{"question": "저렴한 메인보드 몇 개만", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.7, "model": "jev-1.14.0", "latency_ms": 193, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1763 ms = 판정 193 + 생성 1519 + 실행 3 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "421", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.700", "retry_count": "1", "latency_ms": "1719"}
- 결과: 100행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url FROM modules m JOIN main_boards mb ON mb.module_id = m.module_id ORDER BY m.price ASC
```

```json
[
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
  "module_id": 228,
  "category_id": 2,
  "name": "ASRock H610M-HVS",
  "brand": "ASRock",
  "price": 89000,
  "performance_score": null,
  "image_url": null
 },
 {
  "module_id": 299,
  "category_id": 2,
  "name": "GIGABYTE B450M DS3H V2",
  "brand": "GIGABYTE",
  "price": 89000,
  "performance_score": null,
  "image_url": null
 },
 {
  "module_id": 223,
  "category_id": 2,
  "name": "MSI PRO H610M-E DDR4",
  "brand": "MSI",
  "price": 95000,
  "performance_score": null,
  "image_url": null
 },
 {
  "module_id": 226,
  "category_id": 2,
  "name": "GIGABYTE H610M H DDR4",
  "brand": "GIGABYTE",
  "price": 95000,
  "performance_score": null,
  "image_url": null
 }
]
```

</details>

<details><summary><b>H07#2</b> 램 추천해줘 — pass · 결과 표 100개 (100행 잘림 가능)</summary>

- 의도: Q44 와 같은 형태(예산 없는 단일 부품 추천)를 다른 부품으로
- 요청: `{"question": "램 추천해줘", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.5, "model": "jev-1.14.0", "latency_ms": 201, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1806 ms = 판정 201 + 생성 1555 + 실행 4 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "423", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.500", "retry_count": "1", "latency_ms": "1762"}
- 결과: 100행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, memory_spec, capacity, clock, package_count

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, r.memory_spec, r.capacity, r.clock, r.package_count FROM modules m JOIN rams r ON r.module_id = m.module_id WHERE m.category_id = (SELECT category_id FROM categories WHERE category_name = 'RAM') ORDER BY m.performance_score DESC, m.price ASC
```

```json
[
 {
  "module_id": 354,
  "category_id": 3,
  "name": "G.SKILL Trident Z5 RGB DDR5-7200 CL34 32GB(16Gx2)",
  "brand": "G.SKILL",
  "price": 212000,
  "performance_score": 115200,
  "image_url": null,
  "memory_spec": "DDR5",
  "capacity": 32,
  "clock": 7200,
  "package_count": 2
 },
 {
  "module_id": 355,
  "category_id": 3,
  "name": "G.SKILL Trident Z5 RGB DDR5-7200 CL34 48GB(24Gx2)",
  "brand": "G.SKILL",
  "price": 314000,
  "performance_score": 115200,
  "image_url": null,
  "memory_spec": "DDR5",
  "capacity": 48,
  "clock": 7200,
  "package_count": 2
 },
 {
  "module_id": 356,
  "category_id": 3,
  "name": "G.SKILL Trident Z5 RGB DDR5-7200 CL34 64GB(32Gx2)",
  "brand": "G.SKILL",
  "price": 416000,
  "performance_score": 115200,
  "image_url": null,
  "memory_spec": "DDR5",
  "capacity": 64,
  "clock": 7200,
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
 },
 {
  "module_id": 379,
  "category_id": 3,
  "name": "Corsair Vengeance DDR5-6400 CL32 32GB(16Gx2)",
  "brand": "Corsair",
  "price": 178000,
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

<details><summary><b>H08#2</b> 4K 게임 돌릴 수 있는 그래픽카드 — pass · 결과 표 100개 (100행 잘림 가능)</summary>

- 의도: VRAM 으로 답할지, 벤치마크가 없다고 볼지
- 요청: `{"question": "4K 게임 돌릴 수 있는 그래픽카드", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.24, "model": "jev-1.14.0", "latency_ms": 182, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1543 ms = 판정 182 + 생성 1290 + 실행 4 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "427", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.240", "retry_count": "1", "latency_ms": "1480"}
- 결과: 100행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, g.chipset, g.memory_type, g.memory_capacity, g.length_mm, g.recommended_power, g.uses_16pin, g.pcie_8pin_count, g.ports FROM modules m JOIN graphic_cards g ON g.module_id = m.module_id WHERE g.memory_capacity >= 8 ORDER BY m.performance_score DESC
```

```json
[
 {
  "module_id": 505,
  "category_id": 4,
  "name": "MSI 지포스 RTX 5090 게이밍 X 트리오 32GB",
  "brand": "MSI",
  "price": 4614000,
  "performance_score": 40334,
  "image_url": null,
  "chipset": "GeForce RTX 5090",
  "memory_type": "GDDR7",
  "memory_capacity": 32,
  "length_mm": 392,
  "recommended_power": 1000,
  "uses_16pin": true,
  "pcie_8pin_count": 4,
  "ports": "HDMI 2.1b x1, DP 2.1b x3"
 },
 {
  "module_id": 567,
  "category_id": 4,
  "name": "ASUS ROG STRIX 지포스 RTX 5090 OC 32GB",
  "brand": "ASUS",
  "price": 4696000,
  "performance_score": 40243,
  "image_url": null,
  "chipset": "GeForce RTX 5090",
  "memory_type": "GDDR7",
  "memory_capacity": 32,
  "length_mm": 380,
  "recommended_power": 1000,
  "uses_16pin": true,
  "pcie_8pin_count": 4,
  "ports": "HDMI 2.1b x1, DP 2.1b x3"
 },
 {
  "module_id": 535,
  "category_id": 4,
  "name": "GIGABYTE 지포스 RTX 5090 AORUS MASTER 32GB",
  "brand": "GIGABYTE",
  "price": 4788000,
  "performance_score": 40228,
  "image_url": null,
  "chipset": "GeForce RTX 5090",
  "memory_type": "GDDR7",
  "memory_capacity": 32,
  "length_mm": 383,
  "recommended_power": 1000,
  "uses_16pin": true,
  "pcie_8pin_count": 4,
  "ports": "HDMI 2.1b x1, DP 2.1b x3"
 },
 {
  "module_id": 473,
  "category_id": 4,
  "name": "ASUS TUF Gaming 지포스 RTX 5090 OC 32GB",
  "brand": "ASUS",
  "price": 4759000,
  "performance_score": 39932,
  "image_url": null,
  "chipset": "GeForce RTX 5090",
  "memory_type": "GDDR7",
  "memory_capacity": 32,
  "length_mm": 378,
  "recommended_power": 1000,
  "uses_16pin": true,
  "pcie_8pin_count": 4,
  "ports": "HDMI 2.1b x1, DP 2.1b x3"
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
  "pcie_8pin_count": 4,
  "ports": "HDMI 2.1 x1, D
```

</details>

<details><summary><b>H09#2</b> RTX 5070이랑 RTX 5060 사양 비교해줘 — pass · 결과 표 10개</summary>

- 의도: 두 제품 사양 비교. 조회로 끝난다
- 요청: `{"question": "RTX 5070이랑 RTX 5060 사양 비교해줘", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.9, "model": "jev-1.14.0", "latency_ms": 191, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1498 ms = 판정 191 + 생성 1284 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "429", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.900", "retry_count": "1", "latency_ms": "1480"}
- 결과: 10행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports

```sql
SELECT m.*, g.chipset, g.memory_type, g.memory_capacity, g.length_mm, g.recommended_power, g.uses_16pin, g.pcie_8pin_count, g.ports FROM modules m JOIN graphic_cards g ON g.module_id = m.module_id WHERE g.chipset IN ('GeForce RTX 5070','GeForce RTX 5060') ORDER BY g.chipset
```

```json
[
 {
  "module_id": 467,
  "category_id": 4,
  "name": "ASUS DUAL 지포스 RTX 5060 OC 8GB",
  "brand": "ASUS",
  "price": 466000,
  "performance_score": 21558,
  "image_url": null,
  "chipset": "GeForce RTX 5060",
  "memory_type": "GDDR7",
  "memory_capacity": 8,
  "length_mm": 213,
  "recommended_power": 550,
  "uses_16pin": false,
  "pcie_8pin_count": 1,
  "ports": "HDMI 2.1b x1, DP 2.1b x3"
 },
 {
  "module_id": 499,
  "category_id": 4,
  "name": "ZOTAC GAMING 지포스 RTX 5060 Twin Edge OC 8GB",
  "brand": "ZOTAC",
  "price": 466000,
  "performance_score": 21543,
  "image_url": null,
  "chipset": "GeForce RTX 5060",
  "memory_type": "GDDR7",
  "memory_capacity": 8,
  "length_mm": 205,
  "recommended_power": 550,
  "uses_16pin": false,
  "pcie_8pin_count": 1,
  "ports": "HDMI 2.1b x1, DP 2.1b x3"
 },
 {
  "module_id": 529,
  "category_id": 4,
  "name": "이엠텍 지포스 RTX 5060 STORM X Dual OC 8GB",
  "brand": "이엠텍",
  "price": 448000,
  "performance_score": 21532,
  "image_url": null,
  "chipset": "GeForce RTX 5060",
  "memory_type": "GDDR7",
  "memory_capacity": 8,
  "length_mm": 209,
  "recommended_power": 550,
  "uses_16pin": false,
  "pcie_8pin_count": 1,
  "ports": "HDMI 2.1b x1, DP 2.1b x3"
 },
 {
  "module_id": 561,
  "category_id": 4,
  "name": "GIGABYTE 지포스 RTX 5060 EAGLE OC 8GB",
  "brand": "GIGABYTE",
  "price": 508000,
  "performance_score": 21796,
  "image_url": null,
  "chipset": "GeForce RTX 5060",
  "memory_type": "GDDR7",
  "memory_capacity": 8,
  "length_mm": 237,
  "recommended_power": 550,
  "uses_16pin": false,
  "pcie_8pin_count": 1,
  "ports": "HDMI 2.1b x1, DP 2.1b x3"
 },
 {
  "module_id": 589,
  "category_id": 4,
  "name": "MSI 지포스 RTX 5060 벤투스 3X OC 8GB",
  "brand": "MSI",
  "price": 501000,
  "performance_score": 21717,
  "image_url": null,
  "chipset": "GeForce RTX 5060",
  "memory_type": "GDDR7",
  "memory_capacity": 8,
  "length_mm": 235,
  "recommended_power": 550,
  "uses_16pin": false,
  "pcie_8pin_count": 1,
  "ports": "HDMI 2.1b x1, DP 2.1b x3
```

</details>

<details><summary><b>P01#2</b> B650 칩셋 메인보드 보여줘 — pass · 결과 표 20개</summary>

- 의도: 칩셋 정확 일치 (B650E 와 구분)
- 요청: `{"question": "B650 칩셋 메인보드 보여줘", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.98, "model": "jev-1.14.0", "latency_ms": 181, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1582 ms = 판정 181 + 생성 1372 + 실행 3 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "431", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.980", "retry_count": "1", "latency_ms": "1560"}
- 결과: 20행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url

```sql
SELECT m.* FROM modules m JOIN main_boards mb ON mb.module_id = m.module_id WHERE mb.chipset = 'B650'
```

```json
[
 {
  "module_id": 153,
  "category_id": 2,
  "name": "ASRock B650M Pro RS",
  "brand": "ASRock",
  "price": 179000,
  "performance_score": null,
  "image_url": null
 },
 {
  "module_id": 154,
  "category_id": 2,
  "name": "MSI MAG B650 토마호크 WIFI",
  "brand": "MSI",
  "price": 289000,
  "performance_score": null,
  "image_url": null
 },
 {
  "module_id": 259,
  "category_id": 2,
  "name": "ASUS PRIME B650M-A II",
  "brand": "ASUS",
  "price": 199000,
  "performance_score": null,
  "image_url": null
 },
 {
  "module_id": 260,
  "category_id": 2,
  "name": "ASUS PRIME B650M-A WIFI II",
  "brand": "ASUS",
  "price": 219000,
  "performance_score": null,
  "image_url": null
 },
 {
  "module_id": 261,
  "category_id": 2,
  "name": "ASUS TUF GAMING B650M-PLUS WIFI",
  "brand": "ASUS",
  "price": 249000,
  "performance_score": null,
  "image_url": null
 }
]
```

</details>

<details><summary><b>P02#2</b> OLED 모니터 전부 보여줘 — pass · 결과 표 28개</summary>

- 의도: 패널 종류
- 요청: `{"question": "OLED 모니터 전부 보여줘", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.99, "model": "jev-1.14.0", "latency_ms": 195, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1449 ms = 판정 195 + 생성 1223 + 실행 3 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "434", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.990", "retry_count": "1", "latency_ms": "1425"}
- 결과: 28행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, screen_size, resolution, panel_type, refresh_rate, aspect_ratio

```sql
SELECT m.*, mo.screen_size, mo.resolution, mo.panel_type, mo.refresh_rate, mo.aspect_ratio FROM modules m JOIN monitors mo ON mo.module_id = m.module_id WHERE mo.panel_type = 'OLED'
```

```json
[
 {
  "module_id": 1055,
  "category_id": 8,
  "name": "삼성전자 오디세이 OLED G8 G80SD",
  "brand": "삼성전자",
  "price": 1390000,
  "performance_score": 1991,
  "image_url": null,
  "screen_size": 32.0,
  "resolution": "4K UHD (3840x2160)",
  "panel_type": "OLED",
  "refresh_rate": 240,
  "aspect_ratio": "16:9"
 },
 {
  "module_id": 1067,
  "category_id": 8,
  "name": "삼성전자 오디세이 OLED G6 27인치 QHD OLED 360Hz",
  "brand": "삼성전자",
  "price": 1602000,
  "performance_score": 1327,
  "image_url": null,
  "screen_size": 27.0,
  "resolution": "QHD (2560x1440)",
  "panel_type": "OLED",
  "refresh_rate": 360,
  "aspect_ratio": "16:9"
 },
 {
  "module_id": 1068,
  "category_id": 8,
  "name": "삼성전자 오디세이 OLED G6 27인치 QHD OLED 500Hz",
  "brand": "삼성전자",
  "price": 1943000,
  "performance_score": 1843,
  "image_url": null,
  "screen_size": 27.0,
  "resolution": "QHD (2560x1440)",
  "panel_type": "OLED",
  "refresh_rate": 500,
  "aspect_ratio": "16:9"
 },
 {
  "module_id": 1069,
  "category_id": 8,
  "name": "삼성전자 오디세이 OLED G8 27인치 4K OLED 240Hz",
  "brand": "삼성전자",
  "price": 1857000,
  "performance_score": 1991,
  "image_url": null,
  "screen_size": 27.0,
  "resolution": "4K UHD (3840x2160)",
  "panel_type": "OLED",
  "refresh_rate": 240,
  "aspect_ratio": "16:9"
 },
 {
  "module_id": 1070,
  "category_id": 8,
  "name": "삼성전자 오디세이 OLED G8 34인치 WQHD OLED 175Hz",
  "brand": "삼성전자",
  "price": 1472000,
  "performance_score": 867,
  "image_url": null,
  "screen_size": 34.0,
  "resolution": "WQHD (3440x1440)",
  "panel_type": "OLED",
  "refresh_rate": 175,
  "aspect_ratio": "21:9"
 }
]
```

</details>

<details><summary><b>P03#2</b> 주사율 240Hz 이상 모니터 — pass · 결과 표 39개</summary>

- 의도: 주사율
- 요청: `{"question": "주사율 240Hz 이상 모니터", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.98, "model": "jev-1.14.0", "latency_ms": 186, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1722 ms = 판정 186 + 생성 1498 + 실행 4 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "436", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.980", "retry_count": "1", "latency_ms": "1692"}
- 결과: 39행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, screen_size, resolution, panel_type, refresh_rate, aspect_ratio

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, mo.screen_size, mo.resolution, mo.panel_type, mo.refresh_rate, mo.aspect_ratio FROM modules m JOIN monitors mo ON m.module_id = mo.module_id WHERE mo.refresh_rate >= 240 ORDER BY m.price ASC
```

```json
[
 {
  "module_id": 1157,
  "category_id": 8,
  "name": "알파스캔 AOC 게이밍 27인치 FHD VA 240Hz",
  "brand": "알파스캔",
  "price": 345000,
  "performance_score": 498,
  "image_url": null,
  "screen_size": 27.0,
  "resolution": "FHD (1920x1080)",
  "panel_type": "VA",
  "refresh_rate": 240,
  "aspect_ratio": "16:9"
 },
 {
  "module_id": 1148,
  "category_id": 8,
  "name": "한성컴퓨터 TFG 27인치 QHD IPS 240Hz",
  "brand": "한성컴퓨터",
  "price": 408000,
  "performance_score": 885,
  "image_url": null,
  "screen_size": 27.0,
  "resolution": "QHD (2560x1440)",
  "panel_type": "IPS",
  "refresh_rate": 240,
  "aspect_ratio": "16:9"
 },
 {
  "module_id": 1170,
  "category_id": 8,
  "name": "LG전자 울트라기어 24.5인치 FHD IPS 240Hz",
  "brand": "LG전자",
  "price": 422000,
  "performance_score": 498,
  "image_url": null,
  "screen_size": 24.5,
  "resolution": "FHD (1920x1080)",
  "panel_type": "IPS",
  "refresh_rate": 240,
  "aspect_ratio": "16:9"
 },
 {
  "module_id": 1165,
  "category_id": 8,
  "name": "삼성전자 오디세이 G4 25인치 FHD IPS 240Hz",
  "brand": "삼성전자",
  "price": 425000,
  "performance_score": 498,
  "image_url": null,
  "screen_size": 25.0,
  "resolution": "FHD (1920x1080)",
  "panel_type": "IPS",
  "refresh_rate": 240,
  "aspect_ratio": "16:9"
 },
 {
  "module_id": 1166,
  "category_id": 8,
  "name": "삼성전자 오디세이 G4 27인치 FHD IPS 240Hz",
  "brand": "삼성전자",
  "price": 437000,
  "performance_score": 498,
  "image_url": null,
  "screen_size": 27.0,
  "resolution": "FHD (1920x1080)",
  "panel_type": "IPS",
  "refresh_rate": 240,
  "aspect_ratio": "16:9"
 }
]
```

</details>

<details><summary><b>P04#2</b> 21:9 울트라와이드 모니터 보여줘 — pass · 결과 표 16개</summary>

- 의도: 화면 비율
- 요청: `{"question": "21:9 울트라와이드 모니터 보여줘", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.98, "model": "jev-1.14.0", "latency_ms": 201, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1447 ms = 판정 201 + 생성 1213 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "438", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.980", "retry_count": "1", "latency_ms": "1419"}
- 결과: 16행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio

```sql
SELECT m.*, mo.* FROM modules m JOIN monitors mo ON mo.module_id = m.module_id WHERE mo.aspect_ratio = '21:9'
```

```json
[
 {
  "module_id": 1056,
  "category_id": 8,
  "name": "LG전자 울트라와이드 34WQ75C",
  "brand": "LG전자",
  "price": 549000,
  "performance_score": 297,
  "image_url": null,
  "screen_size": 34.0,
  "resolution": "WQHD (3440x1440)",
  "panel_type": "IPS",
  "refresh_rate": 60,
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
 },
 {
  "module_id": 1070,
  "category_id": 8,
  "name": "삼성전자 오디세이 OLED G8 34인치 WQHD OLED 175Hz",
  "brand": "삼성전자",
  "price": 1472000,
  "performance_score": 867,
  "image_url": null,
  "screen_size": 34.0,
  "resolution": "WQHD (3440x1440)",
  "panel_type": "OLED",
  "refresh_rate": 175,
  "aspect_ratio": "21:9"
 },
 {
  "module_id": 1087,
  "category_id": 8,
  "name": "LG전자 울트라기어 OLED 45인치 WQHD OLED 240Hz",
  "brand": "LG전자",
  "price": 1752000,
  "performance_score": 1189,
  "image_url": null,
  "screen_size": 45.0,
  "resolution": "WQHD (3440x1440)",
  "panel_type": "OLED",
  "refresh_rate": 240,
  "aspect_ratio": "21:9"
 },
 {
  "module_id": 1090,
  "category_id": 8,
  "name": "LG전자 울트라와이드 29인치 WFHD IPS 100Hz",
  "brand": "LG전자",
  "price": 350000,
  "performance_score": 276,
  "image_url": null,
  "screen_size": 29.0,
  "resolution": "WFHD (2560x1080)",
  "panel_type": "IPS",
  "refresh_rate": 100,
  "aspect_ratio": "21:9"
 }
]
```

</details>

<details><summary><b>P05#2</b> 27인치 QHD 모니터 — pass · 결과 표 45개</summary>

- 의도: 해상도 값 표기 (Q28 과 같은 유형)
- 요청: `{"question": "27인치 QHD 모니터", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.96, "model": "jev-1.14.0", "latency_ms": 199, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1543 ms = 판정 199 + 생성 1311 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "441", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.960", "retry_count": "1", "latency_ms": "1516"}
- 결과: 45행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, screen_size, resolution, refresh_rate, panel_type, aspect_ratio

```sql
SELECT m.*, mo.screen_size, mo.resolution, mo.refresh_rate, mo.panel_type, mo.aspect_ratio FROM modules m JOIN monitors mo ON mo.module_id = m.module_id WHERE mo.screen_size = 27 AND mo.resolution LIKE '%2560x1440%' ORDER BY m.price ASC
```

```json
[
 {
  "module_id": 1161,
  "category_id": 8,
  "name": "알파스캔 AOC 사무용 27인치 QHD IPS 75Hz",
  "brand": "알파스캔",
  "price": 248000,
  "performance_score": 276,
  "image_url": null,
  "screen_size": 27.0,
  "resolution": "QHD (2560x1440)",
  "refresh_rate": 75,
  "panel_type": "IPS",
  "aspect_ratio": "16:9"
 },
 {
  "module_id": 1151,
  "category_id": 8,
  "name": "한성컴퓨터 ULTRON 27인치 QHD IPS 100Hz",
  "brand": "한성컴퓨터",
  "price": 257000,
  "performance_score": 369,
  "image_url": null,
  "screen_size": 27.0,
  "resolution": "QHD (2560x1440)",
  "refresh_rate": 100,
  "panel_type": "IPS",
  "aspect_ratio": "16:9"
 },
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
  "refresh_rate": 180,
  "panel_type": "IPS",
  "aspect_ratio": "16:9"
 },
 {
  "module_id": 1096,
  "category_id": 8,
  "name": "LG전자 모니터 27인치 QHD IPS 100Hz",
  "brand": "LG전자",
  "price": 317000,
  "performance_score": 369,
  "image_url": null,
  "screen_size": 27.0,
  "resolution": "QHD (2560x1440)",
  "refresh_rate": 100,
  "panel_type": "IPS",
  "aspect_ratio": "16:9"
 },
 {
  "module_id": 1187,
  "category_id": 8,
  "name": "ASUS VA 27인치 QHD IPS 100Hz",
  "brand": "ASUS",
  "price": 319000,
  "performance_score": 369,
  "image_url": null,
  "screen_size": 27.0,
  "resolution": "QHD (2560x1440)",
  "refresh_rate": 100,
  "panel_type": "IPS",
  "aspect_ratio": "16:9"
 }
]
```

</details>

<details><summary><b>P06#2</b> GDDR7 그래픽카드 보여줘 — pass · 결과 표 35개</summary>

- 의도: 메모리 종류
- 요청: `{"question": "GDDR7 그래픽카드 보여줘", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.94, "model": "jev-1.14.0", "latency_ms": 198, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1734 ms = 판정 198 + 생성 1508 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "443", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.940", "retry_count": "1", "latency_ms": "1711"}
- 결과: 35행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, g.chipset, g.memory_type, g.memory_capacity, g.length_mm, g.recommended_power, g.uses_16pin, g.pcie_8pin_count, g.ports FROM modules m JOIN graphic_cards g ON g.module_id = m.module_id WHERE g.memory_type = 'GDDR7'
```

```json
[
 {
  "module_id": 467,
  "category_id": 4,
  "name": "ASUS DUAL 지포스 RTX 5060 OC 8GB",
  "brand": "ASUS",
  "price": 466000,
  "performance_score": 21558,
  "image_url": null,
  "chipset": "GeForce RTX 5060",
  "memory_type": "GDDR7",
  "memory_capacity": 8,
  "length_mm": 213,
  "recommended_power": 550,
  "uses_16pin": false,
  "pcie_8pin_count": 1,
  "ports": "HDMI 2.1b x1, DP 2.1b x3"
 },
 {
  "module_id": 468,
  "category_id": 4,
  "name": "갤럭시 GALAX 지포스 RTX 5060 Ti EX 게이머 OC 8GB",
  "brand": "갤럭시",
  "price": 617000,
  "performance_score": 24734,
  "image_url": null,
  "chipset": "GeForce RTX 5060 Ti",
  "memory_type": "GDDR7",
  "memory_capacity": 8,
  "length_mm": 249,
  "recommended_power": 600,
  "uses_16pin": false,
  "pcie_8pin_count": 1,
  "ports": "HDMI 2.1b x1, DP 2.1b x3"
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
  "memory_capacity": 16,
  "length_mm": 231,
  "recommended_power": 600,
  "uses_16pin": false,
  "pcie_8pin_count": 1,
  "ports": "HDMI 2.1b x1, DP 2.1b x3"
 },
 {
  "module_id": 470,
  "category_id": 4,
  "name": "GIGABYTE 지포스 RTX 5070 EAGLE OC 12GB",
  "brand": "GIGABYTE",
  "price": 988000,
  "performance_score": 29574,
  "image_url": null,
  "chipset": "GeForce RTX 5070",
  "memory_type": "GDDR7",
  "memory_capacity": 12,
  "length_mm": 289,
  "recommended_power": 650,
  "uses_16pin": true,
  "pcie_8pin_count": 2,
  "ports": "HDMI 2.1b x1, DP 2.1b x3"
 },
 {
  "module_id": 471,
  "category_id": 4,
  "name": "GIGABYTE 지포스 RTX 5070 Ti AORUS MASTER 16GB",
  "brand": "GIGABYTE",
  "price": 1551000,
  "performance_score": 33706,
  "image_url": null,
  "chipset": "GeForce RTX 5070 Ti",
  "memory_type": "GDDR7",
  "memory_capacity": 16,
  "length_mm": 360,
  "recommended_power": 750,
  "uses_16pin": true,
  "pcie_8pin_count": 3,
  "ports": "HD
```

</details>

<details><summary><b>P07#2</b> VRAM 16GB 이상인 RTX 그래픽카드 — pass · 결과 표 41개</summary>

- 의도: 두 조건
- 요청: `{"question": "VRAM 16GB 이상인 RTX 그래픽카드", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.96, "model": "jev-1.14.0", "latency_ms": 188, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 38881 ms = 판정 188 + 생성 38658 + 실행 3 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "445", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.960", "retry_count": "1", "latency_ms": "38853"}
- 결과: 41행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports

```sql
SELECT m.*, g.chipset, g.memory_type, g.memory_capacity, g.length_mm, g.recommended_power, g.uses_16pin, g.pcie_8pin_count, g.ports FROM modules m JOIN graphic_cards g ON g.module_id = m.module_id WHERE g.memory_capacity >= 16 AND g.chipset LIKE '%RTX%'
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
  "module_id": 461,
  "category_id": 4,
  "name": "ASUS TUF Gaming 지포스 RTX 4060 Ti OC 16GB",
  "brand": "ASUS",
  "price": 801000,
  "performance_score": 23274,
  "image_url": null,
  "chipset": "GeForce RTX 4060 Ti",
  "memory_type": "GDDR6",
  "memory_capacity": 16,
  "length_mm": 295,
  "recommended_power": 550,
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

<details><summary><b>P08#2</b> RTX 4060 Ti 그래픽카드 전부 — pass · 0행</summary>

- 의도: 칩셋 이름 표기 (Ti 구분)
- 요청: `{"question": "RTX 4060 Ti 그래픽카드 전부", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.89, "model": "jev-1.14.0", "latency_ms": 193, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 10093 ms = 판정 193 + 생성 9885 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "448", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.890", "retry_count": "1", "latency_ms": "10084"}
- 결과: 0행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports

```sql
SELECT m.*, g.* FROM modules m JOIN graphic_cards g ON g.module_id = m.module_id WHERE g.chipset = 'RTX 4060 Ti'
```

</details>

<details><summary><b>P09#2</b> 길이 250mm 이하 그래픽카드 — server_error · 빨강·서버 연결 실패</summary>

- 의도: 길이
- 요청: `{"question": "길이 250mm 이하 그래픽카드", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.99, "model": "jev-1.14.0", "latency_ms": 192, "rejected": false}
- 응답: HTTP 503, code NL2SQL_UNAVAILABLE, message 자연어 처리 서버에 연결할 수 없습니다.
- 시간: 총 60265 ms = 판정 192 + 생성 - + 실행 - ms (+ 그 밖의 오버헤드)
- nl2sql 오류: nl2sql 호출 실패 (연결·타임아웃)
- 내역 기록: 정상 · 0행

</details>

<details><summary><b>P10#2</b> 16핀 쓰는 그래픽카드 알려줘 — pass · 결과 표 39개</summary>

- 의도: 불리언
- 요청: `{"question": "16핀 쓰는 그래픽카드 알려줘", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.99, "model": "jev-1.14.0", "latency_ms": 237, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1540 ms = 판정 237 + 생성 1267 + 실행 3 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "450", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.990", "retry_count": "1", "latency_ms": "1510"}
- 결과: 39행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, g.chipset, g.memory_type, g.memory_capacity, g.length_mm, g.recommended_power, g.uses_16pin, g.pcie_8pin_count, g.ports FROM modules m JOIN graphic_cards g ON g.module_id = m.module_id WHERE g.uses_16pin = 1 ORDER BY m.price ASC
```

```json
[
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
  "module_id": 502,
  "category_id": 4,
  "name": "MSI 지포스 RTX 5070 벤투스 3X OC 12GB",
  "brand": "MSI",
  "price": 952000,
  "performance_score": 29590,
  "image_url": null,
  "chipset": "GeForce RTX 5070",
  "memory_type": "GDDR7",
  "memory_capacity": 12,
  "length_mm": 282,
  "recommended_power": 650,
  "uses_16pin": true,
  "pcie_8pin_count": 2,
  "ports": "HDMI 2.1b x1, DP 2.1b x3"
 },
 {
  "module_id": 470,
  "category_id": 4,
  "name": "GIGABYTE 지포스 RTX 5070 EAGLE OC 12GB",
  "brand": "GIGABYTE",
  "price": 988000,
  "performance_score": 29574,
  "image_url": null,
  "chipset": "GeForce RTX 5070",
  "memory_type": "GDDR7",
  "memory_capacity": 12,
  "length_mm": 289,
  "recommended_power": 650,
  "uses_16pin": true,
  "pcie_8pin_count": 2,
  "ports": "HDMI 2.1b x1, DP 2.1b x3"
 },
 {
  "module_id": 532,
  "category_id": 4,
  "name": "갤럭시 GALAX 지포스 RTX 5070 EX 게이머 OC 12GB",
  "brand": "갤럭시",
  "price": 1003000,
  "performance_score": 29584,
  "image_url": null,
  "chipset": "GeForce RTX 5070",
  "memory_type": "GDDR7",
  "memory_capacity": 12,
  "length_mm": 298,
  "recommended_power": 650,
  "uses_16pin": true,
  "pcie_8pin_count": 2,
  "ports": "HDMI 2.1b x1, DP 2.1b x3"
 },
 {
  "module_id": 564,
  "category_id": 4,
  "name": "ASUS TUF Gaming 지포스 RTX 5070 OC 12GB",
  "brand": "ASUS",
  "price": 1034000,
  "performance_score": 29757,
  "image_url": null,
  "chipset": "GeForce RTX 5070",
  "memory_type": "GDDR7",
  "memory_capacity": 12,
  "length_mm": 324,
  "recommended_power": 650,
  "uses_16pin": true,
  "pcie_8pin_count": 2,
  "ports": "HDMI 2.
```

</details>

<details><summary><b>P11#2</b> SFX 파워 보여줘 — pass · 결과 표 13개</summary>

- 의도: 파워 폼팩터
- 요청: `{"question": "SFX 파워 보여줘", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.81, "model": "jev-1.14.0", "latency_ms": 190, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1328 ms = 판정 190 + 생성 1118 + 실행 1 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "452", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.810", "retry_count": "1", "latency_ms": "1312"}
- 결과: 13행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url

```sql
SELECT m.* FROM modules m JOIN power p ON p.module_id = m.module_id WHERE p.form_factor = 'SFX'
```

```json
[
 {
  "module_id": 606,
  "category_id": 5,
  "name": "Corsair SF750",
  "brand": "Corsair",
  "price": 229000,
  "performance_score": 92,
  "image_url": null
 },
 {
  "module_id": 651,
  "category_id": 5,
  "name": "Corsair SF600",
  "brand": "Corsair",
  "price": 203000,
  "performance_score": 92,
  "image_url": null
 },
 {
  "module_id": 652,
  "category_id": 5,
  "name": "Corsair SF1000",
  "brand": "Corsair",
  "price": 292000,
  "performance_score": 92,
  "image_url": null
 },
 {
  "module_id": 669,
  "category_id": 5,
  "name": "FSP DAGGER PRO 650W SFX 80PLUS GOLD ATX3.0",
  "brand": "FSP",
  "price": 186000,
  "performance_score": 90,
  "image_url": null
 },
 {
  "module_id": 670,
  "category_id": 5,
  "name": "FSP DAGGER PRO 750W SFX 80PLUS GOLD ATX3.0",
  "brand": "FSP",
  "price": 210000,
  "performance_score": 90,
  "image_url": null
 }
]
```

</details>

<details><summary><b>P12#2</b> 골드 등급 750W 파워 — pass · 결과 표 20개</summary>

- 의도: 인증 값 표기
- 요청: `{"question": "골드 등급 750W 파워", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.94, "model": "jev-1.14.0", "latency_ms": 184, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1716 ms = 판정 184 + 생성 1488 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "454", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.940", "retry_count": "1", "latency_ms": "1677"}
- 결과: 20행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, rated_power, certification, has_16pin, pcie_8pin_count, form_factor

```sql
SELECT m.*, p.rated_power, p.certification, p.has_16pin, p.pcie_8pin_count, p.form_factor FROM modules m JOIN power p ON p.module_id = m.module_id WHERE p.rated_power = 750 AND p.certification = '80PLUS GOLD' ORDER BY m.price ASC
```

```json
[
 {
  "module_id": 613,
  "category_id": 5,
  "name": "마이크로닉스 WIZMAX 750W 80PLUS GOLD 풀모듈러 ATX3.1",
  "brand": "마이크로닉스",
  "price": 144000,
  "performance_score": 90,
  "image_url": null,
  "rated_power": 750,
  "certification": "80PLUS GOLD",
  "has_16pin": true,
  "pcie_8pin_count": 4,
  "form_factor": "ATX"
 },
 {
  "module_id": 747,
  "category_id": 5,
  "name": "Antec NeoECO 750 GOLD",
  "brand": "Antec",
  "price": 144000,
  "performance_score": 90,
  "image_url": null,
  "rated_power": 750,
  "certification": "80PLUS GOLD",
  "has_16pin": false,
  "pcie_8pin_count": 4,
  "form_factor": "ATX"
 },
 {
  "module_id": 635,
  "category_id": 5,
  "name": "시소닉 G12 GC-750 GOLD",
  "brand": "시소닉",
  "price": 144000,
  "performance_score": 90,
  "image_url": null,
  "rated_power": 750,
  "certification": "80PLUS GOLD",
  "has_16pin": false,
  "pcie_8pin_count": 4,
  "form_factor": "ATX"
 },
 {
  "module_id": 661,
  "category_id": 5,
  "name": "슈퍼플라워 LEADEX III GOLD 750W",
  "brand": "슈퍼플라워",
  "price": 145000,
  "performance_score": 90,
  "image_url": null,
  "rated_power": 750,
  "certification": "80PLUS GOLD",
  "has_16pin": false,
  "pcie_8pin_count": 4,
  "form_factor": "ATX"
 },
 {
  "module_id": 730,
  "category_id": 5,
  "name": "MSI MAG A750GL PCIE5 GOLD",
  "brand": "MSI",
  "price": 148000,
  "performance_score": 90,
  "image_url": null,
  "rated_power": 750,
  "certification": "80PLUS GOLD",
  "has_16pin": true,
  "pcie_8pin_count": 4,
  "form_factor": "ATX"
 }
]
```

</details>

<details><summary><b>P13#2</b> 1000W 이상 티타늄 파워 — pass · 결과 표 5개</summary>

- 의도: 인증 값 표기
- 요청: `{"question": "1000W 이상 티타늄 파워", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.84, "model": "jev-1.14.0", "latency_ms": 189, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1722 ms = 판정 189 + 생성 1501 + 실행 3 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "457", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.840", "retry_count": "1", "latency_ms": "1696"}
- 결과: 5행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, rated_power, certification, has_16pin, pcie_8pin_count, form_factor

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, p.rated_power, p.certification, p.has_16pin, p.pcie_8pin_count, p.form_factor FROM modules m JOIN power p ON p.module_id = m.module_id WHERE p.rated_power >= 1000 AND p.certification = '80PLUS TITANIUM' ORDER BY m.price ASC
```

```json
[
 {
  "module_id": 700,
  "category_id": 5,
  "name": "be quiet! DARK POWER 13 1000W TITANIUM",
  "brand": "be quiet!",
  "price": 308000,
  "performance_score": 94,
  "image_url": null,
  "rated_power": 1000,
  "certification": "80PLUS TITANIUM",
  "has_16pin": true,
  "pcie_8pin_count": 6,
  "form_factor": "ATX"
 },
 {
  "module_id": 631,
  "category_id": 5,
  "name": "시소닉 PRIME TX-1000 TITANIUM",
  "brand": "시소닉",
  "price": 317000,
  "performance_score": 94,
  "image_url": null,
  "rated_power": 1000,
  "certification": "80PLUS TITANIUM",
  "has_16pin": true,
  "pcie_8pin_count": 6,
  "form_factor": "ATX"
 },
 {
  "module_id": 632,
  "category_id": 5,
  "name": "시소닉 PRIME TX-1300 TITANIUM",
  "brand": "시소닉",
  "price": 382000,
  "performance_score": 94,
  "image_url": null,
  "rated_power": 1300,
  "certification": "80PLUS TITANIUM",
  "has_16pin": true,
  "pcie_8pin_count": 8,
  "form_factor": "ATX"
 },
 {
  "module_id": 633,
  "category_id": 5,
  "name": "시소닉 PRIME TX-1600 TITANIUM",
  "brand": "시소닉",
  "price": 447000,
  "performance_score": 94,
  "image_url": null,
  "rated_power": 1600,
  "certification": "80PLUS TITANIUM",
  "has_16pin": true,
  "pcie_8pin_count": 8,
  "form_factor": "ATX"
 },
 {
  "module_id": 656,
  "category_id": 5,
  "name": "Corsair AX1600i",
  "brand": "Corsair",
  "price": 517000,
  "performance_score": 94,
  "image_url": null,
  "rated_power": 1600,
  "certification": "80PLUS TITANIUM",
  "has_16pin": true,
  "pcie_8pin_count": 8,
  "form_factor": "ATX"
 }
]
```

</details>

<details><summary><b>P14#2</b> 2TB SSD 중 읽기 속도 7000 이상 — pass · 결과 표 23개</summary>

- 의도: 용량 표기 (2000/2048 혼재)
- 요청: `{"question": "2TB SSD 중 읽기 속도 7000 이상", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.98, "model": "jev-1.14.0", "latency_ms": 202, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1591 ms = 판정 202 + 생성 1361 + 실행 3 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "459", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.980", "retry_count": "1", "latency_ms": "1569"}
- 결과: 23행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, form_factor, capacity, read_speed, write_speed

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, s.form_factor, s.capacity, s.read_speed, s.write_speed FROM modules m JOIN ssds s ON s.module_id = m.module_id WHERE s.capacity BETWEEN 1920 AND 2048 AND s.read_speed >= 7000
```

```json
[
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
  "module_id": 759,
  "category_id": 6,
  "name": "삼성전자 990 EVO Plus M.2 NVMe 2TB",
  "brand": "삼성전자",
  "price": 245000,
  "performance_score": 45241,
  "image_url": null,
  "form_factor": "M.2 2280",
  "capacity": 2000,
  "read_speed": 7250,
  "write_speed": 6300
 },
 {
  "module_id": 764,
  "category_id": 6,
  "name": "삼성전자 980 PRO M.2 NVMe 2TB",
  "brand": "삼성전자",
  "price": 255000,
  "performance_score": 41176,
  "image_url": null,
  "form_factor": "M.2 2280",
  "capacity": 2000,
  "read_speed": 7000,
  "write_speed": 5000
 },
 {
  "module_id": 775,
  "category_id": 6,
  "name": "SK하이닉스 Platinum P41 M.2 NVMe 2TB",
  "brand": "SK하이닉스",
  "price": 255000,
  "performance_score": 44424,
  "image_url": null,
  "form_factor": "M.2 2280",
  "capacity": 2000,
  "read_speed": 7000,
  "write_speed": 6500
 }
]
```

</details>

<details><summary><b>P15#2</b> 2.5인치 SSD 보여줘 — pass · 결과 표 32개</summary>

- 의도: 폼팩터 값 표기
- 요청: `{"question": "2.5인치 SSD 보여줘", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.98, "model": "jev-1.14.0", "latency_ms": 200, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1207 ms = 판정 200 + 생성 960 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "461", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.980", "retry_count": "1", "latency_ms": "1165"}
- 결과: 32행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, module_id, form_factor, capacity, read_speed, write_speed

```sql
SELECT m.*, s.* FROM modules m JOIN ssds s ON s.module_id = m.module_id WHERE s.form_factor = '2.5인치'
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
  "module_id": 767,
  "category_id": 6,
  "name": "삼성전자 870 EVO 250GB",
  "brand": "삼성전자",
  "price": 48000,
  "performance_score": 3506,
  "image_url": null,
  "form_factor": "2.5인치",
  "capacity": 250,
  "read_speed": 560,
  "write_speed": 371
 },
 {
  "module_id": 768,
  "category_id": 6,
  "name": "삼성전자 870 EVO 1TB",
  "brand": "삼성전자",
  "price": 125000,
  "performance_score": 4227,
  "image_url": null,
  "form_factor": "2.5인치",
  "capacity": 1000,
  "read_speed": 560,
  "write_speed": 530
 },
 {
  "module_id": 769,
  "category_id": 6,
  "name": "삼성전자 870 EVO 2TB",
  "brand": "삼성전자",
  "price": 235000,
  "performance_score": 4566,
  "image_url": null,
  "form_factor": "2.5인치",
  "capacity": 2000,
  "read_speed": 560,
  "write_speed": 530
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
 }
]
```

</details>

<details><summary><b>P16#2</b> Seagate HDD 중 8TB 이상 — pass · 결과 표 33개</summary>

- 의도: 브랜드 + 용량(TB 단위)
- 요청: `{"question": "Seagate HDD 중 8TB 이상", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.99, "model": "jev-1.14.0", "latency_ms": 214, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1298 ms = 판정 214 + 생성 1038 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "463", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.990", "retry_count": "1", "latency_ms": "1257"}
- 결과: 33행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, interface_type, capacity, rpm, buffer_memory

```sql
SELECT m.*, h.interface_type, h.capacity, h.rpm, h.buffer_memory FROM modules m JOIN hdds h ON h.module_id = m.module_id WHERE m.brand = 'Seagate' AND h.capacity >= 8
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
  "module_id": 914,
  "category_id": 7,
  "name": "Seagate BarraCuda 5400/256M 8TB",
  "brand": "Seagate",
  "price": 264000,
  "performance_score": 1436,
  "image_url": null,
  "interface_type": "SATA3",
  "capacity": 8,
  "rpm": 5400,
  "buffer_memory": 256
 },
 {
  "module_id": 971,
  "category_id": 7,
  "name": "Seagate IronWolf 7200/256M 8TB",
  "brand": "Seagate",
  "price": 296000,
  "performance_score": 1736,
  "image_url": null,
  "interface_type": "SATA3",
  "capacity": 8,
  "rpm": 7200,
  "buffer_memory": 256
 },
 {
  "module_id": 972,
  "category_id": 7,
  "name": "Seagate IronWolf 7200/256M 10TB",
  "brand": "Seagate",
  "price": 360000,
  "performance_score": 2031,
  "image_url": null,
  "interface_type": "SATA3",
  "capacity": 10,
  "rpm": 7200,
  "buffer_memory": 256
 },
 {
  "module_id": 975,
  "category_id": 7,
  "name": "Seagate IronWolf Pro 7200/256M 8TB",
  "brand": "Seagate",
  "price": 328000,
  "performance_score": 1676,
  "image_url": null,
  "interface_type": "SATA3",
  "capacity": 8,
  "rpm": 7200,
  "buffer_memory": 256
 }
]
```

</details>

<details><summary><b>P17#2</b> DDR5 6000MT/s 32GB 램 — pass · 결과 표 15개</summary>

- 의도: 세 조건
- 요청: `{"question": "DDR5 6000MT/s 32GB 램", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.96, "model": "jev-1.14.0", "latency_ms": 194, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 52637 ms = 판정 194 + 생성 52419 + 실행 3 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "465", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.960", "retry_count": "1", "latency_ms": "52619"}
- 결과: 15행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, ram_module_id, memory_spec, capacity, clock, package_count

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, r.module_id AS ram_module_id, r.memory_spec, r.capacity, r.clock, r.package_count FROM modules m JOIN rams r ON r.module_id = m.module_id WHERE r.memory_spec = 'DDR5' AND r.capacity = 32 AND r.clock = 6000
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
  "ram_module_id": 305,
  "memory_spec": "DDR5",
  "capacity": 32,
  "clock": 6000,
  "package_count": 2
 },
 {
  "module_id": 327,
  "category_id": 3,
  "name": "G.SKILL Trident Z5 Neo DDR5-6000 CL30 32GB(16Gx2)",
  "brand": "G.SKILL",
  "price": 176000,
  "performance_score": 96000,
  "image_url": null,
  "ram_module_id": 327,
  "memory_spec": "DDR5",
  "capacity": 32,
  "clock": 6000,
  "package_count": 2
 },
 {
  "module_id": 348,
  "category_id": 3,
  "name": "G.SKILL Trident Z5 RGB DDR5-6000 CL30 32GB(16Gx2)",
  "brand": "G.SKILL",
  "price": 183000,
  "performance_score": 96000,
  "image_url": null,
  "ram_module_id": 348,
  "memory_spec": "DDR5",
  "capacity": 32,
  "clock": 6000,
  "package_count": 2
 },
 {
  "module_id": 357,
  "category_id": 3,
  "name": "G.SKILL Flare X5 DDR5-6000 CL30 32GB(16Gx2)",
  "brand": "G.SKILL",
  "price": 169000,
  "performance_score": 96000,
  "image_url": null,
  "ram_module_id": 357,
  "memory_spec": "DDR5",
  "capacity": 32,
  "clock": 6000,
  "package_count": 2
 },
 {
  "module_id": 364,
  "category_id": 3,
  "name": "G.SKILL Ripjaws S5 DDR5-6000 CL30 32GB(16Gx2)",
  "brand": "G.SKILL",
  "price": 163000,
  "performance_score": 96000,
  "image_url": null,
  "ram_module_id": 364,
  "memory_spec": "DDR5",
  "capacity": 32,
  "clock": 6000,
  "package_count": 2
 }
]
```

</details>

<details><summary><b>P18#2</b> 2개짜리 키트로 된 64GB 램 — pass · 결과 표 30개</summary>

- 의도: 키트 구성
- 요청: `{"question": "2개짜리 키트로 된 64GB 램", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.98, "model": "jev-1.14.0", "latency_ms": 201, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1394 ms = 판정 201 + 생성 1164 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "467", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.980", "retry_count": "1", "latency_ms": "1371"}
- 결과: 30행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url

```sql
SELECT m.* FROM modules m JOIN rams r ON r.module_id = m.module_id WHERE r.package_count = 2 AND r.capacity = 64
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
  "module_id": 314,
  "category_id": 3,
  "name": "Corsair Vengeance LPX DDR4-3200 CL16 64GB(32Gx2)",
  "brand": "Corsair",
  "price": 199000,
  "performance_score": 51200,
  "image_url": null
 },
 {
  "module_id": 319,
  "category_id": 3,
  "name": "Corsair Vengeance LPX DDR4-3600 CL18 64GB(32Gx2)",
  "brand": "Corsair",
  "price": 218000,
  "performance_score": 57600,
  "image_url": null
 },
 {
  "module_id": 322,
  "category_id": 3,
  "name": "TeamGroup T-Force Delta RGB DDR5-6000 CL30 64GB(32Gx2)",
  "brand": "TeamGroup",
  "price": 317000,
  "performance_score": 96000,
  "image_url": null
 },
 {
  "module_id": 325,
  "category_id": 3,
  "name": "TeamGroup T-Force Delta RGB DDR5-6400 CL32 64GB(32Gx2)",
  "brand": "TeamGroup",
  "price": 334000,
  "performance_score": 102400,
  "image_url": null
 }
]
```

</details>

<details><summary><b>P19#2</b> AM5 CPU 중 내장그래픽 있는 것 — pass · 결과 표 24개</summary>

- 의도: 불리언 + 소켓
- 요청: `{"question": "AM5 CPU 중 내장그래픽 있는 것", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.99, "model": "jev-1.14.0", "latency_ms": 201, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1389 ms = 판정 201 + 생성 1160 + 실행 3 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "469", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.990", "retry_count": "1", "latency_ms": "1367"}
- 결과: 24행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable

```sql
SELECT m.*, c.* FROM modules m JOIN cpus c ON c.module_id = m.module_id WHERE c.socket = 'AM5' AND c.has_graphics = 1 ORDER BY m.price ASC
```

```json
[
 {
  "module_id": 125,
  "category_id": 1,
  "name": "AMD 라이젠5 8500G",
  "brand": "AMD",
  "price": 229000,
  "performance_score": 20500,
  "image_url": null,
  "socket": "AM5",
  "cores": 6,
  "threads": 12,
  "has_graphics": true,
  "clock_speed": "3.5GHz",
  "tdp_watt": 65,
  "overclockable": true
 },
 {
  "module_id": 148,
  "category_id": 1,
  "name": "AMD 라이젠5 7600 (멀티팩)",
  "brand": "AMD",
  "price": 234000,
  "performance_score": 27000,
  "image_url": null,
  "socket": "AM5",
  "cores": 6,
  "threads": 12,
  "has_graphics": true,
  "clock_speed": "3.8GHz",
  "tdp_watt": 65,
  "overclockable": true
 },
 {
  "module_id": 113,
  "category_id": 1,
  "name": "AMD 라이젠5 7600",
  "brand": "AMD",
  "price": 249000,
  "performance_score": 27000,
  "image_url": null,
  "socket": "AM5",
  "cores": 6,
  "threads": 12,
  "has_graphics": true,
  "clock_speed": "3.8GHz",
  "tdp_watt": 65,
  "overclockable": true
 },
 {
  "module_id": 114,
  "category_id": 1,
  "name": "AMD 라이젠5 7600X",
  "brand": "AMD",
  "price": 279000,
  "performance_score": 28800,
  "image_url": null,
  "socket": "AM5",
  "cores": 6,
  "threads": 12,
  "has_graphics": true,
  "clock_speed": "4.7GHz",
  "tdp_watt": 105,
  "overclockable": true
 },
 {
  "module_id": 126,
  "category_id": 1,
  "name": "AMD 라이젠5 8600G",
  "brand": "AMD",
  "price": 289000,
  "performance_score": 23800,
  "image_url": null,
  "socket": "AM5",
  "cores": 6,
  "threads": 12,
  "has_graphics": true,
  "clock_speed": "4.3GHz",
  "tdp_watt": 65,
  "overclockable": true
 }
]
```

</details>

<details><summary><b>P20#2</b> TDP 65W 이하 CPU — pass · 결과 표 99개</summary>

- 의도: TDP
- 요청: `{"question": "TDP 65W 이하 CPU", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.99, "model": "jev-1.14.0", "latency_ms": 198, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1599 ms = 판정 198 + 생성 1343 + 실행 3 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "471", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.990", "retry_count": "1", "latency_ms": "1548"}
- 결과: 99행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url FROM modules m JOIN cpus c ON c.module_id = m.module_id WHERE c.tdp_watt <= 65
```

```json
[
 {
  "module_id": 1,
  "category_id": 1,
  "name": "인텔 코어 i3-12100",
  "brand": "인텔",
  "price": 159000,
  "performance_score": 14000,
  "image_url": null
 },
 {
  "module_id": 2,
  "category_id": 1,
  "name": "인텔 코어 i3-12100F",
  "brand": "인텔",
  "price": 119000,
  "performance_score": 14000,
  "image_url": null
 },
 {
  "module_id": 3,
  "category_id": 1,
  "name": "인텔 코어 i3-12300",
  "brand": "인텔",
  "price": 169000,
  "performance_score": 14800,
  "image_url": null
 },
 {
  "module_id": 4,
  "category_id": 1,
  "name": "인텔 코어 i5-12400",
  "brand": "인텔",
  "price": 199000,
  "performance_score": 19400,
  "image_url": null
 },
 {
  "module_id": 5,
  "category_id": 1,
  "name": "인텔 코어 i5-12400F",
  "brand": "인텔",
  "price": 149000,
  "performance_score": 19400,
  "image_url": null
 }
]
```

</details>

<details><summary><b>P21#2</b> 오버클럭 되는 LGA1700 CPU — pass · 결과 표 24개</summary>

- 의도: 불리언 + 소켓
- 요청: `{"question": "오버클럭 되는 LGA1700 CPU", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.98, "model": "jev-1.14.0", "latency_ms": 195, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1238 ms = 판정 195 + 생성 1018 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "473", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.980", "retry_count": "1", "latency_ms": "1217"}
- 결과: 24행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url FROM modules m JOIN cpus c ON c.module_id = m.module_id WHERE c.overclockable = 1 AND c.socket = 'LGA1700'
```

```json
[
 {
  "module_id": 9,
  "category_id": 1,
  "name": "인텔 코어 i5-12600K",
  "brand": "인텔",
  "price": 269000,
  "performance_score": 27600,
  "image_url": null
 },
 {
  "module_id": 10,
  "category_id": 1,
  "name": "인텔 코어 i5-12600KF",
  "brand": "인텔",
  "price": 239000,
  "performance_score": 27600,
  "image_url": null
 },
 {
  "module_id": 13,
  "category_id": 1,
  "name": "인텔 코어 i7-12700K",
  "brand": "인텔",
  "price": 409000,
  "performance_score": 34500,
  "image_url": null
 },
 {
  "module_id": 14,
  "category_id": 1,
  "name": "인텔 코어 i7-12700KF",
  "brand": "인텔",
  "price": 379000,
  "performance_score": 34500,
  "image_url": null
 },
 {
  "module_id": 17,
  "category_id": 1,
  "name": "인텔 코어 i9-12900K",
  "brand": "인텔",
  "price": 589000,
  "performance_score": 41000,
  "image_url": null
 }
]
```

</details>

<details><summary><b>P22#2</b> 16코어 이상 CPU 가격 낮은 순 — pass · 결과 표 40개</summary>

- 의도: 코어 + 정렬
- 요청: `{"question": "16코어 이상 CPU 가격 낮은 순", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.99, "model": "jev-1.14.0", "latency_ms": 209, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1277 ms = 판정 209 + 생성 1032 + 실행 3 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "476", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.990", "retry_count": "1", "latency_ms": "1246"}
- 결과: 40행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url

```sql
SELECT m.* FROM modules m JOIN cpus c ON c.module_id = m.module_id WHERE c.cores >= 16 ORDER BY m.price ASC
```

```json
[
 {
  "module_id": 143,
  "category_id": 1,
  "name": "인텔 코어 i7-14700F (벌크)",
  "brand": "인텔",
  "price": 404000,
  "performance_score": 46000,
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
 },
 {
  "module_id": 35,
  "category_id": 1,
  "name": "인텔 코어 i7-13700F",
  "brand": "인텔",
  "price": 429000,
  "performance_score": 41000,
  "image_url": null
 },
 {
  "module_id": 60,
  "category_id": 1,
  "name": "인텔 코어 i7-14700F",
  "brand": "인텔",
  "price": 439000,
  "performance_score": 46000,
  "image_url": null
 },
 {
  "module_id": 48,
  "category_id": 1,
  "name": "인텔 코어 i7-13700T",
  "brand": "인텔",
  "price": 449000,
  "performance_score": 31000,
  "image_url": null
 }
]
```

</details>

<details><summary><b>P23#2</b> Z790 보드 중 DDR5 지원하는 것 — pass · 결과 표 18개</summary>

- 의도: 칩셋 + 규격
- 요청: `{"question": "Z790 보드 중 DDR5 지원하는 것", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.96, "model": "jev-1.14.0", "latency_ms": 201, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1504 ms = 판정 201 + 생성 1281 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "481", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.960", "retry_count": "1", "latency_ms": "1487"}
- 결과: 18행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url FROM modules m JOIN main_boards mb ON mb.module_id = m.module_id WHERE mb.chipset = 'Z790' AND mb.memory_spec = 'DDR5'
```

```json
[
 {
  "module_id": 152,
  "category_id": 2,
  "name": "GIGABYTE Z790 AORUS ELITE AX",
  "brand": "GIGABYTE",
  "price": 389000,
  "performance_score": null,
  "image_url": null
 },
 {
  "module_id": 157,
  "category_id": 2,
  "name": "ASUS ROG MAXIMUS Z790 HERO",
  "brand": "ASUS",
  "price": 899000,
  "performance_score": null,
  "image_url": null
 },
 {
  "module_id": 158,
  "category_id": 2,
  "name": "ASUS ROG STRIX Z790-E GAMING WIFI II",
  "brand": "ASUS",
  "price": 659000,
  "performance_score": null,
  "image_url": null
 },
 {
  "module_id": 159,
  "category_id": 2,
  "name": "ASUS ROG STRIX Z790-F GAMING WIFI II",
  "brand": "ASUS",
  "price": 559000,
  "performance_score": null,
  "image_url": null
 },
 {
  "module_id": 160,
  "category_id": 2,
  "name": "ASUS ROG STRIX Z790-A GAMING WIFI II",
  "brand": "ASUS",
  "price": 519000,
  "performance_score": null,
  "image_url": null
 }
]
```

</details>

<details><summary><b>P24#2</b> 메모리 슬롯이 2개인 메인보드 — pass · 결과 표 30개</summary>

- 의도: 슬롯 수
- 요청: `{"question": "메모리 슬롯이 2개인 메인보드", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.94, "model": "jev-1.14.0", "latency_ms": 180, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1594 ms = 판정 180 + 생성 1370 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "483", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.940", "retry_count": "1", "latency_ms": "1555"}
- 결과: 30행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, mb.socket, mb.form_factor, mb.memory_spec, mb.memory_slots, mb.max_memory_gb, mb.has_video_output, mb.chipset FROM modules m JOIN main_boards mb ON mb.module_id = m.module_id WHERE mb.memory_slots = 2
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

<details><summary><b>P25#2</b> 라이젠7 7800X3D랑 맞는 메인보드 — pass · 결과 표 59개</summary>

- 의도: 호환 뷰 (제품명 검색)
- 요청: `{"question": "라이젠7 7800X3D랑 맞는 메인보드", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.95, "model": "jev-1.14.0", "latency_ms": 227, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 55845 ms = 판정 227 + 생성 55585 + 실행 4 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "486", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.950", "retry_count": "1", "latency_ms": "55820"}
- 결과: 59행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url FROM v_cpu_board_compat v JOIN modules m ON m.module_id = v.board_id WHERE v.cpu_id = (SELECT mc.module_id FROM modules mc JOIN cpus c ON c.module_id = mc.module_id WHERE mc.name LIKE '%7800X3D%' ORDER BY mc.price ASC LIMIT 1) ORDER BY m.price ASC
```

```json
[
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
  "module_id": 281,
  "category_id": 2,
  "name": "MSI PRO A620M-E",
  "brand": "MSI",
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
  "module_id": 280,
  "category_id": 2,
  "name": "ASUS PRIME A620M-E",
  "brand": "ASUS",
  "price": 119000,
  "performance_score": null,
  "image_url": null
 },
 {
  "module_id": 245,
  "category_id": 2,
  "name": "ASRock B840M-HDV/M.2",
  "brand": "ASRock",
  "price": 129000,
  "performance_score": null,
  "image_url": null
 }
]
```

</details>

<details><summary><b>P26#2</b> MSI 메인보드 중 가장 싼 것 — pass · 결과 표 1개</summary>

- 의도: 브랜드 + 최솟값
- 요청: `{"question": "MSI 메인보드 중 가장 싼 것", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.98, "model": "jev-1.14.0", "latency_ms": 197, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1699 ms = 판정 197 + 생성 1466 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "488", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.980", "retry_count": "1", "latency_ms": "1668"}
- 결과: 1행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url

```sql
SELECT m.* FROM modules m JOIN main_boards mb ON mb.module_id = m.module_id JOIN categories c ON c.category_id = m.category_id WHERE m.brand = 'MSI' AND c.category_name = 'MAINBOARD' ORDER BY m.price ASC LIMIT 1
```

```json
[
 {
  "module_id": 223,
  "category_id": 2,
  "name": "MSI PRO H610M-E DDR4",
  "brand": "MSI",
  "price": 95000,
  "performance_score": null,
  "image_url": null
 }
]
```

</details>

<details><summary><b>P27#2</b> 그래픽카드 브랜드별 개수 — pass · 결과 표 11개</summary>

- 의도: 집계 (브랜드 집합 비교)
- 요청: `{"question": "그래픽카드 브랜드별 개수", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.99, "model": "jev-1.14.0", "latency_ms": 183, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1122 ms = 판정 183 + 생성 927 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "490", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.990", "retry_count": "1", "latency_ms": "1114"}
- 결과: 11행, 컬럼 brand, count

```sql
SELECT m.brand, COUNT(*) AS count FROM modules m JOIN graphic_cards g ON g.module_id = m.module_id GROUP BY m.brand ORDER BY count DESC
```

```json
[
 {
  "brand": "GIGABYTE",
  "count": 32
 },
 {
  "brand": "MSI",
  "count": 23
 },
 {
  "brand": "ASUS",
  "count": 20
 },
 {
  "brand": "PowerColor",
  "count": 19
 },
 {
  "brand": "SAPPHIRE",
  "count": 15
 }
]
```

</details>

<details><summary><b>P28#2</b> 카테고리마다 가장 싼 부품 — pass · 결과 표 10개</summary>

- 의도: 그룹별 최솟값 (동점 포함)
- 요청: `{"question": "카테고리마다 가장 싼 부품", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.99, "model": "jev-1.14.0", "latency_ms": 194, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1422 ms = 판정 194 + 생성 1203 + 실행 5 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "492", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.990", "retry_count": "1", "latency_ms": "1406"}
- 결과: 10행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url

```sql
SELECT m.* FROM modules m JOIN (SELECT category_id, MIN(price) AS min_price FROM modules GROUP BY category_id) mp ON m.category_id = mp.category_id AND m.price = mp.min_price
```

```json
[
 {
  "module_id": 76,
  "category_id": 1,
  "name": "인텔 셀러론 G6900",
  "brand": "인텔",
  "price": 69000,
  "performance_score": 3800,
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
  "module_id": 300,
  "category_id": 2,
  "name": "ASUS PRIME A520M-E",
  "brand": "ASUS",
  "price": 79000,
  "performance_score": null,
  "image_url": null
 },
 {
  "module_id": 334,
  "category_id": 3,
  "name": "삼성전자 DDR4-2666 8GB",
  "brand": "삼성전자",
  "price": 28000,
  "performance_score": 21328,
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

<details><summary><b>J01#2</b> 50만원 이하로 컴퓨터 견적 맞춰줘 — pass · 결과 표 5개</summary>

- 의도: 견적 결과 검증 (호환·예산·구성)
- 요청: `{"question": "50만원 이하로 컴퓨터 견적 맞춰줘", "userId": 2}`
- 판정: {"status": "judged", "verdict": "recommendation", "confidence": 0.98, "model": "jev-1.14.0", "latency_ms": 190, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 3865 ms = 판정 190 + 생성 3625 + 실행 7 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "494", "user_id": "2", "status": "SUCCESS", "verdict": "recommendation", "verdict_confidence": "0.980", "retry_count": "1", "latency_ms": "3836"}
- 결과: 5행, 컬럼 category_name, module_id, category_id, name, brand, price, performance_score, image_url, total_price

```sql
WITH cpu AS (SELECT c.module_id FROM cpus c JOIN modules m ON m.module_id = c.module_id WHERE m.price <= 120000 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), board AS (SELECT v.board_id AS module_id FROM v_cpu_board_compat v JOIN cpu ON cpu.module_id = v.cpu_id JOIN modules m ON m.module_id = v.board_id WHERE m.price <= 100000 ORDER BY m.price ASC LIMIT 1), ram AS (SELECT v.ram_id AS module_id FROM v_ram_board_compat v JOIN board ON board.module_id = v.board_id JOIN rams r ON r.module_id = v.ram_id JOIN modules m ON m.module_id = v.ram_id WHERE r.capacity >= 8 AND m.price <= 100000 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), psu AS (SELECT p.module_id FROM power p JOIN modules m ON m.module_id = p.module_id WHERE m.price <= 80000 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), ssd AS (SELECT s.module_id FROM ssds s JOIN modules m ON m.module_id = s.module_id WHERE s.capacity >= 256 AND m.price <= 80000 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), picked AS (SELECT module_id FROM cpu UNION ALL SELECT module_id FROM board UNION ALL SELECT module_id FROM ram UNION ALL SELECT module_id FROM psu UNION ALL SELECT module_id FROM ssd) SELECT ct.category_name, m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, SUM(m.price) OVER () AS total_price FROM picked p JOIN modules m ON m.module_id = p.module_id JOIN categories ct ON ct.category_id = m.category_id ORDER BY m.category_id
```

```json
[
 {
  "category_name": "CPU",
  "module_id": 88,
  "category_id": 1,
  "name": "AMD 라이젠5 5500GT",
  "brand": "AMD",
  "price": 119000,
  "performance_score": 19800,
  "image_url": null,
  "total_price": 395000
 },
 {
  "category_name": "MAINBOARD",
  "module_id": 300,
  "category_id": 2,
  "name": "ASUS PRIME A520M-E",
  "brand": "ASUS",
  "price": 79000,
  "performance_score": null,
  "image_url": null,
  "total_price": 395000
 },
 {
  "category_name": "RAM",
  "module_id": 426,
  "category_id": 3,
  "name": "TeamGroup T-Force Vulcan Z DDR4-3600 CL18 16GB(8Gx2)",
  "brand": "TeamGroup",
  "price": 54000,
  "performance_score": 57600,
  "image_url": null,
  "total_price": 395000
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
  "total_price": 395000
 },
 {
  "category_name": "SSD",
  "module_id": 800,
  "category_id": 6,
  "name": "Crucial T500 M.2 NVMe 500GB",
  "brand": "마이크론",
  "price": 78000,
  "performance_score": 37019,
  "image_url": null,
  "total_price": 395000
 }
]
```

</details>

<details><summary><b>J02#2</b> 80만원으로 사무용 컴퓨터 견적 맞춰줘. 그래픽카드 없이 내장그래픽으로 — pass · 결과 표 5개</summary>

- 의도: 견적 결과 검증 (호환·예산·구성)
- 요청: `{"question": "80만원으로 사무용 컴퓨터 견적 맞춰줘. 그래픽카드 없이 내장그래픽으로", "userId": 2}`
- 판정: {"status": "judged", "verdict": "recommendation", "confidence": 0.99, "model": "jev-1.14.0", "latency_ms": 197, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 6071 ms = 판정 197 + 생성 5847 + 실행 8 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "498", "user_id": "2", "status": "SUCCESS", "verdict": "recommendation", "verdict_confidence": "0.990", "retry_count": "1", "latency_ms": "6055"}
- 결과: 5행, 컬럼 category_name, module_id, category_id, name, brand, price, performance_score, image_url, total_price

```sql
WITH cpu AS (SELECT c.module_id FROM cpus c JOIN modules m ON m.module_id = c.module_id WHERE c.has_graphics = 1 ORDER BY m.price ASC LIMIT 1), board AS (SELECT m.module_id FROM modules m JOIN categories ct ON ct.category_id = m.category_id WHERE ct.category_name = 'MAINBOARD' ORDER BY m.price ASC LIMIT 1), ram AS (SELECT m.module_id FROM modules m JOIN categories ct ON ct.category_id = m.category_id WHERE ct.category_name = 'RAM' ORDER BY m.price ASC LIMIT 1), psu AS (SELECT m.module_id FROM modules m JOIN categories ct ON ct.category_id = m.category_id WHERE ct.category_name = 'POWER' ORDER BY m.price ASC LIMIT 1), ssd AS (SELECT m.module_id FROM modules m JOIN categories ct ON ct.category_id = m.category_id WHERE ct.category_name = 'SSD' ORDER BY m.price ASC LIMIT 1), picked AS (SELECT module_id FROM cpu UNION ALL SELECT module_id FROM board UNION ALL SELECT module_id FROM ram UNION ALL SELECT module_id FROM psu UNION ALL SELECT module_id FROM ssd) SELECT ct.category_name, m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, total_price FROM (SELECT p.module_id, SUM(m.price) OVER () AS total_price FROM picked p JOIN modules m ON m.module_id = p.module_id) tp JOIN modules m ON m.module_id = tp.module_id JOIN categories ct ON ct.category_id = m.category_id WHERE tp.total_price <= 800000 ORDER BY m.category_id
```

```json
[
 {
  "category_name": "CPU",
  "module_id": 76,
  "category_id": 1,
  "name": "인텔 셀러론 G6900",
  "brand": "인텔",
  "price": 69000,
  "performance_score": 3800,
  "image_url": null,
  "total_price": 273000
 },
 {
  "category_name": "MAINBOARD",
  "module_id": 300,
  "category_id": 2,
  "name": "ASUS PRIME A520M-E",
  "brand": "ASUS",
  "price": 79000,
  "performance_score": null,
  "image_url": null,
  "total_price": 273000
 },
 {
  "category_name": "RAM",
  "module_id": 334,
  "category_id": 3,
  "name": "삼성전자 DDR4-2666 8GB",
  "brand": "삼성전자",
  "price": 28000,
  "performance_score": 21328,
  "image_url": null,
  "total_price": 273000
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
  "total_price": 273000
 },
 {
  "category_name": "SSD",
  "module_id": 828,
  "category_id": 6,
  "name": "Kingston A400 240GB",
  "brand": "Kingston",
  "price": 35000,
  "performance_score": 2987,
  "image_url": null,
  "total_price": 273000
 }
]
```

</details>

<details><summary><b>J03#2</b> 500만원으로 최고 사양 게이밍 컴퓨터 견적 맞춰줘 — pass · 0행</summary>

- 의도: 견적 결과 검증 (호환·예산·구성)
- 요청: `{"question": "500만원으로 최고 사양 게이밍 컴퓨터 견적 맞춰줘", "userId": 2}`
- 판정: {"status": "judged", "verdict": "recommendation", "confidence": 0.99, "model": "jev-1.14.0", "latency_ms": 197, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 4052 ms = 판정 197 + 생성 3825 + 실행 18 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "501", "user_id": "2", "status": "SUCCESS", "verdict": "recommendation", "verdict_confidence": "0.990", "retry_count": "1", "latency_ms": "4043"}
- 결과: 0행, 컬럼 category_name, module_id, category_id, name, brand, price, performance_score, image_url, total_price

```sql
WITH cpu AS (SELECT c.module_id FROM cpus c JOIN modules m ON m.module_id = c.module_id ORDER BY m.performance_score DESC, m.price ASC LIMIT 1),
board AS (SELECT v.board_id AS module_id FROM v_cpu_board_compat v JOIN cpu ON cpu.module_id = v.cpu_id JOIN modules m ON m.module_id = v.board_id ORDER BY m.performance_score DESC, m.price ASC LIMIT 1),
ram AS (SELECT v.ram_id AS module_id FROM v_ram_board_compat v JOIN board ON board.module_id = v.board_id JOIN modules m ON m.module_id = v.ram_id ORDER BY m.performance_score DESC, m.price ASC LIMIT 1),
gpu AS (SELECT g.module_id FROM graphic_cards g JOIN modules m ON m.module_id = g.module_id ORDER BY m.performance_score DESC, m.price ASC LIMIT 1),
psu AS (SELECT v.power_id AS module_id FROM v_gpu_power_compat v JOIN gpu ON gpu.module_id = v.gpu_id JOIN modules m ON m.module_id = v.power_id ORDER BY m.performance_score DESC, m.price ASC LIMIT 1),
ssd AS (SELECT s.module_id FROM ssds s JOIN modules m ON m.module_id = s.module_id ORDER BY m.performance_score DESC, m.price ASC LIMIT 1),
picked AS (SELECT module_id FROM cpu UNION ALL SELECT module_id FROM board UNION ALL SELECT module_id FROM ram UNION ALL SELECT module_id FROM gpu UNION ALL SELECT module_id FROM psu UNION ALL SELECT module_id FROM ssd),
budget_total AS (SELECT SUM(m.price) AS total_price FROM picked p JOIN modules m ON m.module_id = p.module_id)
SELECT ct.category_name,
       m.module_id,
       m.category_id,
       m.name,
       m.brand,
       m.price,
       m.performance_score,
       m.image_url,
       bt.total_price
FROM picked p
JOIN modules m ON m.module_id = p.module_id
JOIN categories ct ON ct.category_id = m.category_id
CROSS JOIN budget_total bt
WHERE bt.total_price <= 5000000
ORDER BY m.category_id
```

</details>

<details><summary><b>J04#2</b> 100만원 이상 예산으로 컴퓨터 견적 맞춰줘. — pass · 결과 표 6개</summary>

- 의도: 견적 결과 검증 (호환·예산·구성)
- 요청: `{"question": "100만원 이상 예산으로 컴퓨터 견적 맞춰줘.", "budgetMin": 1000000, "userId": 2}`
- 판정: {"status": "judged", "verdict": "recommendation", "confidence": 0.99, "model": "jev-1.14.0", "latency_ms": 186, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 4229 ms = 판정 186 + 생성 3997 + 실행 9 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "504", "user_id": "2", "status": "SUCCESS", "verdict": "recommendation", "verdict_confidence": "0.990", "retry_count": "1", "latency_ms": "4196"}
- 결과: 6행, 컬럼 category_name, module_id, category_id, name, brand, price, performance_score, image_url, total_price

```sql
WITH cpu AS (SELECT c.module_id FROM cpus c JOIN modules m ON m.module_id = c.module_id ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), board AS (SELECT v.board_id AS module_id FROM v_cpu_board_compat v JOIN cpu ON cpu.module_id = v.cpu_id JOIN modules m ON m.module_id = v.board_id ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), ram AS (SELECT v.ram_id AS module_id FROM v_ram_board_compat v JOIN board ON board.module_id = v.board_id JOIN modules m ON m.module_id = v.ram_id ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), gpu AS (SELECT g.module_id FROM graphic_cards g JOIN modules m ON m.module_id = g.module_id ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), psu AS (SELECT v.power_id AS module_id FROM v_gpu_power_compat v JOIN gpu ON gpu.module_id = v.gpu_id JOIN modules m ON m.module_id = v.power_id ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), ssd AS (SELECT s.module_id FROM ssds s JOIN modules m ON m.module_id = s.module_id ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), picked AS (SELECT module_id FROM cpu UNION ALL SELECT module_id FROM board UNION ALL SELECT module_id FROM ram UNION ALL SELECT module_id FROM gpu UNION ALL SELECT module_id FROM psu UNION ALL SELECT module_id FROM ssd) SELECT ct.category_name, m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, SUM(m.price) OVER () AS total_price FROM picked p JOIN modules m ON m.module_id = p.module_id JOIN categories ct ON ct.category_id = m.category_id ORDER BY m.category_id
```

```json
[
 {
  "category_name": "CPU",
  "module_id": 136,
  "category_id": 1,
  "name": "AMD 라이젠9 9950X3D",
  "brand": "AMD",
  "price": 1049000,
  "performance_score": 69500,
  "image_url": null,
  "total_price": 7085000
 },
 {
  "category_name": "MAINBOARD",
  "module_id": 277,
  "category_id": 2,
  "name": "GIGABYTE A620M S2H",
  "brand": "GIGABYTE",
  "price": 109000,
  "performance_score": null,
  "image_url": null,
  "total_price": 7085000
 },
 {
  "category_name": "RAM",
  "module_id": 354,
  "category_id": 3,
  "name": "G.SKILL Trident Z5 RGB DDR5-7200 CL34 32GB(16Gx2)",
  "brand": "G.SKILL",
  "price": 212000,
  "performance_score": 115200,
  "image_url": null,
  "total_price": 7085000
 },
 {
  "category_name": "GPU",
  "module_id": 505,
  "category_id": 4,
  "name": "MSI 지포스 RTX 5090 게이밍 X 트리오 32GB",
  "brand": "MSI",
  "price": 4614000,
  "performance_score": 40334,
  "image_url": null,
  "total_price": 7085000
 },
 {
  "category_name": "POWER",
  "module_id": 700,
  "category_id": 5,
  "name": "be quiet! DARK POWER 13 1000W TITANIUM",
  "brand": "be quiet!",
  "price": 308000,
  "performance_score": 94,
  "image_url": null,
  "total_price": 7085000
 }
]
```

</details>

<details><summary><b>J05#2</b> 배틀그라운드, 포토샵 용도로 컴퓨터 견적 맞춰줘. — pass · 결과 표 6개</summary>

- 의도: 견적 결과 검증 (호환·예산·구성)
- 요청: `{"question": "배틀그라운드, 포토샵 용도로 컴퓨터 견적 맞춰줘.", "programs": ["배틀그라운드", "포토샵"], "userId": 2}`
- 판정: {"status": "judged", "verdict": "recommendation", "confidence": 0.98, "model": "jev-1.14.0", "latency_ms": 209, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 3393 ms = 판정 209 + 생성 3163 + 실행 5 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "506", "user_id": "2", "status": "SUCCESS", "verdict": "recommendation", "verdict_confidence": "0.980", "retry_count": "1", "latency_ms": "3381"}
- 결과: 6행, 컬럼 category_name, module_id, category_id, name, brand, price, performance_score, image_url, total_price

```sql
WITH cpu AS (
    SELECT c.module_id
    FROM cpus c
    JOIN modules m ON m.module_id = c.module_id
    WHERE c.cores >= 4
    ORDER BY m.performance_score DESC, m.price ASC
    LIMIT 1
), board AS (
    SELECT v.board_id AS module_id
    FROM v_cpu_board_compat v
    JOIN cpu ON cpu.module_id = v.cpu_id
    JOIN modules m ON m.module_id = v.board_id
    ORDER BY m.performance_score DESC, m.price ASC
    LIMIT 1
), ram AS (
    SELECT v.ram_id AS module_id
    FROM v_ram_board_compat v
    JOIN board ON board.module_id = v.board_id
    JOIN rams r ON r.module_id = v.ram_id
    JOIN modules m ON m.module_id = v.ram_id
    WHERE r.capacity >= 16
    ORDER BY m.performance_score DESC, m.price ASC
    LIMIT 1
), gpu AS (
    SELECT g.module_id
    FROM graphic_cards g
    JOIN modules m ON m.module_id = g.module_id
    WHERE g.memory_capacity >= 4
    ORDER BY m.performance_score DESC, m.price ASC
    LIMIT 1
), psu AS (
    SELECT v.power_id AS module_id
    FROM v_gpu_power_compat v
    JOIN gpu ON gpu.module_id = v.gpu_id
    JOIN modules m ON m.module_id = v.power_id
    ORDER BY m.performance_score DESC, m.price ASC
    LIMIT 1
), storage AS (
    SELECT s.module_id
    FROM ssds s
    JOIN modules m ON m.module_id = s.module_id
    WHERE s.capacity >= 30
    ORDER BY m.performance_score DESC, m.price ASC
    LIMIT 1
), picked AS (
    SELECT module_id FROM cpu
    UNION ALL SELECT module_id FROM board
    UNION ALL SELECT module_id FROM ram
    UNION ALL SELECT module_id FROM gpu
    UNION ALL SELECT module_id FROM psu
    UNION ALL SELECT module_id FROM storage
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
  "module_id": 136,
  "category_id": 1,
  "name": "AMD 라이젠9 9950X3D",
  "brand": "AMD",
  "price": 1049000,
  "performance_score": 69500,
  "image_url": null,
  "total_price": 7085000
 },
 {
  "category_name": "MAINBOARD",
  "module_id": 277,
  "category_id": 2,
  "name": "GIGABYTE A620M S2H",
  "brand": "GIGABYTE",
  "price": 109000,
  "performance_score": null,
  "image_url": null,
  "total_price": 7085000
 },
 {
  "category_name": "RAM",
  "module_id": 354,
  "category_id": 3,
  "name": "G.SKILL Trident Z5 RGB DDR5-7200 CL34 32GB(16Gx2)",
  "brand": "G.SKILL",
  "price": 212000,
  "performance_score": 115200,
  "image_url": null,
  "total_price": 7085000
 },
 {
  "category_name": "GPU",
  "module_id": 505,
  "category_id": 4,
  "name": "MSI 지포스 RTX 5090 게이밍 X 트리오 32GB",
  "brand": "MSI",
  "price": 4614000,
  "performance_score": 40334,
  "image_url": null,
  "total_price": 7085000
 },
 {
  "category_name": "POWER",
  "module_id": 700,
  "category_id": 5,
  "name": "be quiet! DARK POWER 13 1000W TITANIUM",
  "brand": "be quiet!",
  "price": 308000,
  "performance_score": 94,
  "image_url": null,
  "total_price": 7085000
 }
]
```

</details>
