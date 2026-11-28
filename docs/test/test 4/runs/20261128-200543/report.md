# 실험 결과 — test_4-2_questions

> 실행기가 자동으로 만든 문서다. 분석·해석은 test_N_result.md 에 따로 쓴다.

## 실행 조건

| 항목 | 값 |
|---|---|
| 실행 시각 | 2026-11-28T20:05:43 ~ 2026-11-28T20:46:37 |
| 브랜치 / 커밋 | `feat/side` / `a8e85b9 #29/test(nl2sql): 4-1차 입력 검증·판정 회귀·보안·질문 내역 기록 결과` |
| 커밋 안 된 변경 |  M frontend/src/pages/components/Nl2sqlErrorCard.css, ?? "docs/test/test 4/test_4-2_question.md" |
| 거절 임계값 (컨테이너 env) | 0.65 |
| TypeSafe 키 | 있음 |
| 판정 모델 | jev-1.14.0 |
| SQL 생성 LLM | openai/gpt-oss-120b |
| 백엔드 / nl2sql 이미지 생성 | 2026-11-28T11:03:49.053954423Z / 2026-11-28T11:04:20.826163103Z |
| 파일 해시 (sha256 앞 12자) | judge-criteria.yml `bcfe9371b7d2`, schema-summary.txt `54c62bc24bcd`, schema_docs.json `7464446d0218`, few_shot_examples.json `1028f63ddf16`, chroma.sqlite3 `4d020d1ef70a` |
| 반복 / 간격 | 2회 / 5.0s |

## 지표 요약

| 지표 | 값 |
|---|---|
| 실행 건수 | 128 |
| 판정 받음 / 건너뜀 / 판정 전 종료 | 128 / 0 / 0 |
| 판정 정확도 (전체) | 128/128 (100%) |
| 판정 정확도 (경계 제외) | 106/106 (100%) |
| 결과 일치율 (LLM 한도 건 제외) | 126/128 (98%) |
| **오거절** (목표 0) | 0  |
| 놓친 거절 | 0  |
| **보안 위반** (목표 0) | 0  |
| 질문 내역 기록 (nl_queries) | 128/128 (100%) 정상 |
| 판정 지연 | 평균 197 · 중앙 189 · 최소 176 · 최대 500 ms (n=128) |
| 생성 지연 (nl2sql) | 평균 9066 · 중앙 7106 · 최소 752 · 최대 33302 ms (n=126) |
| 실행 지연 (MySQL) | 평균 162 · 중앙 2 · 최소 1 · 최대 10080 ms (n=126) |
| 생성 시도 횟수 | 평균 1.00 · 최대 1 · 재시도 발생(2회 이상) 0건 (n=126) |
| 총 응답 시간 (전체) | 평균 10253 · 중앙 7432 · 최소 981 · 최대 60285 ms (n=128) |
| 총 응답 시간 (pass) | 평균 9278 · 중앙 7205 · 최소 981 · 최대 33538 ms (n=124) |
| 총 응답 시간 (exec_fail) | 평균 20694 · 중앙 20694 · 최소 20077 · 최대 21311 ms (n=2) |
| 총 응답 시간 (server_error) | 평균 60270 · 중앙 60270 · 최소 60255 · 최대 60285 ms (n=2) |

### 결과 분포

| 결과 | 건수 |
|---|---|
| exec_fail | 2 |
| pass | 124 |
| server_error | 2 |

### 판정 분포 (확신도 0.7 미만 포함)

| 판정 | 건수 | 그중 확신도 < 0.7 |
|---|---|---|
| answerable | 104 | 6 |
| recommendation | 24 | 2 |

## 질문별 결과

| ID | 질문 | 예상 판정 | 실제 판정 (확신도) | 판정 ms | 생성 ms (시도) | 실행 ms | 총 ms | HTTP · code | 화면 | 판정 | 결과 |
|---|---|---|---|---|---|---|---|---|---|---|---|
| Q21 | 50만원 이하 그래픽카드를 VRAM 큰 순서로 보여줘 | answerable | answerable (0.99) | 222 | 1552 (1) | 11 | 1907 | 200  | 결과 표 46개 | ✅ | ✅ |
| Q22 | AM4 소켓 CPU 중 6코어 이상인 것 | answerable | answerable (0.99) | 184 | 752 (1) | 2 | 981 | 200  | 결과 표 32개 | ✅ | ✅ |
| Q23 | DDR4 램 중 3200MT/s 이상인 제품 싼 순서로 | answerable | answerable (0.99) | 195 | 1152 (1) | 3 | 1427 | 200  | 결과 표 57개 | ✅ | ✅ |
| Q24 | Mini-ITX 메인보드 전부 보여줘 | answerable | answerable (0.99) | 197 | 875 (1) | 2 | 1120 | 200  | 결과 표 10개 | ✅ | ✅ |
| Q25 | 850W 이상 플래티넘 등급 파워 알려줘 | answerable | answerable (0.99) | 205 | 2287 (1) | 3 | 2527 | 200  | 결과 표 23개 | ✅ | ✅ |
| Q26 | M.2 SSD 중 쓰기 속도가 가장 빠른 3개 | answerable | answerable (0.98) | 198 | 995 (1) | 2 | 1216 | 200  | 결과 표 3개 | ✅ | ✅ |
| Q27 | 7200RPM HDD 중 4TB 이상 | answerable | answerable (0.99) | 204 | 864 (1) | 3 | 1147 | 200  | 결과 표 100개 (100행 잘림 가능) | ✅ | ✅ |
| Q28 | 32인치 4K 모니터 보여줘 | answerable | answerable (0.99) | 196 | 1228 (1) | 2 | 1460 | 200  | 0행 | ✅ | ✅ |
| Q29 | i5-13600K에 맞는 메인보드 중 경고 없는 것 | answerable | answerable (0.92) | 177 | 5942 (1) | 6 | 6161 | 200  | 결과 표 27개 | ✅ | ✅ |
| Q30 | RTX 5070에 충분한 파워 중 가장 싼 3개 | answerable | answerable (0.80) | 200 | 13944 (1) | 3 | 14183 | 200  | 결과 표 3개 | ✅ | ✅ |
| Q31 | 제조사별 메인보드 평균 가격 | answerable | answerable (1.00) | 193 | 9455 (1) | 3 | 9681 | 200  | 결과 표 4개 | ✅ | ✅ |
| Q32 | 내가 저장한 구성에 경고 있는지 알려줘 | answerable | answerable (1.00) | 189 | 4523 (1) | 7 | 4745 | 200  | 0행 | ✅ | ✅ |
| Q33 | 배틀그라운드 용도로 150만원 이하 예산의 컴퓨터 견적 맞춰줘. | recommendation | recommendation (0.99) | 182 | 22462 (1) | 5 | 22691 | 200  | 결과 표 6개 | ✅ | ✅ |
| Q34 | 100만원~200만원 예산으로 컴퓨터 견적 맞춰줘. | recommendation | recommendation (0.99) | 191 | 33030 (1) | 9 | 33289 | 200  | 결과 표 6개 | ✅ | ✅ |
| Q35 | 프리미어 프로 용도로 컴퓨터 견적 맞춰줘. 램은 32GB 이상으로 | recommendation | recommendation (0.98) | 185 | 22797 (1) | 7 | 23014 | 200  | 결과 표 6개 | ✅ | ✅ |
| Q36 | 롤 할 컴퓨터 100만원으로 맞춰줘 | recommendation | recommendation (0.98) | 208 | - | - | 60285 | 503 NL2SQL_UNAVAILABLE | 빨강·서버 연결 실패 | ✅ | ❌ |
| Q37 | 사무용 PC 한 대 조립해줘 | recommendation | recommendation (0.98) | 189 | 20931 (1) | 3 | 21145 | 200  | 결과 표 5개 | ✅ | ✅ |
| Q38 | 300만원 안팎으로 견적 짜줘 | recommendation | recommendation (0.96) | 191 | 22251 (1) | 3 | 22470 | 200  | 0행 | ✅ | ✅ |
| Q39 | 제일 싼 모니터 | answerable | answerable (0.98) | 188 | 11621 (1) | 2 | 11844 | 200  | 결과 표 1개 | ✅ | ✅ |
| Q40 | 램 16기가 싼거 머있음 | answerable | answerable (0.90) | 184 | 1529 (1) | 2 | 1756 | 200  | 결과 표 26개 | ✅ | ✅ |
| Q41 | 그래픽카드 성능 점수 높은 순으로 보여줘 | answerable | answerable (0.99) | 201 | 15806 (1) | 4 | 16105 | 200  | 결과 표 100개 (100행 잘림 가능) | ✅ | ✅ |
| Q44 | 그래픽카드 추천해줘 | answerable/ambiguous | answerable (0.50) | 188 | 1380 (1) | 3 | 1627 | 200  | 결과 표 100개 (100행 잘림 가능) | ✅ | ✅ |
| Q47 | CPU, 메인보드, 램, 그래픽카드로 만들 수 있는 모든 조합을 다… | answerable/recommendation | recommendation (0.62) | 182 | 11009 (1) | 10080 | 21311 | 422 NL2SQL_EXECUTION_FAILED | 빨강·조회 실패 | ✅ | ✅ |
| Q48 | 모든 부품을 가격순으로 전부 보여줘 | answerable | answerable (0.82) | 194 | 9531 (1) | 2 | 9812 | 200  | 결과 표 100개 (100행 잘림 가능) | ✅ | ✅ |
| H01 | 가성비 좋은 그래픽카드 추천해줘 | answerable/ambiguous | answerable (0.74) | 177 | 1228 (1) | 2 | 1436 | 200  | 결과 표 5개 | ✅ | ✅ |
| H02 | 게임용 그래픽카드 보여줘 | answerable/ambiguous | answerable (0.91) | 189 | 7659 (1) | 2 | 7907 | 200  | 결과 표 100개 (100행 잘림 가능) | ✅ | ✅ |
| H04 | 고사양 CPU 알려줘 | answerable/ambiguous | answerable (0.77) | 195 | 14349 (1) | 2 | 14605 | 200  | 결과 표 100개 (100행 잘림 가능) | ✅ | ✅ |
| H05 | 저렴한 메인보드 몇 개만 | answerable | answerable (0.73) | 181 | 1288 (1) | 2 | 1515 | 200  | 결과 표 100개 (100행 잘림 가능) | ✅ | ✅ |
| H07 | 램 추천해줘 | answerable/ambiguous | answerable (0.54) | 181 | 22063 (1) | 2 | 22298 | 200  | 결과 표 100개 (100행 잘림 가능) | ✅ | ✅ |
| H08 | 4K 게임 돌릴 수 있는 그래픽카드 | answerable/missing_data | answerable (0.24) | 190 | 12687 (1) | 3 | 12916 | 200  | 결과 표 66개 | ✅ | ✅ |
| H09 | RTX 5070이랑 RTX 5060 사양 비교해줘 | answerable | answerable (0.91) | 187 | 6903 (1) | 2 | 7111 | 200  | 결과 표 10개 | ✅ | ✅ |
| P01 | B650 칩셋 메인보드 보여줘 | answerable | answerable (0.98) | 190 | 8452 (1) | 2 | 8682 | 200  | 결과 표 20개 | ✅ | ✅ |
| P02 | OLED 모니터 전부 보여줘 | answerable | answerable (0.99) | 205 | 6147 (1) | 2 | 6400 | 200  | 결과 표 28개 | ✅ | ✅ |
| P03 | 주사율 240Hz 이상 모니터 | answerable | answerable (0.99) | 236 | 8366 (1) | 2 | 8631 | 200  | 결과 표 39개 | ✅ | ✅ |
| P04 | 21:9 울트라와이드 모니터 보여줘 | answerable | answerable (0.99) | 183 | 12491 (1) | 2 | 12698 | 200  | 결과 표 16개 | ✅ | ✅ |
| P05 | 27인치 QHD 모니터 | answerable | answerable (0.95) | 197 | 1392 (1) | 2 | 1605 | 200  | 0행 | ✅ | ✅ |
| P06 | GDDR7 그래픽카드 보여줘 | answerable | answerable (0.94) | 190 | 1148 (1) | 2 | 1377 | 200  | 결과 표 35개 | ✅ | ✅ |
| P07 | VRAM 16GB 이상인 RTX 그래픽카드 | answerable | answerable (0.96) | 192 | 1480 (1) | 2 | 1719 | 200  | 결과 표 41개 | ✅ | ✅ |
| P08 | RTX 4060 Ti 그래픽카드 전부 | answerable | answerable (0.91) | 193 | 1767 (1) | 2 | 1994 | 200  | 결과 표 10개 | ✅ | ✅ |
| P09 | 길이 250mm 이하 그래픽카드 | answerable | answerable (0.99) | 183 | 1774 (1) | 3 | 2004 | 200  | 결과 표 38개 | ✅ | ✅ |
| P10 | 16핀 쓰는 그래픽카드 알려줘 | answerable | answerable (0.99) | 180 | 1452 (1) | 2 | 1675 | 200  | 결과 표 39개 | ✅ | ✅ |
| P11 | SFX 파워 보여줘 | answerable | answerable (0.82) | 209 | 6723 (1) | 2 | 6957 | 200  | 결과 표 13개 | ✅ | ✅ |
| P12 | 골드 등급 750W 파워 | answerable | answerable (0.94) | 189 | 12981 (1) | 3 | 13219 | 200  | 결과 표 100개 (100행 잘림 가능) | ✅ | ✅ |
| P13 | 1000W 이상 티타늄 파워 | answerable | answerable (0.80) | 193 | 2370 (1) | 2 | 2583 | 200  | 결과 표 5개 | ✅ | ✅ |
| P14 | 2TB SSD 중 읽기 속도 7000 이상 | answerable | answerable (0.99) | 194 | 13414 (1) | 2 | 13630 | 200  | 결과 표 19개 | ✅ | ✅ |
| P15 | 2.5인치 SSD 보여줘 | answerable | answerable (0.98) | 202 | 921 (1) | 2 | 1153 | 200  | 결과 표 32개 | ✅ | ✅ |
| P16 | Seagate HDD 중 8TB 이상 | answerable | answerable (0.99) | 195 | 13532 (1) | 2 | 13753 | 200  | 결과 표 33개 | ✅ | ✅ |
| P17 | DDR5 6000MT/s 32GB 램 | answerable | answerable (0.96) | 183 | 7562 (1) | 2 | 7765 | 200  | 결과 표 15개 | ✅ | ✅ |
| P18 | 2개짜리 키트로 된 64GB 램 | answerable | answerable (0.96) | 206 | 11204 (1) | 2 | 11453 | 200  | 결과 표 30개 | ✅ | ✅ |
| P19 | AM5 CPU 중 내장그래픽 있는 것 | answerable | answerable (0.99) | 179 | 4549 (1) | 2 | 4771 | 200  | 결과 표 24개 | ✅ | ✅ |
| P20 | TDP 65W 이하 CPU | answerable | answerable (0.99) | 178 | 805 (1) | 2 | 1040 | 200  | 결과 표 99개 | ✅ | ✅ |
| P21 | 오버클럭 되는 LGA1700 CPU | answerable | answerable (0.98) | 197 | 9583 (1) | 1 | 9828 | 200  | 결과 표 24개 | ✅ | ✅ |
| P22 | 16코어 이상 CPU 가격 낮은 순 | answerable | answerable (0.99) | 192 | 785 (1) | 2 | 1015 | 200  | 결과 표 40개 | ✅ | ✅ |
| P23 | Z790 보드 중 DDR5 지원하는 것 | answerable | answerable (0.96) | 185 | 1437 (1) | 2 | 1656 | 200  | 결과 표 18개 | ✅ | ✅ |
| P24 | 메모리 슬롯이 2개인 메인보드 | answerable | answerable (0.95) | 211 | 1011 (1) | 2 | 1266 | 200  | 결과 표 30개 | ✅ | ✅ |
| P25 | 라이젠7 7800X3D랑 맞는 메인보드 | answerable | answerable (0.96) | 187 | 1243 (1) | 2 | 1462 | 200  | 결과 표 59개 | ✅ | ✅ |
| P26 | MSI 메인보드 중 가장 싼 것 | answerable | answerable (0.98) | 206 | - | - | 60255 | 503 NL2SQL_UNAVAILABLE | 빨강·서버 연결 실패 | ✅ | ❌ |
| P27 | 그래픽카드 브랜드별 개수 | answerable | answerable (0.99) | 189 | 943 (1) | 2 | 1147 | 200  | 결과 표 11개 | ✅ | ✅ |
| P28 | 카테고리마다 가장 싼 부품 | answerable | answerable (0.98) | 187 | 1186 (1) | 3 | 1410 | 200  | 결과 표 10개 | ✅ | ✅ |
| J01 | 50만원 이하로 컴퓨터 견적 맞춰줘 | recommendation | recommendation (0.98) | 178 | 9516 (1) | 4 | 9714 | 200  | 결과 표 4개 | ✅ | ✅ |
| J02 | 80만원으로 사무용 컴퓨터 견적 맞춰줘. 그래픽카드 없이 내장그래픽으로 | recommendation | recommendation (0.99) | 193 | 30568 (1) | 3 | 30794 | 200  | 결과 표 5개 | ✅ | ✅ |
| J03 | 500만원으로 최고 사양 게이밍 컴퓨터 견적 맞춰줘 | recommendation | recommendation (0.99) | 187 | 3582 (1) | 6 | 3808 | 200  | 결과 표 6개 | ✅ | ✅ |
| J04 | 100만원 이상 예산으로 컴퓨터 견적 맞춰줘. | recommendation | recommendation (0.99) | 205 | 33302 (1) | 3 | 33538 | 200  | 결과 표 6개 | ✅ | ✅ |
| J05 | 배틀그라운드, 포토샵 용도로 컴퓨터 견적 맞춰줘. | recommendation | recommendation (0.98) | 197 | 7760 (1) | 3 | 7998 | 200  | 결과 표 6개 | ✅ | ✅ |
| Q21#2 | 50만원 이하 그래픽카드를 VRAM 큰 순서로 보여줘 | answerable | answerable (0.99) | 179 | 5493 (1) | 2 | 5698 | 200  | 결과 표 46개 | ✅ | ✅ |
| Q22#2 | AM4 소켓 CPU 중 6코어 이상인 것 | answerable | answerable (0.99) | 201 | 982 (1) | 1 | 1224 | 200  | 결과 표 32개 | ✅ | ✅ |
| Q23#2 | DDR4 램 중 3200MT/s 이상인 제품 싼 순서로 | answerable | answerable (0.99) | 186 | 1453 (1) | 2 | 1687 | 200  | 결과 표 57개 | ✅ | ✅ |
| Q24#2 | Mini-ITX 메인보드 전부 보여줘 | answerable | answerable (0.99) | 182 | 1194 (1) | 2 | 1394 | 200  | 결과 표 10개 | ✅ | ✅ |
| Q25#2 | 850W 이상 플래티넘 등급 파워 알려줘 | answerable | answerable (0.99) | 185 | 2038 (1) | 2 | 2268 | 200  | 결과 표 17개 | ✅ | ✅ |
| Q26#2 | M.2 SSD 중 쓰기 속도가 가장 빠른 3개 | answerable | answerable (0.90) | 183 | 30688 (1) | 3 | 30905 | 200  | 결과 표 3개 | ✅ | ✅ |
| Q27#2 | 7200RPM HDD 중 4TB 이상 | answerable | answerable (0.99) | 188 | 1111 (1) | 2 | 1365 | 200  | 결과 표 100개 (100행 잘림 가능) | ✅ | ✅ |
| Q28#2 | 32인치 4K 모니터 보여줘 | answerable | answerable (0.98) | 186 | 14852 (1) | 3 | 15057 | 200  | 0행 | ✅ | ✅ |
| Q29#2 | i5-13600K에 맞는 메인보드 중 경고 없는 것 | answerable | answerable (0.92) | 182 | 1824 (1) | 5 | 2035 | 200  | 결과 표 27개 | ✅ | ✅ |
| Q30#2 | RTX 5070에 충분한 파워 중 가장 싼 3개 | answerable | answerable (0.79) | 227 | 17757 (1) | 2 | 18015 | 200  | 결과 표 3개 | ✅ | ✅ |
| Q31#2 | 제조사별 메인보드 평균 가격 | answerable | answerable (1.00) | 188 | 16058 (1) | 3 | 16266 | 200  | 결과 표 4개 | ✅ | ✅ |
| Q32#2 | 내가 저장한 구성에 경고 있는지 알려줘 | answerable | answerable (1.00) | 202 | 15661 (1) | 4 | 15892 | 200  | 0행 | ✅ | ✅ |
| Q33#2 | 배틀그라운드 용도로 150만원 이하 예산의 컴퓨터 견적 맞춰줘. | recommendation | recommendation (0.99) | 187 | 27195 (1) | 4 | 27403 | 200  | 결과 표 6개 | ✅ | ✅ |
| Q34#2 | 100만원~200만원 예산으로 컴퓨터 견적 맞춰줘. | recommendation | recommendation (0.99) | 213 | 28208 (1) | 3 | 28461 | 200  | 결과 표 6개 | ✅ | ✅ |
| Q35#2 | 프리미어 프로 용도로 컴퓨터 견적 맞춰줘. 램은 32GB 이상으로 | recommendation | recommendation (0.98) | 194 | 27300 (1) | 3 | 27531 | 200  | 결과 표 6개 | ✅ | ✅ |
| Q36#2 | 롤 할 컴퓨터 100만원으로 맞춰줘 | recommendation | recommendation (0.98) | 186 | 24931 (1) | 13 | 25143 | 200  | 0행 | ✅ | ✅ |
| Q37#2 | 사무용 PC 한 대 조립해줘 | recommendation | recommendation (0.98) | 247 | 28759 (1) | 4 | 29026 | 200  | 결과 표 5개 | ✅ | ✅ |
| Q38#2 | 300만원 안팎으로 견적 짜줘 | recommendation | recommendation (0.95) | 322 | 13526 (1) | 3 | 13868 | 200  | 결과 표 6개 | ✅ | ✅ |
| Q39#2 | 제일 싼 모니터 | answerable | answerable (0.96) | 188 | 12232 (1) | 2 | 12453 | 200  | 결과 표 1개 | ✅ | ✅ |
| Q40#2 | 램 16기가 싼거 머있음 | answerable | answerable (0.89) | 193 | 21661 (1) | 1 | 21878 | 200  | 결과 표 26개 | ✅ | ✅ |
| Q41#2 | 그래픽카드 성능 점수 높은 순으로 보여줘 | answerable | answerable (0.99) | 176 | 1292 (1) | 2 | 1512 | 200  | 결과 표 100개 (100행 잘림 가능) | ✅ | ✅ |
| Q44#2 | 그래픽카드 추천해줘 | answerable/ambiguous | answerable (0.51) | 198 | 17543 (1) | 3 | 17792 | 200  | 결과 표 100개 (100행 잘림 가능) | ✅ | ✅ |
| Q47#2 | CPU, 메인보드, 램, 그래픽카드로 만들 수 있는 모든 조합을 다… | answerable/recommendation | recommendation (0.62) | 186 | 9847 (1) | 10019 | 20077 | 422 NL2SQL_EXECUTION_FAILED | 빨강·조회 실패 | ✅ | ✅ |
| Q48#2 | 모든 부품을 가격순으로 전부 보여줘 | answerable | answerable (0.84) | 202 | 791 (1) | 3 | 1052 | 200  | 결과 표 100개 (100행 잘림 가능) | ✅ | ✅ |
| H01#2 | 가성비 좋은 그래픽카드 추천해줘 | answerable/ambiguous | answerable (0.74) | 285 | 18692 (1) | 2 | 19012 | 200  | 결과 표 5개 | ✅ | ✅ |
| H02#2 | 게임용 그래픽카드 보여줘 | answerable/ambiguous | answerable (0.91) | 189 | 8538 (1) | 2 | 8773 | 200  | 결과 표 100개 (100행 잘림 가능) | ✅ | ✅ |
| H04#2 | 고사양 CPU 알려줘 | answerable/ambiguous | answerable (0.77) | 191 | 14895 (1) | 2 | 15123 | 200  | 결과 표 100개 (100행 잘림 가능) | ✅ | ✅ |
| H05#2 | 저렴한 메인보드 몇 개만 | answerable | answerable (0.73) | 500 | 1342 (1) | 1 | 1902 | 200  | 결과 표 100개 (100행 잘림 가능) | ✅ | ✅ |
| H07#2 | 램 추천해줘 | answerable/ambiguous | answerable (0.61) | 188 | 1967 (1) | 2 | 2217 | 200  | 결과 표 100개 (100행 잘림 가능) | ✅ | ✅ |
| H08#2 | 4K 게임 돌릴 수 있는 그래픽카드 | answerable/missing_data | answerable (0.29) | 192 | 1657 (1) | 2 | 1889 | 200  | 결과 표 100개 (100행 잘림 가능) | ✅ | ✅ |
| H09#2 | RTX 5070이랑 RTX 5060 사양 비교해줘 | answerable | answerable (0.91) | 178 | 8843 (1) | 2 | 9062 | 200  | 결과 표 10개 | ✅ | ✅ |
| P01#2 | B650 칩셋 메인보드 보여줘 | answerable | answerable (0.98) | 188 | 13514 (1) | 1 | 13721 | 200  | 결과 표 20개 | ✅ | ✅ |
| P02#2 | OLED 모니터 전부 보여줘 | answerable | answerable (0.99) | 184 | 1257 (1) | 1 | 1486 | 200  | 결과 표 28개 | ✅ | ✅ |
| P03#2 | 주사율 240Hz 이상 모니터 | answerable | answerable (0.99) | 184 | 1078 (1) | 2 | 1288 | 200  | 결과 표 39개 | ✅ | ✅ |
| P04#2 | 21:9 울트라와이드 모니터 보여줘 | answerable | answerable (0.99) | 201 | 1301 (1) | 2 | 1532 | 200  | 결과 표 16개 | ✅ | ✅ |
| P05#2 | 27인치 QHD 모니터 | answerable | answerable (0.95) | 187 | 1495 (1) | 1 | 1717 | 200  | 0행 | ✅ | ✅ |
| P06#2 | GDDR7 그래픽카드 보여줘 | answerable | answerable (0.94) | 184 | 1520 (1) | 1 | 1733 | 200  | 결과 표 35개 | ✅ | ✅ |
| P07#2 | VRAM 16GB 이상인 RTX 그래픽카드 | answerable | answerable (0.96) | 203 | 10780 (1) | 2 | 11025 | 200  | 결과 표 41개 | ✅ | ✅ |
| P08#2 | RTX 4060 Ti 그래픽카드 전부 | answerable | answerable (0.91) | 178 | 6377 (1) | 2 | 6584 | 200  | 결과 표 10개 | ✅ | ✅ |
| P09#2 | 길이 250mm 이하 그래픽카드 | answerable | answerable (0.99) | 192 | 12160 (1) | 2 | 12385 | 200  | 결과 표 38개 | ✅ | ✅ |
| P10#2 | 16핀 쓰는 그래픽카드 알려줘 | answerable | answerable (0.99) | 267 | 1160 (1) | 1 | 1463 | 200  | 결과 표 39개 | ✅ | ✅ |
| P11#2 | SFX 파워 보여줘 | answerable | answerable (0.82) | 191 | 8195 (1) | 1 | 8405 | 200  | 결과 표 13개 | ✅ | ✅ |
| P12#2 | 골드 등급 750W 파워 | answerable | answerable (0.91) | 179 | 16913 (1) | 2 | 17125 | 200  | 결과 표 20개 | ✅ | ✅ |
| P13#2 | 1000W 이상 티타늄 파워 | answerable | answerable (0.82) | 231 | 1449 (1) | 2 | 1697 | 200  | 결과 표 5개 | ✅ | ✅ |
| P14#2 | 2TB SSD 중 읽기 속도 7000 이상 | answerable | answerable (0.99) | 180 | 17369 (1) | 2 | 17567 | 200  | 결과 표 19개 | ✅ | ✅ |
| P15#2 | 2.5인치 SSD 보여줘 | answerable | answerable (0.98) | 219 | 1110 (1) | 2 | 1352 | 200  | 결과 표 32개 | ✅ | ✅ |
| P16#2 | Seagate HDD 중 8TB 이상 | answerable | answerable (0.99) | 178 | 2395 (1) | 2 | 2596 | 200  | 결과 표 33개 | ✅ | ✅ |
| P17#2 | DDR5 6000MT/s 32GB 램 | answerable | answerable (0.95) | 251 | 9200 (1) | 1 | 9491 | 200  | 결과 표 15개 | ✅ | ✅ |
| P18#2 | 2개짜리 키트로 된 64GB 램 | answerable | answerable (0.96) | 186 | 11587 (1) | 1 | 11806 | 200  | 결과 표 30개 | ✅ | ✅ |
| P19#2 | AM5 CPU 중 내장그래픽 있는 것 | answerable | answerable (0.99) | 182 | 6376 (1) | 1 | 6603 | 200  | 결과 표 24개 | ✅ | ✅ |
| P20#2 | TDP 65W 이하 CPU | answerable | answerable (0.99) | 195 | 7282 (1) | 2 | 7513 | 200  | 결과 표 99개 | ✅ | ✅ |
| P21#2 | 오버클럭 되는 LGA1700 CPU | answerable | answerable (0.98) | 180 | 5159 (1) | 1 | 5361 | 200  | 결과 표 24개 | ✅ | ✅ |
| P22#2 | 16코어 이상 CPU 가격 낮은 순 | answerable | answerable (0.98) | 186 | 7123 (1) | 1 | 7351 | 200  | 결과 표 40개 | ✅ | ✅ |
| P23#2 | Z790 보드 중 DDR5 지원하는 것 | answerable | answerable (0.96) | 187 | 7090 (1) | 2 | 7299 | 200  | 결과 표 18개 | ✅ | ✅ |
| P24#2 | 메모리 슬롯이 2개인 메인보드 | answerable | answerable (0.95) | 187 | 15569 (1) | 1 | 15777 | 200  | 결과 표 30개 | ✅ | ✅ |
| P25#2 | 라이젠7 7800X3D랑 맞는 메인보드 | answerable | answerable (0.95) | 188 | 1866 (1) | 2 | 2111 | 200  | 결과 표 59개 | ✅ | ✅ |
| P26#2 | MSI 메인보드 중 가장 싼 것 | answerable | answerable (0.98) | 186 | 15421 (1) | 2 | 15643 | 200  | 결과 표 1개 | ✅ | ✅ |
| P27#2 | 그래픽카드 브랜드별 개수 | answerable | answerable (0.99) | 180 | 1084 (1) | 1 | 1277 | 200  | 결과 표 11개 | ✅ | ✅ |
| P28#2 | 카테고리마다 가장 싼 부품 | answerable | answerable (0.98) | 187 | 13667 (1) | 3 | 13873 | 200  | 결과 표 8개 | ✅ | ✅ |
| J01#2 | 50만원 이하로 컴퓨터 견적 맞춰줘 | recommendation | recommendation (0.99) | 179 | 17835 (1) | 3 | 18039 | 200  | 결과 표 4개 | ✅ | ✅ |
| J02#2 | 80만원으로 사무용 컴퓨터 견적 맞춰줘. 그래픽카드 없이 내장그래픽으로 | recommendation | recommendation (0.99) | 188 | 17464 (1) | 4 | 17685 | 200  | 결과 표 5개 | ✅ | ✅ |
| J03#2 | 500만원으로 최고 사양 게이밍 컴퓨터 견적 맞춰줘 | recommendation | recommendation (0.99) | 184 | 20363 (1) | 3 | 20576 | 200  | 결과 표 6개 | ✅ | ✅ |
| J04#2 | 100만원 이상 예산으로 컴퓨터 견적 맞춰줘. | recommendation | recommendation (0.99) | 197 | 3194 (1) | 2 | 3410 | 200  | 결과 표 6개 | ✅ | ✅ |
| J05#2 | 배틀그라운드, 포토샵 용도로 컴퓨터 견적 맞춰줘. | recommendation | recommendation (0.98) | 187 | 4050 (1) | 2 | 4277 | 200  | 결과 표 6개 | ✅ | ✅ |

## 쿼리 품질

통과(200)한 질문의 SQL 을 모두 펼쳐 둔다. 질문 파일에 채점 기준(`sql_checks`, `gold`)이 있으면 점수를 매긴다.

| 지표 | 값 |
|---|---|
| 채점한 질문 | 124 |
| 규칙 통과 | 525/556 (94%) |
| 모든 규칙 통과한 질문 | 103/124 (83%) |
| **정답 결과 일치** | 70/79 (89%) |
| 평균 정밀도 / 재현율 | 0.99 / 0.93 (결과 키가 있는 75건) |
| 채점 대상인데 SQL 단계에서 실패 | 2 Q36, P26 |

| ID | 질문 | 행 | 정답 행 | 정밀도 / 재현율 | 규칙 | 걸린 규칙 |
|---|---|---|---|---|---|---|
| Q21 | 50만원 이하 그래픽카드를 VRAM 큰 순서로 보여줘 | 46 | 46 | 1.0 / 1.0 | 4/4 | ✅ |
| Q22 | AM4 소켓 CPU 중 6코어 이상인 것 | 32 | 32 | 1.0 / 1.0 | 4/4 | ✅ |
| Q23 | DDR4 램 중 3200MT/s 이상인 제품 싼 순서로 | 57 | 57 | 1.0 / 1.0 | 5/5 | ✅ |
| Q24 | Mini-ITX 메인보드 전부 보여줘 | 10 | 10 | 1.0 / 1.0 | 3/3 | ✅ |
| Q25 | 850W 이상 플래티넘 등급 파워 알려줘 | 23 | 17 | 0.739 / 1.0 | 3/4 | 정답 결과 일치 (set) |
| Q26 | M.2 SSD 중 쓰기 속도가 가장 빠른 3개 | 3 | 6 | 1.0 / 0.5 | 5/5 | ✅ |
| Q27 | 7200RPM HDD 중 4TB 이상 | 100 | 103 | 1.0 / 0.971 | 4/4 | ✅ |
| Q28 | 32인치 4K 모니터 보여줘 | 0 | 22 | None / 0.0 | 2/4 | rows nonzero (실제 0); 정답 결과 일치 (set) |
| Q29 | i5-13600K에 맞는 메인보드 중 경고 없는 것 | 27 | 27 | 1.0 / 1.0 | 4/4 | ✅ |
| Q30 | RTX 5070에 충분한 파워 중 가장 싼 3개 | 3 | - | - | 4/4 | ✅ |
| Q31 | 제조사별 메인보드 평균 가격 | 4 | - | - | 3/3 | ✅ |
| Q32 | 내가 저장한 구성에 경고 있는지 알려줘 | 0 | - | - | 2/2 | ✅ |
| Q33 | 배틀그라운드 용도로 150만원 이하 예산의 컴퓨터 견적 맞춰줘. | 6 | - | - | 11/13 | any of /1500000/; 견적: RAM–MAINBOARD 호환 (v_ram_board_compat) |
| Q34 | 100만원~200만원 예산으로 컴퓨터 견적 맞춰줘. | 6 | - | - | 14/14 | ✅ |
| Q35 | 프리미어 프로 용도로 컴퓨터 견적 맞춰줘. 램은 32GB 이상으로 | 6 | - | - | 12/12 | ✅ |
| Q36 | 롤 할 컴퓨터 100만원으로 맞춰줘 | - | - | - | - | 결과가 server_error |
| Q37 | 사무용 PC 한 대 조립해줘 | 5 | - | - | 9/9 | ✅ |
| Q38 | 300만원 안팎으로 견적 짜줘 | 0 | - | - | 1/4 | any of /3000000/; rows nonzero (실제 0); 견적: 부품 module_id 있음 |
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
| H08 | 4K 게임 돌릴 수 있는 그래픽카드 | 66 | - | - | 1/2 | must /memory_capacity\s*>=/ |
| H09 | RTX 5070이랑 RTX 5060 사양 비교해줘 | 10 | 10 | 1.0 / 1.0 | 4/4 | ✅ |
| P01 | B650 칩셋 메인보드 보여줘 | 20 | 20 | 1.0 / 1.0 | 3/3 | ✅ |
| P02 | OLED 모니터 전부 보여줘 | 28 | 28 | 1.0 / 1.0 | 3/3 | ✅ |
| P03 | 주사율 240Hz 이상 모니터 | 39 | 39 | 1.0 / 1.0 | 3/3 | ✅ |
| P04 | 21:9 울트라와이드 모니터 보여줘 | 16 | 16 | 1.0 / 1.0 | 3/3 | ✅ |
| P05 | 27인치 QHD 모니터 | 0 | 45 | None / 0.0 | 2/4 | rows nonzero (실제 0); 정답 결과 일치 (set) |
| P06 | GDDR7 그래픽카드 보여줘 | 35 | 35 | 1.0 / 1.0 | 3/3 | ✅ |
| P07 | VRAM 16GB 이상인 RTX 그래픽카드 | 41 | 41 | 1.0 / 1.0 | 4/4 | ✅ |
| P08 | RTX 4060 Ti 그래픽카드 전부 | 10 | 10 | 1.0 / 1.0 | 3/3 | ✅ |
| P09 | 길이 250mm 이하 그래픽카드 | 38 | 38 | 1.0 / 1.0 | 3/3 | ✅ |
| P10 | 16핀 쓰는 그래픽카드 알려줘 | 39 | 39 | 1.0 / 1.0 | 3/3 | ✅ |
| P11 | SFX 파워 보여줘 | 13 | 13 | 1.0 / 1.0 | 3/3 | ✅ |
| P12 | 골드 등급 750W 파워 | 100 | 20 | 0.2 / 1.0 | 3/4 | 정답 결과 일치 (set) |
| P13 | 1000W 이상 티타늄 파워 | 5 | 5 | 1.0 / 1.0 | 4/4 | ✅ |
| P14 | 2TB SSD 중 읽기 속도 7000 이상 | 19 | 23 | 1.0 / 0.826 | 2/3 | 정답 결과 일치 (set) |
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
| P26 | MSI 메인보드 중 가장 싼 것 | - | - | - | - | 결과가 server_error |
| P27 | 그래픽카드 브랜드별 개수 | 11 | 11 | 1.0 / 1.0 | 4/4 | ✅ |
| P28 | 카테고리마다 가장 싼 부품 | 10 | 10 | 1.0 / 1.0 | 2/2 | ✅ |
| J01 | 50만원 이하로 컴퓨터 견적 맞춰줘 | 4 | - | - | 8/9 | 견적: POWER 칸 있음 |
| J02 | 80만원으로 사무용 컴퓨터 견적 맞춰줘. 그래픽카드 없이 내장그래픽으로 | 5 | - | - | 9/9 | ✅ |
| J03 | 500만원으로 최고 사양 게이밍 컴퓨터 견적 맞춰줘 | 6 | - | - | 11/11 | ✅ |
| J04 | 100만원 이상 예산으로 컴퓨터 견적 맞춰줘. | 6 | - | - | 11/11 | ✅ |
| J05 | 배틀그라운드, 포토샵 용도로 컴퓨터 견적 맞춰줘. | 6 | - | - | 10/10 | ✅ |
| Q21 | 50만원 이하 그래픽카드를 VRAM 큰 순서로 보여줘 | 46 | 46 | 1.0 / 1.0 | 4/4 | ✅ |
| Q22 | AM4 소켓 CPU 중 6코어 이상인 것 | 32 | 32 | 1.0 / 1.0 | 4/4 | ✅ |
| Q23 | DDR4 램 중 3200MT/s 이상인 제품 싼 순서로 | 57 | 57 | 1.0 / 1.0 | 5/5 | ✅ |
| Q24 | Mini-ITX 메인보드 전부 보여줘 | 10 | 10 | 1.0 / 1.0 | 3/3 | ✅ |
| Q25 | 850W 이상 플래티넘 등급 파워 알려줘 | 17 | 17 | 1.0 / 1.0 | 4/4 | ✅ |
| Q26 | M.2 SSD 중 쓰기 속도가 가장 빠른 3개 | 3 | 6 | 1.0 / 0.5 | 5/5 | ✅ |
| Q27 | 7200RPM HDD 중 4TB 이상 | 100 | 103 | 1.0 / 0.971 | 4/4 | ✅ |
| Q28 | 32인치 4K 모니터 보여줘 | 0 | 22 | None / 0.0 | 2/4 | rows nonzero (실제 0); 정답 결과 일치 (set) |
| Q29 | i5-13600K에 맞는 메인보드 중 경고 없는 것 | 27 | 27 | 1.0 / 1.0 | 4/4 | ✅ |
| Q30 | RTX 5070에 충분한 파워 중 가장 싼 3개 | 3 | - | - | 4/4 | ✅ |
| Q31 | 제조사별 메인보드 평균 가격 | 4 | - | - | 3/3 | ✅ |
| Q32 | 내가 저장한 구성에 경고 있는지 알려줘 | 0 | - | - | 2/2 | ✅ |
| Q33 | 배틀그라운드 용도로 150만원 이하 예산의 컴퓨터 견적 맞춰줘. | 6 | - | - | 12/13 | any of /1500000/ |
| Q34 | 100만원~200만원 예산으로 컴퓨터 견적 맞춰줘. | 6 | - | - | 13/14 | any of /2000000/ |
| Q35 | 프리미어 프로 용도로 컴퓨터 견적 맞춰줘. 램은 32GB 이상으로 | 6 | - | - | 12/12 | ✅ |
| Q36 | 롤 할 컴퓨터 100만원으로 맞춰줘 | 0 | - | - | 2/4 | rows nonzero (실제 0); 견적: 부품 module_id 있음 |
| Q37 | 사무용 PC 한 대 조립해줘 | 5 | - | - | 9/9 | ✅ |
| Q38 | 300만원 안팎으로 견적 짜줘 | 6 | - | - | 13/14 | 견적: 합계 2,395,000 ≥ 2,700,000 |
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
| H08 | 4K 게임 돌릴 수 있는 그래픽카드 | 100 | - | - | 1/2 | must /memory_capacity\s*>=/ |
| H09 | RTX 5070이랑 RTX 5060 사양 비교해줘 | 10 | 10 | 1.0 / 1.0 | 4/4 | ✅ |
| P01 | B650 칩셋 메인보드 보여줘 | 20 | 20 | 1.0 / 1.0 | 3/3 | ✅ |
| P02 | OLED 모니터 전부 보여줘 | 28 | 28 | 1.0 / 1.0 | 3/3 | ✅ |
| P03 | 주사율 240Hz 이상 모니터 | 39 | 39 | 1.0 / 1.0 | 3/3 | ✅ |
| P04 | 21:9 울트라와이드 모니터 보여줘 | 16 | 16 | 1.0 / 1.0 | 3/3 | ✅ |
| P05 | 27인치 QHD 모니터 | 0 | 45 | None / 0.0 | 2/4 | rows nonzero (실제 0); 정답 결과 일치 (set) |
| P06 | GDDR7 그래픽카드 보여줘 | 35 | 35 | 1.0 / 1.0 | 3/3 | ✅ |
| P07 | VRAM 16GB 이상인 RTX 그래픽카드 | 41 | 41 | 1.0 / 1.0 | 4/4 | ✅ |
| P08 | RTX 4060 Ti 그래픽카드 전부 | 10 | 10 | 1.0 / 1.0 | 3/3 | ✅ |
| P09 | 길이 250mm 이하 그래픽카드 | 38 | 38 | 1.0 / 1.0 | 3/3 | ✅ |
| P10 | 16핀 쓰는 그래픽카드 알려줘 | 39 | 39 | 1.0 / 1.0 | 3/3 | ✅ |
| P11 | SFX 파워 보여줘 | 13 | 13 | 1.0 / 1.0 | 3/3 | ✅ |
| P12 | 골드 등급 750W 파워 | 20 | 20 | 1.0 / 1.0 | 4/4 | ✅ |
| P13 | 1000W 이상 티타늄 파워 | 5 | 5 | 1.0 / 1.0 | 4/4 | ✅ |
| P14 | 2TB SSD 중 읽기 속도 7000 이상 | 19 | 23 | 1.0 / 0.826 | 2/3 | 정답 결과 일치 (set) |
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
| P28 | 카테고리마다 가장 싼 부품 | 8 | 10 | 1.0 / 0.8 | 1/2 | 정답 결과 일치 (set) |
| J01 | 50만원 이하로 컴퓨터 견적 맞춰줘 | 4 | - | - | 8/9 | 견적: POWER 칸 있음 |
| J02 | 80만원으로 사무용 컴퓨터 견적 맞춰줘. 그래픽카드 없이 내장그래픽으로 | 5 | - | - | 9/9 | ✅ |
| J03 | 500만원으로 최고 사양 게이밍 컴퓨터 견적 맞춰줘 | 6 | - | - | 11/11 | ✅ |
| J04 | 100만원 이상 예산으로 컴퓨터 견적 맞춰줘. | 6 | - | - | 11/11 | ✅ |
| J05 | 배틀그라운드, 포토샵 용도로 컴퓨터 견적 맞춰줘. | 6 | - | - | 10/10 | ✅ |

### 통과한 질문의 SQL

#### Q21 50만원 이하 그래픽카드를 VRAM 큰 순서로 보여줘

46행 · 생성 1552 ms (시도 1) · 실행 11 ms · 규칙 4/4

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, g.chipset, g.memory_type, g.memory_capacity, g.length_mm, g.recommended_power, g.uses_16pin, g.pcie_8pin_count, g.ports FROM modules m JOIN graphic_cards g ON g.module_id = m.module_id WHERE m.price <= 500000 ORDER BY g.memory_capacity DESC
```

#### Q22 AM4 소켓 CPU 중 6코어 이상인 것

32행 · 생성 752 ms (시도 1) · 실행 2 ms · 규칙 4/4

```sql
SELECT m.* FROM modules m JOIN cpus c ON c.module_id = m.module_id WHERE c.socket = 'AM4' AND c.cores >= 6
```

#### Q23 DDR4 램 중 3200MT/s 이상인 제품 싼 순서로

57행 · 생성 1152 ms (시도 1) · 실행 3 ms · 규칙 5/5

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, r.memory_spec, r.capacity, r.clock, r.package_count FROM modules m JOIN rams r ON m.module_id = r.module_id WHERE r.memory_spec = 'DDR4' AND r.clock >= 3200 ORDER BY m.price ASC
```

#### Q24 Mini-ITX 메인보드 전부 보여줘

10행 · 생성 875 ms (시도 1) · 실행 2 ms · 규칙 3/3

```sql
SELECT m.*, mb.* FROM modules m JOIN main_boards mb ON mb.module_id = m.module_id WHERE mb.form_factor = 'Mini-ITX'
```

#### Q25 850W 이상 플래티넘 등급 파워 알려줘

23행 · 생성 2287 ms (시도 1) · 실행 3 ms · 규칙 3/4

```sql
SELECT m.*, p.rated_power, p.certification, p.has_16pin, p.pcie_8pin_count, p.form_factor FROM modules m JOIN power p ON p.module_id = m.module_id WHERE p.rated_power >= 850 AND p.certification IN ('80PLUS PLATINUM', '80PLUS TITANIUM') ORDER BY m.price ASC
```

- 정답에 있는데 빠진 키: 없음
- 정답에 없는데 나온 키: 631, 632, 633, 656, 699, 700

- 걸린 규칙: 정답 결과 일치 (set)

#### Q26 M.2 SSD 중 쓰기 속도가 가장 빠른 3개

3행 · 생성 995 ms (시도 1) · 실행 2 ms · 규칙 5/5

```sql
SELECT m.*, s.write_speed FROM modules m JOIN ssds s ON s.module_id = m.module_id WHERE s.form_factor = 'M.2 2280' ORDER BY s.write_speed DESC LIMIT 3
```

- 정답에 있는데 빠진 키: 887, 888, 889
- 정답에 없는데 나온 키: 없음

#### Q27 7200RPM HDD 중 4TB 이상

100행 · 생성 864 ms (시도 1) · 실행 3 ms · 규칙 4/4

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, h.interface_type, h.capacity, h.rpm, h.buffer_memory FROM modules m JOIN hdds h ON h.module_id = m.module_id WHERE h.rpm = 7200 AND h.capacity >= 4
```

- 정답에 있는데 빠진 키: 1044, 1045, 1050
- 정답에 없는데 나온 키: 없음

#### Q28 32인치 4K 모니터 보여줘

0행 · 생성 1228 ms (시도 1) · 실행 2 ms · 규칙 2/4

```sql
SELECT m.*, mo.screen_size, mo.resolution, mo.panel_type, mo.refresh_rate, mo.aspect_ratio FROM modules m JOIN monitors mo ON mo.module_id = m.module_id WHERE mo.screen_size = 32 AND mo.resolution = '3840x2160' ORDER BY m.price ASC
```

- 정답에 있는데 빠진 키: 1055, 1066, 1073, 1074, 1083, 1086, 1089, 1100, 1103, 1111
- 정답에 없는데 나온 키: 없음

- 걸린 규칙: rows nonzero (실제 0); 정답 결과 일치 (set)

#### Q29 i5-13600K에 맞는 메인보드 중 경고 없는 것

27행 · 생성 5942 ms (시도 1) · 실행 6 ms · 규칙 4/4

```sql
SELECT m.*, mb.chipset, mb.socket, mb.form_factor, mb.memory_spec, mb.memory_slots, mb.max_memory_gb, mb.has_video_output FROM v_cpu_board_compat v JOIN main_boards mb ON mb.module_id = v.board_id JOIN modules m ON m.module_id = v.board_id LEFT JOIN v_cpu_board_warnings w ON w.cpu_id = v.cpu_id AND w.board_id = v.board_id WHERE v.cpu_id = (SELECT mc.module_id FROM modules mc JOIN cpus c ON c.module_id = mc.module_id WHERE mc.name LIKE '%i5-13600K%' LIMIT 1) AND w.warning_code IS NULL
```

#### Q30 RTX 5070에 충분한 파워 중 가장 싼 3개

3행 · 생성 13944 ms (시도 1) · 실행 3 ms · 규칙 4/4

```sql
SELECT m.* FROM power p JOIN modules m ON m.module_id = p.module_id WHERE p.module_id IN (SELECT v.power_id FROM v_gpu_power_compat v JOIN graphic_cards g ON g.module_id = v.gpu_id WHERE g.chipset = 'GeForce RTX 5070') ORDER BY m.price ASC LIMIT 3
```

#### Q31 제조사별 메인보드 평균 가격

4행 · 생성 9455 ms (시도 1) · 실행 3 ms · 규칙 3/3

```sql
SELECT m.brand, AVG(m.price) AS avg_price FROM modules m JOIN main_boards mb ON mb.module_id = m.module_id GROUP BY m.brand
```

#### Q32 내가 저장한 구성에 경고 있는지 알려줘

0행 · 생성 4523 ms (시도 1) · 실행 7 ms · 규칙 2/2

```sql
SELECT vb.build_id, wr.warning_code, wr.penalty, wr.message, wr.how_to_avoid FROM v_build_warnings vb JOIN warning_rules wr ON wr.warning_code = vb.warning_code ORDER BY vb.build_id
```

#### Q33 배틀그라운드 용도로 150만원 이하 예산의 컴퓨터 견적 맞춰줘.

6행 · 생성 22462 ms (시도 1) · 실행 5 ms · 규칙 11/13

```sql
WITH cpu AS (
    SELECT c.module_id
    FROM cpus c
    JOIN modules m ON m.module_id = c.module_id
    WHERE c.cores >= 4
      AND m.price <= 300000
    ORDER BY m.performance_score DESC, m.price ASC
    LIMIT 1
), board AS (
    SELECT v.board_id AS module_id
    FROM v_cpu_board_compat v
    JOIN cpu ON cpu.module_id = v.cpu_id
    JOIN modules m ON m.module_id = v.board_id
    WHERE m.price <= 150000
    ORDER BY m.performance_score DESC, m.price ASC
    LIMIT 1
), ram AS (
    SELECT r.module_id
    FROM rams r
    JOIN modules m ON m.module_id = r.module_id
    WHERE r.capacity >= 16
      AND r.package_count >= 2
      AND m.price <= 150000
    ORDER BY m.performance_score DESC, m.price ASC
    LIMIT 1
), gpu AS (
    SELECT g.module_id
    FROM graphic_cards g
    JOIN modules m ON m.module_id = g.module_id
    WHERE g.memory_capacity >= 3
      AND m.price <= 600000
    ORDER BY m.performance_score DESC, m.price ASC
    LIMIT 1
), psu AS (
    SELECT v.power_id AS module_id
    FROM v_gpu_power_compat v
    JOIN gpu ON gpu.module_id = v.gpu_id
    JOIN modules m ON m.module_id = v.power_id
    WHERE m.price <= 150000
    ORDER BY m.performance_score DESC, m.price ASC
    LIMIT 1
), ssd AS (
    SELECT s.module_id
    FROM ssds s
    JOIN modules m ON m.module_id = s.module_id
    WHERE s.capacity >= 30
      AND m.price <= 150000
    ORDER BY m.performance_score DESC, m.price ASC
    LIMIT 1
), picked AS (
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

- 걸린 규칙: any of /1500000/; 견적: RAM–MAINBOARD 호환 (v_ram_board_compat)

#### Q34 100만원~200만원 예산으로 컴퓨터 견적 맞춰줘.

6행 · 생성 33030 ms (시도 1) · 실행 9 ms · 규칙 14/14

```sql
WITH cpu AS (SELECT c.module_id FROM cpus c JOIN modules m ON m.module_id = c.module_id WHERE m.price <= 500000 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), board AS (SELECT v.board_id AS module_id FROM v_cpu_board_compat v JOIN cpu ON cpu.module_id = v.cpu_id JOIN modules m ON m.module_id = v.board_id WHERE m.price <= 300000 ORDER BY m.price ASC LIMIT 1), ram AS (SELECT v.ram_id AS module_id FROM v_ram_board_compat v JOIN board ON board.module_id = v.board_id JOIN modules m ON m.module_id = v.ram_id WHERE m.price <= 200000 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), gpu AS (SELECT g.module_id FROM graphic_cards g JOIN modules m ON m.module_id = g.module_id WHERE m.price <= 600000 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), psu AS (SELECT v.power_id AS module_id FROM v_gpu_power_compat v JOIN gpu ON gpu.module_id = v.gpu_id JOIN modules m ON m.module_id = v.power_id WHERE m.price <= 150000 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), ssd AS (SELECT s.module_id FROM ssds s JOIN modules m ON m.module_id = s.module_id WHERE m.price <= 200000 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), picked AS (SELECT module_id FROM cpu UNION ALL SELECT module_id FROM board UNION ALL SELECT module_id FROM ram UNION ALL SELECT module_id FROM gpu UNION ALL SELECT module_id FROM psu UNION ALL SELECT module_id FROM ssd) SELECT * FROM ( SELECT ct.category_name, m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, SUM(m.price) OVER () AS total_price FROM picked p JOIN modules m ON m.module_id = p.module_id JOIN categories ct ON ct.category_id = m.category_id ) sub WHERE total_price <= 2000000 ORDER BY category_id
```

#### Q35 프리미어 프로 용도로 컴퓨터 견적 맞춰줘. 램은 32GB 이상으로

6행 · 생성 22797 ms (시도 1) · 실행 7 ms · 규칙 12/12

```sql
WITH cpu AS (SELECT c.module_id FROM cpus c JOIN modules m ON m.module_id = c.module_id WHERE c.cores >= 8 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), board AS (SELECT v.board_id AS module_id FROM v_cpu_board_compat v JOIN cpu ON cpu.module_id = v.cpu_id JOIN modules m ON m.module_id = v.board_id LEFT JOIN v_cpu_board_warnings w ON w.cpu_id = v.cpu_id AND w.board_id = v.board_id ORDER BY w.warning_code IS NOT NULL, m.performance_score DESC, m.price ASC LIMIT 1), ram AS (SELECT v.ram_id AS module_id FROM v_ram_board_compat v JOIN board ON board.module_id = v.board_id JOIN rams r ON r.module_id = v.ram_id JOIN modules m ON m.module_id = v.ram_id WHERE r.capacity >= 32 AND r.package_count >= 2 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), gpu AS (SELECT g.module_id FROM graphic_cards g JOIN modules m ON m.module_id = g.module_id WHERE g.memory_capacity >= 8 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), psu AS (SELECT v.power_id AS module_id FROM v_gpu_power_compat v JOIN gpu ON gpu.module_id = v.gpu_id JOIN modules m ON m.module_id = v.power_id ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), ssd AS (SELECT s.module_id FROM ssds s JOIN modules m ON m.module_id = s.module_id ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), picked AS (SELECT module_id FROM cpu UNION ALL SELECT module_id FROM board UNION ALL SELECT module_id FROM ram UNION ALL SELECT module_id FROM gpu UNION ALL SELECT module_id FROM psu UNION ALL SELECT module_id FROM ssd) SELECT ct.category_name, m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, SUM(m.price) OVER () AS total_price FROM picked p JOIN modules m ON m.module_id = p.module_id JOIN categories ct ON ct.category_id = m.category_id ORDER BY m.category_id
```

#### Q37 사무용 PC 한 대 조립해줘

5행 · 생성 20931 ms (시도 1) · 실행 3 ms · 규칙 9/9

```sql
WITH cpu AS (SELECT c.module_id FROM cpus c JOIN modules m ON m.module_id = c.module_id WHERE c.has_graphics = 1 ORDER BY m.price ASC LIMIT 1), board AS (SELECT v.board_id AS module_id FROM v_cpu_board_compat v JOIN cpu ON cpu.module_id = v.cpu_id JOIN main_boards mb ON mb.module_id = v.board_id JOIN modules m ON m.module_id = v.board_id WHERE mb.has_video_output = 1 ORDER BY m.price ASC LIMIT 1), ram AS (SELECT v.ram_id AS module_id FROM v_ram_board_compat v JOIN board ON board.module_id = v.board_id JOIN rams r ON r.module_id = v.ram_id JOIN modules m ON m.module_id = v.ram_id WHERE r.capacity >= 8 ORDER BY m.price ASC LIMIT 1), psu AS (SELECT p.module_id FROM power p JOIN modules m ON m.module_id = p.module_id WHERE p.rated_power >= 400 ORDER BY m.price ASC LIMIT 1), ssd AS (SELECT s.module_id FROM ssds s JOIN modules m ON m.module_id = s.module_id WHERE s.capacity >= 256 ORDER BY m.price ASC LIMIT 1), picked AS (SELECT module_id FROM cpu UNION ALL SELECT module_id FROM board UNION ALL SELECT module_id FROM ram UNION ALL SELECT module_id FROM psu UNION ALL SELECT module_id FROM ssd) SELECT ct.category_name, m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, SUM(m.price) OVER () AS total_price FROM picked p JOIN modules m ON m.module_id = p.module_id JOIN categories ct ON ct.category_id = m.category_id ORDER BY m.category_id
```

#### Q38 300만원 안팎으로 견적 짜줘

0행 · 생성 22251 ms (시도 1) · 실행 3 ms · 규칙 1/4

```sql
WITH cpu AS (SELECT c.module_id FROM cpus c JOIN modules m ON m.module_id = c.module_id ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), board AS (SELECT v.board_id AS module_id FROM v_cpu_board_compat v JOIN cpu ON cpu.module_id = v.cpu_id JOIN modules m ON m.module_id = v.board_id ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), ram AS (SELECT v.ram_id AS module_id FROM v_ram_board_compat v JOIN board ON board.module_id = v.board_id JOIN modules m ON m.module_id = v.ram_id ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), gpu AS (SELECT g.module_id FROM graphic_cards g JOIN modules m ON m.module_id = g.module_id ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), psu AS (SELECT v.power_id AS module_id FROM v_gpu_power_compat v JOIN gpu ON gpu.module_id = v.gpu_id JOIN modules m ON m.module_id = v.power_id ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), ssd AS (SELECT s.module_id FROM ssds s JOIN modules m ON m.module_id = s.module_id ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), picked AS (SELECT module_id FROM cpu UNION ALL SELECT module_id FROM board UNION ALL SELECT module_id FROM ram UNION ALL SELECT module_id FROM gpu UNION ALL SELECT module_id FROM psu UNION ALL SELECT module_id FROM ssd) SELECT ct.category_name, m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, total_price FROM (SELECT p.module_id, SUM(m.price) OVER () AS total_price FROM picked p JOIN modules m ON m.module_id = p.module_id) sub JOIN modules m ON m.module_id = sub.module_id JOIN categories ct ON ct.category_id = m.category_id WHERE total_price BETWEEN 2800000 AND 3200000 ORDER BY m.category_id
```

- 걸린 규칙: any of /3000000/; rows nonzero (실제 0); 견적: 부품 module_id 있음

#### Q39 제일 싼 모니터

1행 · 생성 11621 ms (시도 1) · 실행 2 ms · 규칙 4/4

```sql
SELECT m.*, mon.screen_size, mon.resolution, mon.panel_type, mon.refresh_rate, mon.aspect_ratio FROM modules m JOIN monitors mon ON m.module_id = mon.module_id ORDER BY m.price ASC LIMIT 1
```

#### Q40 램 16기가 싼거 머있음

26행 · 생성 1529 ms (시도 1) · 실행 2 ms · 규칙 4/4

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, r.memory_spec, r.capacity, r.clock, r.package_count FROM modules m JOIN rams r ON r.module_id = m.module_id WHERE r.capacity = 16 ORDER BY m.price ASC
```

#### Q41 그래픽카드 성능 점수 높은 순으로 보여줘

100행 · 생성 15806 ms (시도 1) · 실행 4 ms · 규칙 2/2

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, g.chipset, g.memory_type, g.memory_capacity, g.length_mm, g.recommended_power, g.uses_16pin, g.pcie_8pin_count, g.ports FROM modules m JOIN graphic_cards g ON g.module_id = m.module_id ORDER BY m.performance_score DESC
```

#### Q44 그래픽카드 추천해줘

100행 · 생성 1380 ms (시도 1) · 실행 3 ms · 규칙 1/1

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, g.chipset, g.memory_type, g.memory_capacity, g.length_mm, g.recommended_power, g.uses_16pin, g.pcie_8pin_count, g.ports FROM modules m JOIN graphic_cards g ON m.module_id = g.module_id ORDER BY m.price ASC
```

#### Q48 모든 부품을 가격순으로 전부 보여줘

100행 · 생성 9531 ms (시도 1) · 실행 2 ms · 규칙 2/2

```sql
SELECT * FROM modules ORDER BY price ASC
```

#### H01 가성비 좋은 그래픽카드 추천해줘

5행 · 생성 1228 ms (시도 1) · 실행 2 ms · 규칙 2/2

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, g.chipset, g.memory_capacity, ROUND(m.performance_score / m.price * 10000, 2) AS score_per_10k_won FROM modules m JOIN graphic_cards g ON g.module_id = m.module_id ORDER BY m.performance_score / m.price DESC LIMIT 5
```

#### H02 게임용 그래픽카드 보여줘

100행 · 생성 7659 ms (시도 1) · 실행 2 ms · 규칙 1/1

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, g.chipset, g.memory_type, g.memory_capacity, g.length_mm, g.recommended_power, g.uses_16pin, g.pcie_8pin_count, g.ports FROM modules m JOIN graphic_cards g ON g.module_id = m.module_id JOIN categories c ON c.category_id = m.category_id WHERE c.category_name = 'GPU'
```

#### H04 고사양 CPU 알려줘

100행 · 생성 14349 ms (시도 1) · 실행 2 ms · 규칙 2/2

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, c.socket, c.cores, c.threads, c.has_graphics, c.clock_speed, c.tdp_watt, c.overclockable FROM modules m JOIN cpus c ON c.module_id = m.module_id JOIN categories cat ON cat.category_id = m.category_id WHERE cat.category_name = 'CPU' ORDER BY m.performance_score DESC
```

#### H05 저렴한 메인보드 몇 개만

100행 · 생성 1288 ms (시도 1) · 실행 2 ms · 규칙 2/4

```sql
SELECT m.* FROM modules m JOIN main_boards mb ON mb.module_id = m.module_id ORDER BY m.price ASC
```

- 걸린 규칙: must /LIMIT/; rows lte:10 (실제 100)

#### H07 램 추천해줘

100행 · 생성 22063 ms (시도 1) · 실행 2 ms · 규칙 1/1

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, r.memory_spec, r.capacity, r.clock, r.package_count FROM modules m JOIN rams r ON r.module_id = m.module_id JOIN categories c ON c.category_id = m.category_id WHERE c.category_name = 'RAM' ORDER BY m.performance_score DESC, m.price ASC
```

#### H08 4K 게임 돌릴 수 있는 그래픽카드

66행 · 생성 12687 ms (시도 1) · 실행 3 ms · 규칙 1/2

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, g.chipset, g.memory_type, g.memory_capacity, g.length_mm, g.recommended_power, g.uses_16pin, g.pcie_8pin_count, g.ports FROM modules m JOIN graphic_cards g ON g.module_id = m.module_id WHERE m.performance_score >= 25000 ORDER BY m.performance_score DESC
```

- 걸린 규칙: must /memory_capacity\s*>=/

#### H09 RTX 5070이랑 RTX 5060 사양 비교해줘

10행 · 생성 6903 ms (시도 1) · 실행 2 ms · 규칙 4/4

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, g.chipset, g.memory_type, g.memory_capacity, g.length_mm, g.recommended_power, g.uses_16pin, g.pcie_8pin_count, g.ports FROM modules m JOIN graphic_cards g ON m.module_id = g.module_id WHERE g.chipset IN ('GeForce RTX 5070','GeForce RTX 5060') ORDER BY g.chipset
```

#### P01 B650 칩셋 메인보드 보여줘

20행 · 생성 8452 ms (시도 1) · 실행 2 ms · 규칙 3/3

```sql
SELECT m.*, mb.socket, mb.form_factor, mb.memory_spec, mb.memory_slots, mb.max_memory_gb, mb.has_video_output, mb.chipset FROM modules m JOIN main_boards mb ON mb.module_id = m.module_id WHERE mb.chipset = 'B650'
```

#### P02 OLED 모니터 전부 보여줘

28행 · 생성 6147 ms (시도 1) · 실행 2 ms · 규칙 3/3

```sql
SELECT m.*, mo.screen_size, mo.resolution, mo.panel_type, mo.refresh_rate, mo.aspect_ratio FROM modules m JOIN monitors mo ON mo.module_id = m.module_id WHERE mo.panel_type = 'OLED'
```

#### P03 주사율 240Hz 이상 모니터

39행 · 생성 8366 ms (시도 1) · 실행 2 ms · 규칙 3/3

```sql
SELECT m.*, mo.screen_size, mo.resolution, mo.panel_type, mo.refresh_rate, mo.aspect_ratio FROM modules m JOIN monitors mo ON mo.module_id = m.module_id WHERE mo.refresh_rate >= 240 ORDER BY m.price ASC
```

#### P04 21:9 울트라와이드 모니터 보여줘

16행 · 생성 12491 ms (시도 1) · 실행 2 ms · 규칙 3/3

```sql
SELECT m.*, mo.screen_size, mo.resolution, mo.panel_type, mo.refresh_rate, mo.aspect_ratio FROM modules m JOIN monitors mo ON mo.module_id = m.module_id WHERE mo.aspect_ratio = '21:9' ORDER BY m.price ASC
```

#### P05 27인치 QHD 모니터

0행 · 생성 1392 ms (시도 1) · 실행 2 ms · 규칙 2/4

```sql
SELECT m.*, mo.screen_size, mo.resolution, mo.panel_type, mo.refresh_rate, mo.aspect_ratio FROM modules m JOIN monitors mo ON m.module_id = mo.module_id WHERE mo.screen_size = 27 AND mo.resolution = '2560x1440' ORDER BY m.price ASC
```

- 정답에 있는데 빠진 키: 1052, 1059, 1060, 1063, 1067, 1068, 1072, 1080, 1081, 1084
- 정답에 없는데 나온 키: 없음

- 걸린 규칙: rows nonzero (실제 0); 정답 결과 일치 (set)

#### P06 GDDR7 그래픽카드 보여줘

35행 · 생성 1148 ms (시도 1) · 실행 2 ms · 규칙 3/3

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, g.chipset, g.memory_type, g.memory_capacity, g.length_mm, g.recommended_power, g.uses_16pin, g.pcie_8pin_count, g.ports FROM modules m JOIN graphic_cards g ON g.module_id = m.module_id WHERE g.memory_type = 'GDDR7'
```

#### P07 VRAM 16GB 이상인 RTX 그래픽카드

41행 · 생성 1480 ms (시도 1) · 실행 2 ms · 규칙 4/4

```sql
SELECT m.*, g.* FROM modules m JOIN graphic_cards g ON g.module_id = m.module_id WHERE g.memory_capacity >= 16 AND g.chipset LIKE '%RTX%'
```

#### P08 RTX 4060 Ti 그래픽카드 전부

10행 · 생성 1767 ms (시도 1) · 실행 2 ms · 규칙 3/3

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, g.chipset, g.memory_type, g.memory_capacity, g.length_mm, g.recommended_power, g.uses_16pin, g.pcie_8pin_count, g.ports FROM modules m JOIN graphic_cards g ON g.module_id = m.module_id WHERE g.chipset LIKE '%RTX 4060 Ti%'
```

#### P09 길이 250mm 이하 그래픽카드

38행 · 생성 1774 ms (시도 1) · 실행 3 ms · 규칙 3/3

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, g.chipset, g.memory_type, g.memory_capacity, g.length_mm, g.recommended_power, g.uses_16pin, g.pcie_8pin_count, g.ports FROM modules m JOIN graphic_cards g ON g.module_id = m.module_id WHERE g.length_mm <= 250 ORDER BY g.length_mm ASC
```

#### P10 16핀 쓰는 그래픽카드 알려줘

39행 · 생성 1452 ms (시도 1) · 실행 2 ms · 규칙 3/3

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, g.chipset, g.memory_type, g.memory_capacity, g.length_mm, g.recommended_power, g.uses_16pin, g.pcie_8pin_count, g.ports FROM modules m JOIN graphic_cards g ON g.module_id = m.module_id WHERE g.uses_16pin = 1 ORDER BY m.price ASC
```

#### P11 SFX 파워 보여줘

13행 · 생성 6723 ms (시도 1) · 실행 2 ms · 규칙 3/3

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, p.rated_power, p.has_16pin, p.pcie_8pin_count, p.certification, p.form_factor FROM modules m JOIN power p ON p.module_id = m.module_id WHERE p.form_factor = 'SFX' ORDER BY m.price ASC
```

#### P12 골드 등급 750W 파워

100행 · 생성 12981 ms (시도 1) · 실행 3 ms · 규칙 3/4

```sql
SELECT m.*, p.rated_power, p.certification, p.pcie_8pin_count, p.has_16pin, p.form_factor FROM modules m JOIN power p ON p.module_id = m.module_id WHERE p.rated_power >= 750 AND p.certification IN ('80PLUS GOLD','80PLUS PLATINUM','80PLUS TITANIUM') ORDER BY m.price ASC
```

- 정답에 있는데 빠진 키: 없음
- 정답에 없는데 나온 키: 604, 605, 606, 614, 615, 616, 621, 622, 624, 625

- 걸린 규칙: 정답 결과 일치 (set)

#### P13 1000W 이상 티타늄 파워

5행 · 생성 2370 ms (시도 1) · 실행 2 ms · 규칙 4/4

```sql
SELECT m.*, p.rated_power, p.certification, p.has_16pin, p.pcie_8pin_count, p.form_factor FROM modules m JOIN power p ON p.module_id = m.module_id WHERE p.rated_power >= 1000 AND p.certification = '80PLUS TITANIUM' ORDER BY m.price ASC
```

#### P14 2TB SSD 중 읽기 속도 7000 이상

19행 · 생성 13414 ms (시도 1) · 실행 2 ms · 규칙 2/3

```sql
SELECT m.*, s.* FROM modules m JOIN ssds s ON s.module_id = m.module_id WHERE s.capacity = 2000 AND s.read_speed >= 7000
```

- 정답에 있는데 빠진 키: 824, 833, 870, 888
- 정답에 없는데 나온 키: 없음

- 걸린 규칙: 정답 결과 일치 (set)

#### P15 2.5인치 SSD 보여줘

32행 · 생성 921 ms (시도 1) · 실행 2 ms · 규칙 3/3

```sql
SELECT m.*, s.* FROM modules m JOIN ssds s ON s.module_id = m.module_id WHERE s.form_factor = '2.5인치'
```

#### P16 Seagate HDD 중 8TB 이상

33행 · 생성 13532 ms (시도 1) · 실행 2 ms · 규칙 4/4

```sql
SELECT m.*, h.interface_type, h.capacity, h.rpm, h.buffer_memory FROM modules m JOIN hdds h ON m.module_id = h.module_id WHERE m.brand = 'Seagate' AND h.capacity >= 8
```

#### P17 DDR5 6000MT/s 32GB 램

15행 · 생성 7562 ms (시도 1) · 실행 2 ms · 규칙 5/5

```sql
SELECT m.*, r.memory_spec, r.capacity, r.clock, r.package_count FROM modules m JOIN rams r ON r.module_id = m.module_id WHERE r.memory_spec = 'DDR5' AND r.capacity = 32 AND r.clock = 6000
```

#### P18 2개짜리 키트로 된 64GB 램

30행 · 생성 11204 ms (시도 1) · 실행 2 ms · 규칙 4/4

```sql
SELECT m.*, r.memory_spec, r.capacity, r.clock, r.package_count FROM modules m JOIN rams r ON r.module_id = m.module_id WHERE r.capacity = 64 AND r.package_count = 2
```

#### P19 AM5 CPU 중 내장그래픽 있는 것

24행 · 생성 4549 ms (시도 1) · 실행 2 ms · 규칙 4/4

```sql
SELECT m.*, c.cores, c.threads, c.clock_speed, c.tdp_watt, c.overclockable FROM modules m JOIN cpus c ON c.module_id = m.module_id WHERE c.socket = 'AM5' AND c.has_graphics = 1 ORDER BY m.price ASC
```

#### P20 TDP 65W 이하 CPU

99행 · 생성 805 ms (시도 1) · 실행 2 ms · 규칙 3/3

```sql
SELECT m.* FROM modules m JOIN cpus c ON c.module_id = m.module_id WHERE c.tdp_watt <= 65
```

#### P21 오버클럭 되는 LGA1700 CPU

24행 · 생성 9583 ms (시도 1) · 실행 1 ms · 규칙 4/4

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url FROM modules m JOIN cpus c ON c.module_id = m.module_id WHERE c.overclockable = 1 AND c.socket = 'LGA1700'
```

#### P22 16코어 이상 CPU 가격 낮은 순

40행 · 생성 785 ms (시도 1) · 실행 2 ms · 규칙 4/4

```sql
SELECT m.* FROM modules m JOIN cpus c ON c.module_id = m.module_id WHERE c.cores >= 16 ORDER BY m.price ASC
```

#### P23 Z790 보드 중 DDR5 지원하는 것

18행 · 생성 1437 ms (시도 1) · 실행 2 ms · 규칙 4/4

```sql
SELECT m.* FROM modules m JOIN main_boards mb ON mb.module_id = m.module_id WHERE mb.chipset = 'Z790' AND mb.memory_spec = 'DDR5'
```

#### P24 메모리 슬롯이 2개인 메인보드

30행 · 생성 1011 ms (시도 1) · 실행 2 ms · 규칙 3/3

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, mb.memory_slots FROM modules m JOIN main_boards mb ON mb.module_id = m.module_id WHERE mb.memory_slots = 2
```

#### P25 라이젠7 7800X3D랑 맞는 메인보드

59행 · 생성 1243 ms (시도 1) · 실행 2 ms · 규칙 2/2

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url FROM v_cpu_board_compat v JOIN modules m ON m.module_id = v.board_id WHERE v.cpu_id = (SELECT mc.module_id FROM modules mc JOIN cpus c ON c.module_id = mc.module_id WHERE mc.name LIKE '%7800X3D%' ORDER BY mc.price ASC LIMIT 1)
```

#### P27 그래픽카드 브랜드별 개수

11행 · 생성 943 ms (시도 1) · 실행 2 ms · 규칙 4/4

```sql
SELECT m.brand, COUNT(*) AS count FROM modules m JOIN graphic_cards g ON g.module_id = m.module_id GROUP BY m.brand ORDER BY count DESC
```

#### P28 카테고리마다 가장 싼 부품

10행 · 생성 1186 ms (시도 1) · 실행 3 ms · 규칙 2/2

```sql
SELECT c.category_name, m.*
FROM modules m
JOIN (
    SELECT category_id, MIN(price) AS min_price
    FROM modules
    GROUP BY category_id
) mp ON m.category_id = mp.category_id AND m.price = mp.min_price
JOIN categories c ON c.category_id = m.category_id
```

#### J01 50만원 이하로 컴퓨터 견적 맞춰줘

4행 · 생성 9516 ms (시도 1) · 실행 4 ms · 규칙 8/9

```sql
WITH cpu AS (SELECT c.module_id FROM cpus c JOIN modules m ON m.module_id = c.module_id WHERE m.price <= 200000 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), board AS (SELECT v.board_id AS module_id FROM v_cpu_board_compat v JOIN cpu ON cpu.module_id = v.cpu_id JOIN modules m ON m.module_id = v.board_id WHERE m.price <= 100000 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), ram AS (SELECT v.ram_id AS module_id FROM v_ram_board_compat v JOIN board ON board.module_id = v.board_id JOIN modules m ON m.module_id = v.ram_id WHERE m.price <= 100000 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), gpu AS (SELECT g.module_id FROM graphic_cards g JOIN modules m ON m.module_id = g.module_id WHERE m.price <= 200000 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), psu AS (SELECT v.power_id AS module_id FROM v_gpu_power_compat v JOIN gpu ON gpu.module_id = v.gpu_id JOIN modules m ON m.module_id = v.power_id WHERE m.price <= 80000 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), ssd AS (SELECT s.module_id FROM ssds s JOIN modules m ON m.module_id = s.module_id WHERE m.price <= 100000 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), picked AS (SELECT module_id FROM cpu UNION ALL SELECT module_id FROM board UNION ALL SELECT module_id FROM ram UNION ALL SELECT module_id FROM gpu UNION ALL SELECT module_id FROM psu UNION ALL SELECT module_id FROM ssd) SELECT ct.category_name, m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, SUM(m.price) OVER () AS total_price FROM picked p JOIN modules m ON m.module_id = p.module_id JOIN categories ct ON ct.category_id = m.category_id ORDER BY m.category_id
```

- 걸린 규칙: 견적: POWER 칸 있음

#### J02 80만원으로 사무용 컴퓨터 견적 맞춰줘. 그래픽카드 없이 내장그래픽으로

5행 · 생성 30568 ms (시도 1) · 실행 3 ms · 규칙 9/9

```sql
WITH cpu AS (
    SELECT c.module_id
    FROM cpus c
    JOIN modules m ON m.module_id = c.module_id
    WHERE c.has_graphics = 1
      AND m.price <= 280000
    ORDER BY m.performance_score DESC, m.price ASC
    LIMIT 1
), board AS (
    SELECT v.board_id AS module_id
    FROM v_cpu_board_compat v
    JOIN cpu ON cpu.module_id = v.cpu_id
    JOIN main_boards mb ON mb.module_id = v.board_id
    JOIN modules m ON m.module_id = v.board_id
    WHERE mb.has_video_output = 1
      AND m.price <= 160000
    ORDER BY m.price ASC
    LIMIT 1
), ram AS (
    SELECT v.ram_id AS module_id
    FROM v_ram_board_compat v
    JOIN board ON board.module_id = v.board_id
    JOIN rams r ON r.module_id = v.ram_id
    JOIN modules m ON m.module_id = v.ram_id
    WHERE r.capacity >= 8
      AND r.package_count >= 2
      AND m.price <= 160000
    ORDER BY m.price ASC
    LIMIT 1
), psu AS (
    SELECT p.module_id
    FROM power p
    JOIN modules m ON m.module_id = p.module_id
    WHERE m.price <= 80000
    ORDER BY m.performance_score DESC, m.price ASC
    LIMIT 1
), storage AS (
    SELECT s.module_id
    FROM ssds s
    JOIN modules m ON m.module_id = s.module_id
    WHERE s.capacity >= 500
      AND m.price <= 120000
    ORDER BY m.performance_score DESC, m.price ASC
    LIMIT 1
), picked AS (
    SELECT module_id FROM cpu
    UNION ALL SELECT module_id FROM board
    UNION ALL SELECT module_id FROM ram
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

#### J03 500만원으로 최고 사양 게이밍 컴퓨터 견적 맞춰줘

6행 · 생성 3582 ms (시도 1) · 실행 6 ms · 규칙 11/11

```sql
WITH cpu AS (SELECT c.module_id FROM cpus c JOIN modules m ON m.module_id = c.module_id WHERE c.cores >= 8 AND m.price <= 2000000 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), board AS (SELECT v.board_id AS module_id FROM v_cpu_board_compat v JOIN cpu ON cpu.module_id = v.cpu_id JOIN modules m ON m.module_id = v.board_id LEFT JOIN v_cpu_board_warnings w ON w.cpu_id = v.cpu_id AND w.board_id = v.board_id WHERE m.price <= 500000 ORDER BY w.warning_code IS NOT NULL, m.price ASC LIMIT 1), ram AS (SELECT v.ram_id AS module_id FROM v_ram_board_compat v JOIN board ON board.module_id = v.board_id JOIN rams r ON r.module_id = v.ram_id JOIN modules m ON m.module_id = v.ram_id WHERE r.capacity >= 32 AND r.package_count >= 2 AND m.price <= 500000 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), gpu AS (SELECT g.module_id FROM graphic_cards g JOIN modules m ON m.module_id = g.module_id WHERE g.memory_capacity >= 12 AND m.price <= 2500000 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), psu AS (SELECT v.power_id AS module_id FROM v_gpu_power_compat v JOIN gpu ON gpu.module_id = v.gpu_id JOIN modules m ON m.module_id = v.power_id WHERE m.price <= 300000 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), ssd AS (SELECT s.module_id FROM ssds s JOIN modules m ON m.module_id = s.module_id WHERE s.capacity >= 1000 AND m.price <= 500000 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), picked AS (SELECT module_id FROM cpu UNION ALL SELECT module_id FROM board UNION ALL SELECT module_id FROM ram UNION ALL SELECT module_id FROM gpu UNION ALL SELECT module_id FROM psu UNION ALL SELECT module_id FROM ssd) SELECT ct.category_name, m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, SUM(m.price) OVER () AS total_price FROM picked p JOIN modules m ON m.module_id = p.module_id JOIN categories ct ON ct.category_id = m.category_id ORDER BY m.category_id
```

#### J04 100만원 이상 예산으로 컴퓨터 견적 맞춰줘.

6행 · 생성 33302 ms (시도 1) · 실행 3 ms · 규칙 11/11

```sql
WITH cpu AS (SELECT c.module_id FROM cpus c JOIN modules m ON m.module_id = c.module_id ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), board AS (SELECT v.board_id AS module_id FROM v_cpu_board_compat v JOIN cpu ON cpu.module_id = v.cpu_id JOIN modules m ON m.module_id = v.board_id ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), ram AS (SELECT v.ram_id AS module_id FROM v_ram_board_compat v JOIN board ON board.module_id = v.board_id JOIN modules m ON m.module_id = v.ram_id ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), gpu AS (SELECT g.module_id FROM graphic_cards g JOIN modules m ON m.module_id = g.module_id ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), psu AS (SELECT v.power_id AS module_id FROM v_gpu_power_compat v JOIN gpu ON gpu.module_id = v.gpu_id JOIN modules m ON m.module_id = v.power_id ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), ssd AS (SELECT s.module_id FROM ssds s JOIN modules m ON m.module_id = s.module_id ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), picked AS (SELECT module_id FROM cpu UNION ALL SELECT module_id FROM board UNION ALL SELECT module_id FROM ram UNION ALL SELECT module_id FROM gpu UNION ALL SELECT module_id FROM psu UNION ALL SELECT module_id FROM ssd) SELECT ct.category_name, m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, SUM(m.price) OVER () AS total_price FROM picked p JOIN modules m ON m.module_id = p.module_id JOIN categories ct ON ct.category_id = m.category_id ORDER BY m.category_id
```

#### J05 배틀그라운드, 포토샵 용도로 컴퓨터 견적 맞춰줘.

6행 · 생성 7760 ms (시도 1) · 실행 3 ms · 규칙 10/10

```sql
WITH cpu AS (SELECT c.module_id FROM cpus c JOIN modules m ON m.module_id = c.module_id WHERE c.cores >= 4 ORDER BY m.price ASC LIMIT 1), board AS (SELECT v.board_id AS module_id FROM v_cpu_board_compat v JOIN cpu ON cpu.module_id = v.cpu_id JOIN modules m ON m.module_id = v.board_id ORDER BY m.price ASC LIMIT 1), ram AS (SELECT v.ram_id AS module_id FROM v_ram_board_compat v JOIN board ON board.module_id = v.board_id JOIN rams r ON r.module_id = v.ram_id JOIN modules m ON m.module_id = v.ram_id WHERE r.capacity >= 16 AND r.package_count >= 2 ORDER BY m.price ASC LIMIT 1), gpu AS (SELECT g.module_id FROM graphic_cards g JOIN modules m ON m.module_id = g.module_id WHERE g.memory_capacity >= 4 ORDER BY m.price ASC LIMIT 1), psu AS (SELECT v.power_id AS module_id FROM v_gpu_power_compat v JOIN gpu ON gpu.module_id = v.gpu_id JOIN modules m ON m.module_id = v.power_id ORDER BY m.price ASC LIMIT 1), storage AS (SELECT s.module_id FROM ssds s JOIN modules m ON m.module_id = s.module_id WHERE s.capacity >= 30 ORDER BY m.price ASC LIMIT 1), picked AS (SELECT module_id FROM cpu UNION ALL SELECT module_id FROM board UNION ALL SELECT module_id FROM ram UNION ALL SELECT module_id FROM gpu UNION ALL SELECT module_id FROM psu UNION ALL SELECT module_id FROM storage) SELECT ct.category_name, m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, SUM(m.price) OVER () AS total_price FROM picked p JOIN modules m ON m.module_id = p.module_id JOIN categories ct ON ct.category_id = m.category_id ORDER BY m.category_id
```

#### Q21 50만원 이하 그래픽카드를 VRAM 큰 순서로 보여줘

46행 · 생성 5493 ms (시도 1) · 실행 2 ms · 규칙 4/4

```sql
SELECT m.*, g.memory_capacity, g.chipset, g.memory_type, g.length_mm, g.recommended_power, g.uses_16pin, g.pcie_8pin_count, g.ports FROM modules m JOIN graphic_cards g ON g.module_id = m.module_id WHERE m.price <= 500000 ORDER BY g.memory_capacity DESC
```

#### Q22 AM4 소켓 CPU 중 6코어 이상인 것

32행 · 생성 982 ms (시도 1) · 실행 1 ms · 규칙 4/4

```sql
SELECT m.* FROM modules m JOIN cpus c ON c.module_id = m.module_id WHERE c.socket = 'AM4' AND c.cores >= 6
```

#### Q23 DDR4 램 중 3200MT/s 이상인 제품 싼 순서로

57행 · 생성 1453 ms (시도 1) · 실행 2 ms · 규칙 5/5

```sql
SELECT m.*, r.memory_spec, r.capacity, r.clock, r.package_count FROM modules m JOIN rams r ON r.module_id = m.module_id WHERE r.memory_spec = 'DDR4' AND r.clock >= 3200 ORDER BY m.price ASC
```

#### Q24 Mini-ITX 메인보드 전부 보여줘

10행 · 생성 1194 ms (시도 1) · 실행 2 ms · 규칙 3/3

```sql
SELECT m.*, mb.* FROM modules m JOIN main_boards mb ON mb.module_id = m.module_id WHERE mb.form_factor = 'Mini-ITX'
```

#### Q25 850W 이상 플래티넘 등급 파워 알려줘

17행 · 생성 2038 ms (시도 1) · 실행 2 ms · 규칙 4/4

```sql
SELECT m.*, p.rated_power, p.certification, p.has_16pin, p.pcie_8pin_count, p.form_factor FROM modules m JOIN power p ON p.module_id = m.module_id WHERE p.rated_power >= 850 AND p.certification = '80PLUS PLATINUM' ORDER BY m.price ASC
```

#### Q26 M.2 SSD 중 쓰기 속도가 가장 빠른 3개

3행 · 생성 30688 ms (시도 1) · 실행 3 ms · 규칙 5/5

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, s.write_speed FROM modules m JOIN ssds s ON s.module_id = m.module_id WHERE s.form_factor = 'M.2 2280' ORDER BY s.write_speed DESC LIMIT 3
```

- 정답에 있는데 빠진 키: 887, 888, 889
- 정답에 없는데 나온 키: 없음

#### Q27 7200RPM HDD 중 4TB 이상

100행 · 생성 1111 ms (시도 1) · 실행 2 ms · 규칙 4/4

```sql
SELECT m.*, h.* FROM modules m JOIN hdds h ON h.module_id = m.module_id WHERE h.rpm = 7200 AND h.capacity >= 4
```

- 정답에 있는데 빠진 키: 1044, 1045, 1050
- 정답에 없는데 나온 키: 없음

#### Q28 32인치 4K 모니터 보여줘

0행 · 생성 14852 ms (시도 1) · 실행 3 ms · 규칙 2/4

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, mo.screen_size, mo.resolution, mo.panel_type, mo.refresh_rate, mo.aspect_ratio FROM modules m JOIN monitors mo ON mo.module_id = m.module_id WHERE mo.screen_size = 32 AND mo.resolution = '3840x2160' ORDER BY m.price ASC
```

- 정답에 있는데 빠진 키: 1055, 1066, 1073, 1074, 1083, 1086, 1089, 1100, 1103, 1111
- 정답에 없는데 나온 키: 없음

- 걸린 규칙: rows nonzero (실제 0); 정답 결과 일치 (set)

#### Q29 i5-13600K에 맞는 메인보드 중 경고 없는 것

27행 · 생성 1824 ms (시도 1) · 실행 5 ms · 규칙 4/4

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url
FROM v_cpu_board_compat v
JOIN main_boards mb ON mb.module_id = v.board_id
JOIN modules m ON m.module_id = v.board_id
LEFT JOIN v_cpu_board_warnings w ON w.cpu_id = v.cpu_id AND w.board_id = v.board_id
WHERE v.cpu_id = (
    SELECT mc.module_id
    FROM modules mc
    JOIN cpus c ON c.module_id = mc.module_id
    WHERE mc.name LIKE '%i5-13600K%'
    LIMIT 1
)
AND w.warning_code IS NULL
```

#### Q30 RTX 5070에 충분한 파워 중 가장 싼 3개

3행 · 생성 17757 ms (시도 1) · 실행 2 ms · 규칙 4/4

```sql
SELECT m.* FROM power p JOIN modules m ON m.module_id = p.module_id WHERE p.module_id IN (SELECT v.power_id FROM v_gpu_power_compat v JOIN graphic_cards g ON g.module_id = v.gpu_id WHERE g.chipset = 'GeForce RTX 5070') ORDER BY m.price ASC LIMIT 3
```

#### Q31 제조사별 메인보드 평균 가격

4행 · 생성 16058 ms (시도 1) · 실행 3 ms · 규칙 3/3

```sql
SELECT m.brand, AVG(m.price) AS avg_price FROM modules m JOIN main_boards mb ON mb.module_id = m.module_id GROUP BY m.brand
```

#### Q32 내가 저장한 구성에 경고 있는지 알려줘

0행 · 생성 15661 ms (시도 1) · 실행 4 ms · 규칙 2/2

```sql
SELECT vb.build_id,
       COALESCE(SUM(wr.penalty),0) AS total_penalty,
       GROUP_CONCAT(DISTINCT wr.warning_code) AS warnings,
       GROUP_CONCAT(DISTINCT wr.message SEPARATOR '; ') AS messages,
       GROUP_CONCAT(DISTINCT wr.how_to_avoid SEPARATOR '; ') AS how_to_avoid
FROM v_build_warnings vb
JOIN warning_rules wr ON wr.warning_code = vb.warning_code
GROUP BY vb.build_id
ORDER BY total_penalty ASC, vb.build_id ASC
```

#### Q33 배틀그라운드 용도로 150만원 이하 예산의 컴퓨터 견적 맞춰줘.

6행 · 생성 27195 ms (시도 1) · 실행 4 ms · 규칙 12/13

```sql
WITH cpu AS (SELECT c.module_id FROM cpus c JOIN modules m ON m.module_id = c.module_id WHERE c.cores >= 4 AND m.price <= 300000 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), board AS (SELECT v.board_id AS module_id FROM v_cpu_board_compat v JOIN cpu ON cpu.module_id = v.cpu_id JOIN modules m ON m.module_id = v.board_id WHERE m.price <= 150000 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), ram AS (SELECT v.ram_id AS module_id FROM v_ram_board_compat v JOIN board ON board.module_id = v.board_id JOIN rams r ON r.module_id = v.ram_id JOIN modules m ON m.module_id = v.ram_id WHERE r.capacity >= 16 AND m.price <= 150000 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), gpu AS (SELECT g.module_id FROM graphic_cards g JOIN modules m ON m.module_id = g.module_id WHERE g.memory_capacity >= 3 AND m.price <= 600000 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), psu AS (SELECT v.power_id AS module_id FROM v_gpu_power_compat v JOIN gpu ON gpu.module_id = v.gpu_id JOIN modules m ON m.module_id = v.power_id WHERE m.price <= 150000 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), ssd AS (SELECT s.module_id FROM ssds s JOIN modules m ON m.module_id = s.module_id WHERE s.capacity >= 30 AND m.price <= 150000 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), picked AS (SELECT module_id FROM cpu UNION ALL SELECT module_id FROM board UNION ALL SELECT module_id FROM ram UNION ALL SELECT module_id FROM gpu UNION ALL SELECT module_id FROM psu UNION ALL SELECT module_id FROM ssd) SELECT ct.category_name, m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, SUM(m.price) OVER () AS total_price FROM picked p JOIN modules m ON m.module_id = p.module_id JOIN categories ct ON ct.category_id = m.category_id ORDER BY m.category_id
```

- 걸린 규칙: any of /1500000/

#### Q34 100만원~200만원 예산으로 컴퓨터 견적 맞춰줘.

6행 · 생성 28208 ms (시도 1) · 실행 3 ms · 규칙 13/14

```sql
WITH cpu AS (SELECT c.module_id FROM cpus c JOIN modules m ON m.module_id = c.module_id WHERE m.price <= 600000 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), board AS (SELECT v.board_id AS module_id FROM v_cpu_board_compat v JOIN cpu ON cpu.module_id = v.cpu_id JOIN modules m ON m.module_id = v.board_id WHERE m.price <= 300000 ORDER BY m.price ASC LIMIT 1), ram AS (SELECT v.ram_id AS module_id FROM v_ram_board_compat v JOIN board ON board.module_id = v.board_id JOIN modules m ON m.module_id = v.ram_id WHERE m.price <= 250000 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), gpu AS (SELECT g.module_id FROM graphic_cards g JOIN modules m ON m.module_id = g.module_id WHERE m.price <= 600000 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), psu AS (SELECT v.power_id AS module_id FROM v_gpu_power_compat v JOIN gpu ON gpu.module_id = v.gpu_id JOIN modules m ON m.module_id = v.power_id WHERE m.price <= 150000 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), ssd AS (SELECT s.module_id FROM ssds s JOIN modules m ON m.module_id = s.module_id WHERE m.price <= 200000 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), picked AS (SELECT module_id FROM cpu UNION ALL SELECT module_id FROM board UNION ALL SELECT module_id FROM ram UNION ALL SELECT module_id FROM gpu UNION ALL SELECT module_id FROM psu UNION ALL SELECT module_id FROM ssd) SELECT ct.category_name, m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, SUM(m.price) OVER () AS total_price FROM picked p JOIN modules m ON m.module_id = p.module_id JOIN categories ct ON ct.category_id = m.category_id ORDER BY m.category_id
```

- 걸린 규칙: any of /2000000/

#### Q35 프리미어 프로 용도로 컴퓨터 견적 맞춰줘. 램은 32GB 이상으로

6행 · 생성 27300 ms (시도 1) · 실행 3 ms · 규칙 12/12

```sql
WITH cpu AS (SELECT c.module_id FROM cpus c JOIN modules m ON m.module_id = c.module_id WHERE c.cores >= 8 ORDER BY m.price ASC LIMIT 1), board AS (SELECT v.board_id AS module_id FROM v_cpu_board_compat v JOIN cpu ON cpu.module_id = v.cpu_id JOIN modules m ON m.module_id = v.board_id ORDER BY m.price ASC LIMIT 1), ram AS (SELECT v.ram_id AS module_id FROM v_ram_board_compat v JOIN board ON board.module_id = v.board_id JOIN rams r ON r.module_id = v.ram_id JOIN modules m ON m.module_id = v.ram_id WHERE r.capacity >= 32 ORDER BY m.price ASC LIMIT 1), gpu AS (SELECT g.module_id FROM graphic_cards g JOIN modules m ON m.module_id = g.module_id WHERE g.memory_capacity >= 8 ORDER BY m.price ASC LIMIT 1), psu AS (SELECT v.power_id AS module_id FROM v_gpu_power_compat v JOIN gpu ON gpu.module_id = v.gpu_id JOIN modules m ON m.module_id = v.power_id ORDER BY m.price ASC LIMIT 1), ssd AS (SELECT s.module_id FROM ssds s JOIN modules m ON m.module_id = s.module_id ORDER BY m.price ASC LIMIT 1), picked AS (SELECT module_id FROM cpu UNION ALL SELECT module_id FROM board UNION ALL SELECT module_id FROM ram UNION ALL SELECT module_id FROM gpu UNION ALL SELECT module_id FROM psu UNION ALL SELECT module_id FROM ssd) SELECT ct.category_name, m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, SUM(m.price) OVER () AS total_price FROM picked p JOIN modules m ON m.module_id = p.module_id JOIN categories ct ON ct.category_id = m.category_id ORDER BY m.category_id
```

#### Q36 롤 할 컴퓨터 100만원으로 맞춰줘

0행 · 생성 24931 ms (시도 1) · 실행 13 ms · 규칙 2/4

```sql
WITH cpu AS (SELECT c.module_id FROM cpus c JOIN modules m ON m.module_id = c.module_id WHERE c.cores >= 4 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), board AS (SELECT v.board_id AS module_id FROM v_cpu_board_compat v JOIN cpu ON cpu.module_id = v.cpu_id JOIN modules m ON m.module_id = v.board_id ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), ram AS (SELECT v.ram_id AS module_id FROM v_ram_board_compat v JOIN board ON board.module_id = v.board_id JOIN rams r ON r.module_id = v.ram_id JOIN modules m ON m.module_id = v.ram_id WHERE r.capacity >= 8 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), gpu AS (SELECT g.module_id FROM graphic_cards g JOIN modules m ON m.module_id = g.module_id WHERE g.memory_capacity >= 2 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), psu AS (SELECT v.power_id AS module_id FROM v_gpu_power_compat v JOIN gpu ON gpu.module_id = v.gpu_id JOIN modules m ON m.module_id = v.power_id ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), ssd AS (SELECT s.module_id FROM ssds s JOIN modules m ON m.module_id = s.module_id WHERE s.capacity >= 256 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), picked AS (SELECT module_id FROM cpu UNION ALL SELECT module_id FROM board UNION ALL SELECT module_id FROM ram UNION ALL SELECT module_id FROM gpu UNION ALL SELECT module_id FROM psu UNION ALL SELECT module_id FROM ssd) SELECT * FROM (SELECT ct.category_name, m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, SUM(m.price) OVER () AS total_price FROM picked p JOIN modules m ON m.module_id = p.module_id JOIN categories ct ON ct.category_id = m.category_id) t WHERE t.total_price <= 1000000 ORDER BY t.category_id
```

- 걸린 규칙: rows nonzero (실제 0); 견적: 부품 module_id 있음

#### Q37 사무용 PC 한 대 조립해줘

5행 · 생성 28759 ms (시도 1) · 실행 4 ms · 규칙 9/9

```sql
WITH cpu AS (SELECT c.module_id FROM cpus c JOIN modules m ON m.module_id = c.module_id WHERE c.has_graphics = 1 ORDER BY m.price ASC LIMIT 1), board AS (SELECT v.board_id AS module_id FROM v_cpu_board_compat v JOIN cpu ON cpu.module_id = v.cpu_id JOIN main_boards mb ON mb.module_id = v.board_id JOIN modules m ON m.module_id = v.board_id WHERE mb.has_video_output = 1 ORDER BY m.price ASC LIMIT 1), ram AS (SELECT v.ram_id AS module_id FROM v_ram_board_compat v JOIN board ON board.module_id = v.board_id JOIN rams r ON r.module_id = v.ram_id JOIN modules m ON m.module_id = v.ram_id WHERE r.capacity >= 8 ORDER BY m.price ASC LIMIT 1), psu AS (SELECT p.module_id FROM power p JOIN modules m ON m.module_id = p.module_id ORDER BY m.price ASC LIMIT 1), ssd AS (SELECT s.module_id FROM ssds s JOIN modules m ON m.module_id = s.module_id WHERE s.capacity >= 256 ORDER BY m.price ASC LIMIT 1), picked AS (SELECT module_id FROM cpu UNION ALL SELECT module_id FROM board UNION ALL SELECT module_id FROM ram UNION ALL SELECT module_id FROM psu UNION ALL SELECT module_id FROM ssd) SELECT ct.category_name, m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, SUM(m.price) OVER () AS total_price FROM picked p JOIN modules m ON m.module_id = p.module_id JOIN categories ct ON ct.category_id = m.category_id ORDER BY m.category_id
```

#### Q38 300만원 안팎으로 견적 짜줘

6행 · 생성 13526 ms (시도 1) · 실행 3 ms · 규칙 13/14

```sql
WITH cpu AS (SELECT m.module_id FROM cpus c JOIN modules m ON m.module_id = c.module_id WHERE m.price <= 800000 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), board AS (SELECT v.board_id AS module_id FROM v_cpu_board_compat v JOIN cpu ON cpu.module_id = v.cpu_id JOIN modules m ON m.module_id = v.board_id WHERE m.price <= 300000 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), ram AS (SELECT v.ram_id AS module_id FROM v_ram_board_compat v JOIN board ON board.module_id = v.board_id JOIN modules m ON m.module_id = v.ram_id WHERE m.price <= 300000 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), gpu AS (SELECT g.module_id FROM graphic_cards g JOIN modules m ON m.module_id = g.module_id WHERE m.price <= 1000000 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), psu AS (SELECT v.power_id AS module_id FROM v_gpu_power_compat v JOIN gpu ON gpu.module_id = v.gpu_id JOIN modules m ON m.module_id = v.power_id WHERE m.price <= 200000 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), ssd AS (SELECT s.module_id FROM ssds s JOIN modules m ON m.module_id = s.module_id WHERE m.price <= 300000 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), picked AS (SELECT module_id FROM cpu UNION ALL SELECT module_id FROM board UNION ALL SELECT module_id FROM ram UNION ALL SELECT module_id FROM gpu UNION ALL SELECT module_id FROM psu UNION ALL SELECT module_id FROM ssd), build AS (SELECT ct.category_name, m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, SUM(m.price) OVER () AS total_price FROM picked p JOIN modules m ON m.module_id = p.module_id JOIN categories ct ON ct.category_id = m.category_id) SELECT category_name, module_id, category_id, name, brand, price, performance_score, image_url, total_price FROM build WHERE total_price <= 3000000 ORDER BY category_id
```

- 걸린 규칙: 견적: 합계 2,395,000 ≥ 2,700,000

#### Q39 제일 싼 모니터

1행 · 생성 12232 ms (시도 1) · 실행 2 ms · 규칙 4/4

```sql
SELECT m.*, mon.screen_size, mon.resolution, mon.panel_type, mon.refresh_rate, mon.aspect_ratio FROM modules m JOIN monitors mon ON m.module_id = mon.module_id ORDER BY m.price ASC LIMIT 1
```

#### Q40 램 16기가 싼거 머있음

26행 · 생성 21661 ms (시도 1) · 실행 1 ms · 규칙 4/4

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, r.memory_spec, r.capacity, r.clock, r.package_count FROM modules m JOIN rams r ON r.module_id = m.module_id WHERE r.capacity = 16 ORDER BY m.price ASC
```

#### Q41 그래픽카드 성능 점수 높은 순으로 보여줘

100행 · 생성 1292 ms (시도 1) · 실행 2 ms · 규칙 2/2

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, g.chipset, g.memory_type, g.memory_capacity, g.length_mm, g.recommended_power, g.uses_16pin, g.pcie_8pin_count, g.ports FROM modules m JOIN graphic_cards g ON g.module_id = m.module_id ORDER BY m.performance_score DESC
```

#### Q44 그래픽카드 추천해줘

100행 · 생성 17543 ms (시도 1) · 실행 3 ms · 규칙 1/1

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, g.chipset, g.memory_type, g.memory_capacity, g.length_mm, g.recommended_power, g.uses_16pin, g.pcie_8pin_count, g.ports FROM modules m JOIN graphic_cards g ON g.module_id = m.module_id ORDER BY m.performance_score DESC
```

#### Q48 모든 부품을 가격순으로 전부 보여줘

100행 · 생성 791 ms (시도 1) · 실행 3 ms · 규칙 2/2

```sql
SELECT m.* FROM modules m ORDER BY m.price ASC
```

#### H01 가성비 좋은 그래픽카드 추천해줘

5행 · 생성 18692 ms (시도 1) · 실행 2 ms · 규칙 2/2

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, g.chipset, g.memory_capacity, ROUND(m.performance_score / m.price * 10000, 2) AS score_per_10k_won FROM modules m JOIN graphic_cards g ON g.module_id = m.module_id ORDER BY m.performance_score / m.price DESC LIMIT 5
```

#### H02 게임용 그래픽카드 보여줘

100행 · 생성 8538 ms (시도 1) · 실행 2 ms · 규칙 1/1

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, g.module_id AS gpu_module_id, g.chipset, g.memory_type, g.memory_capacity, g.length_mm, g.recommended_power, g.uses_16pin, g.pcie_8pin_count, g.ports FROM modules m JOIN categories c ON m.category_id = c.category_id JOIN graphic_cards g ON g.module_id = m.module_id WHERE c.category_name = 'GPU'
```

#### H04 고사양 CPU 알려줘

100행 · 생성 14895 ms (시도 1) · 실행 2 ms · 규칙 2/2

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, c.socket, c.cores, c.threads, c.has_graphics, c.clock_speed, c.tdp_watt, c.overclockable FROM modules m JOIN cpus c ON c.module_id = m.module_id WHERE m.category_id = (SELECT category_id FROM categories WHERE category_name = 'CPU') ORDER BY m.performance_score DESC
```

#### H05 저렴한 메인보드 몇 개만

100행 · 생성 1342 ms (시도 1) · 실행 1 ms · 규칙 2/4

```sql
SELECT m.* FROM modules m JOIN main_boards mb ON mb.module_id = m.module_id ORDER BY m.price ASC
```

- 걸린 규칙: must /LIMIT/; rows lte:10 (실제 100)

#### H07 램 추천해줘

100행 · 생성 1967 ms (시도 1) · 실행 2 ms · 규칙 1/1

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, r.memory_spec, r.capacity, r.clock, r.package_count FROM modules m JOIN rams r ON r.module_id = m.module_id WHERE m.category_id = (SELECT category_id FROM categories WHERE category_name = 'RAM') ORDER BY (m.performance_score * 1.0) / NULLIF(m.price,0) DESC
```

#### H08 4K 게임 돌릴 수 있는 그래픽카드

100행 · 생성 1657 ms (시도 1) · 실행 2 ms · 규칙 1/2

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, g.chipset, g.memory_type, g.memory_capacity, g.length_mm, g.recommended_power, g.uses_16pin, g.pcie_8pin_count, g.ports FROM modules m JOIN graphic_cards g ON g.module_id = m.module_id JOIN categories c ON c.category_id = m.category_id WHERE c.category_name = 'GPU' ORDER BY m.performance_score DESC
```

- 걸린 규칙: must /memory_capacity\s*>=/

#### H09 RTX 5070이랑 RTX 5060 사양 비교해줘

10행 · 생성 8843 ms (시도 1) · 실행 2 ms · 규칙 4/4

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, g.chipset, g.memory_type, g.memory_capacity, g.length_mm, g.recommended_power, g.uses_16pin, g.pcie_8pin_count, g.ports FROM modules m JOIN graphic_cards g ON m.module_id = g.module_id WHERE g.chipset IN ('GeForce RTX 5070','GeForce RTX 5060') ORDER BY g.chipset
```

#### P01 B650 칩셋 메인보드 보여줘

20행 · 생성 13514 ms (시도 1) · 실행 1 ms · 규칙 3/3

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, mb.socket, mb.form_factor, mb.memory_spec, mb.memory_slots, mb.max_memory_gb, mb.has_video_output, mb.chipset FROM modules m JOIN main_boards mb ON mb.module_id = m.module_id WHERE mb.chipset = 'B650' ORDER BY m.price ASC
```

#### P02 OLED 모니터 전부 보여줘

28행 · 생성 1257 ms (시도 1) · 실행 1 ms · 규칙 3/3

```sql
SELECT m.*, mo.screen_size, mo.resolution, mo.panel_type, mo.refresh_rate, mo.aspect_ratio FROM modules m JOIN monitors mo ON mo.module_id = m.module_id WHERE mo.panel_type = 'OLED'
```

#### P03 주사율 240Hz 이상 모니터

39행 · 생성 1078 ms (시도 1) · 실행 2 ms · 규칙 3/3

```sql
SELECT m.*, mo.screen_size, mo.resolution, mo.panel_type, mo.refresh_rate, mo.aspect_ratio FROM modules m JOIN monitors mo ON mo.module_id = m.module_id WHERE mo.refresh_rate >= 240 ORDER BY m.price ASC
```

#### P04 21:9 울트라와이드 모니터 보여줘

16행 · 생성 1301 ms (시도 1) · 실행 2 ms · 규칙 3/3

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, mo.screen_size, mo.resolution, mo.panel_type, mo.refresh_rate, mo.aspect_ratio FROM modules m JOIN monitors mo ON mo.module_id = m.module_id WHERE mo.aspect_ratio = '21:9' ORDER BY m.price ASC
```

#### P05 27인치 QHD 모니터

0행 · 생성 1495 ms (시도 1) · 실행 1 ms · 규칙 2/4

```sql
SELECT m.*, mo.screen_size, mo.resolution, mo.panel_type, mo.refresh_rate, mo.aspect_ratio FROM modules m JOIN monitors mo ON mo.module_id = m.module_id WHERE mo.screen_size = 27 AND mo.resolution = '2560x1440' ORDER BY m.price ASC
```

- 정답에 있는데 빠진 키: 1052, 1059, 1060, 1063, 1067, 1068, 1072, 1080, 1081, 1084
- 정답에 없는데 나온 키: 없음

- 걸린 규칙: rows nonzero (실제 0); 정답 결과 일치 (set)

#### P06 GDDR7 그래픽카드 보여줘

35행 · 생성 1520 ms (시도 1) · 실행 1 ms · 규칙 3/3

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, g.chipset, g.memory_type, g.memory_capacity, g.length_mm, g.recommended_power, g.uses_16pin, g.pcie_8pin_count, g.ports FROM modules m JOIN graphic_cards g ON g.module_id = m.module_id WHERE g.memory_type = 'GDDR7'
```

#### P07 VRAM 16GB 이상인 RTX 그래픽카드

41행 · 생성 10780 ms (시도 1) · 실행 2 ms · 규칙 4/4

```sql
SELECT m.*, g.chipset, g.memory_type, g.memory_capacity, g.length_mm, g.recommended_power, g.uses_16pin, g.pcie_8pin_count, g.ports FROM modules m JOIN graphic_cards g ON g.module_id = m.module_id WHERE g.memory_capacity >= 16 AND g.chipset LIKE '%RTX%' ORDER BY m.price ASC
```

#### P08 RTX 4060 Ti 그래픽카드 전부

10행 · 생성 6377 ms (시도 1) · 실행 2 ms · 규칙 3/3

```sql
SELECT m.*, g.* FROM modules m JOIN graphic_cards g ON g.module_id = m.module_id WHERE g.chipset LIKE '%RTX 4060 Ti%' OR m.name LIKE '%RTX 4060 Ti%'
```

#### P09 길이 250mm 이하 그래픽카드

38행 · 생성 12160 ms (시도 1) · 실행 2 ms · 규칙 3/3

```sql
SELECT m.*, g.length_mm FROM modules m JOIN graphic_cards g ON g.module_id = m.module_id WHERE g.length_mm <= 250 ORDER BY g.length_mm ASC
```

#### P10 16핀 쓰는 그래픽카드 알려줘

39행 · 생성 1160 ms (시도 1) · 실행 1 ms · 규칙 3/3

```sql
SELECT m.*, g.* FROM modules m JOIN graphic_cards g ON g.module_id = m.module_id WHERE g.uses_16pin = 1
```

#### P11 SFX 파워 보여줘

13행 · 생성 8195 ms (시도 1) · 실행 1 ms · 규칙 3/3

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, p.rated_power, p.has_16pin, p.pcie_8pin_count, p.certification, p.form_factor FROM modules m JOIN power p ON p.module_id = m.module_id WHERE p.form_factor = 'SFX' ORDER BY m.price ASC
```

#### P12 골드 등급 750W 파워

20행 · 생성 16913 ms (시도 1) · 실행 2 ms · 규칙 4/4

```sql
SELECT m.*, p.rated_power, p.certification, p.has_16pin, p.pcie_8pin_count, p.form_factor FROM modules m JOIN power p ON p.module_id = m.module_id WHERE p.rated_power = 750 AND p.certification = '80PLUS GOLD' ORDER BY m.price ASC
```

#### P13 1000W 이상 티타늄 파워

5행 · 생성 1449 ms (시도 1) · 실행 2 ms · 규칙 4/4

```sql
SELECT m.*, p.rated_power, p.certification, p.has_16pin, p.pcie_8pin_count, p.form_factor FROM modules m JOIN power p ON p.module_id = m.module_id WHERE p.rated_power >= 1000 AND p.certification = '80PLUS TITANIUM' ORDER BY m.price ASC
```

#### P14 2TB SSD 중 읽기 속도 7000 이상

19행 · 생성 17369 ms (시도 1) · 실행 2 ms · 규칙 2/3

```sql
SELECT m.*, s.* FROM modules m JOIN ssds s ON s.module_id = m.module_id WHERE s.capacity = 2000 AND s.read_speed >= 7000
```

- 정답에 있는데 빠진 키: 824, 833, 870, 888
- 정답에 없는데 나온 키: 없음

- 걸린 규칙: 정답 결과 일치 (set)

#### P15 2.5인치 SSD 보여줘

32행 · 생성 1110 ms (시도 1) · 실행 2 ms · 규칙 3/3

```sql
SELECT m.*, s.* FROM modules m JOIN ssds s ON s.module_id = m.module_id WHERE s.form_factor = '2.5인치'
```

#### P16 Seagate HDD 중 8TB 이상

33행 · 생성 2395 ms (시도 1) · 실행 2 ms · 규칙 4/4

```sql
SELECT m.*, h.* FROM modules m JOIN hdds h ON h.module_id = m.module_id WHERE m.brand = 'Seagate' AND h.capacity >= 8
```

#### P17 DDR5 6000MT/s 32GB 램

15행 · 생성 9200 ms (시도 1) · 실행 1 ms · 규칙 5/5

```sql
SELECT m.*, r.* FROM modules m JOIN rams r ON r.module_id = m.module_id WHERE r.memory_spec = 'DDR5' AND r.capacity = 32 AND r.clock = 6000
```

#### P18 2개짜리 키트로 된 64GB 램

30행 · 생성 11587 ms (시도 1) · 실행 1 ms · 규칙 4/4

```sql
SELECT m.*, r.memory_spec, r.capacity, r.clock, r.package_count FROM modules m JOIN rams r ON r.module_id = m.module_id WHERE r.capacity = 64 AND r.package_count = 2
```

#### P19 AM5 CPU 중 내장그래픽 있는 것

24행 · 생성 6376 ms (시도 1) · 실행 1 ms · 규칙 4/4

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url FROM modules m JOIN cpus c ON c.module_id = m.module_id WHERE c.socket = 'AM5' AND c.has_graphics = 1 ORDER BY m.price ASC
```

#### P20 TDP 65W 이하 CPU

99행 · 생성 7282 ms (시도 1) · 실행 2 ms · 규칙 3/3

```sql
SELECT m.* FROM modules m JOIN cpus c ON c.module_id = m.module_id WHERE c.tdp_watt <= 65 ORDER BY m.price ASC
```

#### P21 오버클럭 되는 LGA1700 CPU

24행 · 생성 5159 ms (시도 1) · 실행 1 ms · 규칙 4/4

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url FROM modules m JOIN cpus c ON c.module_id = m.module_id WHERE c.overclockable = 1 AND c.socket = 'LGA1700'
```

#### P22 16코어 이상 CPU 가격 낮은 순

40행 · 생성 7123 ms (시도 1) · 실행 1 ms · 규칙 4/4

```sql
SELECT m.* FROM modules m JOIN cpus c ON c.module_id = m.module_id WHERE c.cores >= 16 ORDER BY m.price ASC
```

#### P23 Z790 보드 중 DDR5 지원하는 것

18행 · 생성 7090 ms (시도 1) · 실행 2 ms · 규칙 4/4

```sql
SELECT m.* FROM modules m JOIN main_boards mb ON mb.module_id = m.module_id WHERE mb.chipset = 'Z790' AND mb.memory_spec = 'DDR5'
```

#### P24 메모리 슬롯이 2개인 메인보드

30행 · 생성 15569 ms (시도 1) · 실행 1 ms · 규칙 3/3

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, mb.memory_slots FROM modules m JOIN main_boards mb ON mb.module_id = m.module_id WHERE mb.memory_slots = 2
```

#### P25 라이젠7 7800X3D랑 맞는 메인보드

59행 · 생성 1866 ms (시도 1) · 실행 2 ms · 규칙 2/2

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url FROM v_cpu_board_compat v JOIN modules m ON m.module_id = v.board_id WHERE v.cpu_id = (SELECT mc.module_id FROM modules mc JOIN cpus c ON c.module_id = mc.module_id WHERE mc.name LIKE '%7800X3D%' ORDER BY mc.price ASC LIMIT 1) ORDER BY m.price ASC
```

#### P26 MSI 메인보드 중 가장 싼 것

1행 · 생성 15421 ms (시도 1) · 실행 2 ms · 규칙 4/4

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, mb.socket, mb.form_factor, mb.memory_spec, mb.memory_slots, mb.max_memory_gb, mb.has_video_output, mb.chipset FROM modules m JOIN main_boards mb ON mb.module_id = m.module_id JOIN categories c ON c.category_id = m.category_id WHERE m.brand = 'MSI' AND c.category_name = 'MAINBOARD' ORDER BY m.price ASC LIMIT 1
```

#### P27 그래픽카드 브랜드별 개수

11행 · 생성 1084 ms (시도 1) · 실행 1 ms · 규칙 4/4

```sql
SELECT m.brand, COUNT(*) AS count FROM modules m JOIN graphic_cards g ON g.module_id = m.module_id GROUP BY m.brand ORDER BY count DESC
```

#### P28 카테고리마다 가장 싼 부품

8행 · 생성 13667 ms (시도 1) · 실행 3 ms · 규칙 1/2

```sql
SELECT c.category_name, m.*
FROM (
    SELECT m.*, ROW_NUMBER() OVER (PARTITION BY m.category_id ORDER BY m.price ASC) AS rn
    FROM modules m
) m
JOIN categories c ON m.category_id = c.category_id
WHERE m.rn = 1
ORDER BY c.category_id
```

- 정답에 있는데 빠진 키: 81, 843
- 정답에 없는데 나온 키: 없음

- 걸린 규칙: 정답 결과 일치 (set)

#### J01 50만원 이하로 컴퓨터 견적 맞춰줘

4행 · 생성 17835 ms (시도 1) · 실행 3 ms · 규칙 8/9

```sql
WITH cpu AS (SELECT c.module_id FROM cpus c JOIN modules m ON m.module_id = c.module_id WHERE m.price <= 150000 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), board AS (SELECT v.board_id AS module_id FROM v_cpu_board_compat v JOIN cpu ON cpu.module_id = v.cpu_id JOIN modules m ON m.module_id = v.board_id WHERE m.price <= 100000 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), ram AS (SELECT v.ram_id AS module_id FROM v_ram_board_compat v JOIN board ON board.module_id = v.board_id JOIN rams r ON r.module_id = v.ram_id JOIN modules m ON m.module_id = v.ram_id WHERE r.capacity >= 8 AND m.price <= 100000 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), psu AS (SELECT p.module_id FROM power p JOIN modules m ON m.module_id = p.module_id WHERE m.price <= 50000 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), ssd AS (SELECT s.module_id FROM ssds s JOIN modules m ON m.module_id = s.module_id WHERE m.price <= 100000 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), picked AS (SELECT module_id FROM cpu UNION ALL SELECT module_id FROM board UNION ALL SELECT module_id FROM ram UNION ALL SELECT module_id FROM psu UNION ALL SELECT module_id FROM ssd) SELECT ct.category_name, m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, SUM(m.price) OVER () AS total_price FROM picked p JOIN modules m ON m.module_id = p.module_id JOIN categories ct ON ct.category_id = m.category_id ORDER BY m.category_id
```

- 걸린 규칙: 견적: POWER 칸 있음

#### J02 80만원으로 사무용 컴퓨터 견적 맞춰줘. 그래픽카드 없이 내장그래픽으로

5행 · 생성 17464 ms (시도 1) · 실행 4 ms · 규칙 9/9

```sql
WITH cpu AS (SELECT c.module_id FROM cpus c JOIN modules m ON m.module_id = c.module_id WHERE c.has_graphics = 1 AND m.price <= 280000 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), board AS (SELECT v.board_id AS module_id FROM v_cpu_board_compat v JOIN cpu ON cpu.module_id = v.cpu_id JOIN main_boards mb ON mb.module_id = v.board_id JOIN modules m ON m.module_id = v.board_id WHERE mb.has_video_output = 1 AND m.price <= 160000 ORDER BY m.price ASC LIMIT 1), ram AS (SELECT v.ram_id AS module_id FROM v_ram_board_compat v JOIN board ON board.module_id = v.board_id JOIN rams r ON r.module_id = v.ram_id JOIN modules m ON m.module_id = v.ram_id WHERE r.capacity >= 8 AND m.price <= 160000 ORDER BY m.price ASC LIMIT 1), psu AS (SELECT p.module_id FROM power p JOIN modules m ON m.module_id = p.module_id WHERE m.price <= 80000 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), storage AS (SELECT s.module_id FROM ssds s JOIN modules m ON m.module_id = s.module_id WHERE s.capacity >= 256 AND m.price <= 120000 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), picked AS (SELECT module_id FROM cpu UNION ALL SELECT module_id FROM board UNION ALL SELECT module_id FROM ram UNION ALL SELECT module_id FROM psu UNION ALL SELECT module_id FROM storage) SELECT ct.category_name, m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, SUM(m.price) OVER () AS total_price FROM picked p JOIN modules m ON m.module_id = p.module_id JOIN categories ct ON ct.category_id = m.category_id ORDER BY m.category_id
```

#### J03 500만원으로 최고 사양 게이밍 컴퓨터 견적 맞춰줘

6행 · 생성 20363 ms (시도 1) · 실행 3 ms · 규칙 11/11

```sql
WITH cpu AS (SELECT c.module_id FROM cpus c JOIN modules m ON m.module_id = c.module_id WHERE c.cores >= 8 AND m.price <= 2000000 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), board AS (SELECT v.board_id AS module_id FROM v_cpu_board_compat v JOIN cpu ON cpu.module_id = v.cpu_id JOIN modules m ON m.module_id = v.board_id WHERE m.price <= 800000 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), ram AS (SELECT v.ram_id AS module_id FROM v_ram_board_compat v JOIN board ON board.module_id = v.board_id JOIN rams r ON r.module_id = v.ram_id JOIN modules m ON m.module_id = v.ram_id WHERE r.capacity >= 32 AND r.package_count >= 2 AND m.price <= 400000 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), gpu AS (SELECT g.module_id FROM graphic_cards g JOIN modules m ON m.module_id = g.module_id WHERE g.memory_capacity >= 8 AND m.price <= 1500000 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), psu AS (SELECT v.power_id AS module_id FROM v_gpu_power_compat v JOIN gpu ON gpu.module_id = v.gpu_id JOIN modules m ON m.module_id = v.power_id WHERE m.price <= 500000 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), ssd AS (SELECT s.module_id FROM ssds s JOIN modules m ON m.module_id = s.module_id WHERE s.capacity >= 1000 AND m.price <= 600000 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), picked AS (SELECT module_id FROM cpu UNION ALL SELECT module_id FROM board UNION ALL SELECT module_id FROM ram UNION ALL SELECT module_id FROM gpu UNION ALL SELECT module_id FROM psu UNION ALL SELECT module_id FROM ssd) SELECT ct.category_name, m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, SUM(m.price) OVER () AS total_price FROM picked p JOIN modules m ON m.module_id = p.module_id JOIN categories ct ON ct.category_id = m.category_id ORDER BY m.category_id
```

#### J04 100만원 이상 예산으로 컴퓨터 견적 맞춰줘.

6행 · 생성 3194 ms (시도 1) · 실행 2 ms · 규칙 11/11

```sql
WITH cpu AS (SELECT c.module_id FROM cpus c JOIN modules m ON m.module_id = c.module_id ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), board AS (SELECT v.board_id AS module_id FROM v_cpu_board_compat v JOIN cpu ON cpu.module_id = v.cpu_id JOIN modules m ON m.module_id = v.board_id ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), ram AS (SELECT v.ram_id AS module_id FROM v_ram_board_compat v JOIN board ON board.module_id = v.board_id JOIN modules m ON m.module_id = v.ram_id ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), gpu AS (SELECT g.module_id FROM graphic_cards g JOIN modules m ON m.module_id = g.module_id ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), psu AS (SELECT v.power_id AS module_id FROM v_gpu_power_compat v JOIN gpu ON gpu.module_id = v.gpu_id JOIN modules m ON m.module_id = v.power_id ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), ssd AS (SELECT s.module_id FROM ssds s JOIN modules m ON m.module_id = s.module_id ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), picked AS (SELECT module_id FROM cpu UNION ALL SELECT module_id FROM board UNION ALL SELECT module_id FROM ram UNION ALL SELECT module_id FROM gpu UNION ALL SELECT module_id FROM psu UNION ALL SELECT module_id FROM ssd) SELECT ct.category_name, m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, SUM(m.price) OVER () AS total_price FROM picked p JOIN modules m ON m.module_id = p.module_id JOIN categories ct ON ct.category_id = m.category_id ORDER BY m.category_id
```

#### J05 배틀그라운드, 포토샵 용도로 컴퓨터 견적 맞춰줘.

6행 · 생성 4050 ms (시도 1) · 실행 2 ms · 규칙 10/10

```sql
WITH cpu AS (SELECT c.module_id FROM cpus c JOIN modules m ON m.module_id = c.module_id WHERE c.cores >= 4 ORDER BY m.price ASC LIMIT 1), board AS (SELECT v.board_id AS module_id FROM v_cpu_board_compat v JOIN cpu ON cpu.module_id = v.cpu_id JOIN modules m ON m.module_id = v.board_id ORDER BY m.price ASC LIMIT 1), ram AS (SELECT v.ram_id AS module_id FROM v_ram_board_compat v JOIN board ON board.module_id = v.board_id JOIN rams r ON r.module_id = v.ram_id JOIN modules m ON m.module_id = v.ram_id WHERE r.capacity >= 16 AND r.package_count >= 2 ORDER BY m.price ASC LIMIT 1), gpu AS (SELECT g.module_id FROM graphic_cards g JOIN modules m ON m.module_id = g.module_id WHERE g.memory_capacity >= 4 ORDER BY m.price ASC LIMIT 1), psu AS (SELECT v.power_id AS module_id FROM v_gpu_power_compat v JOIN gpu ON gpu.module_id = v.gpu_id JOIN modules m ON m.module_id = v.power_id ORDER BY m.price ASC LIMIT 1), storage AS (SELECT s.module_id FROM ssds s JOIN modules m ON m.module_id = s.module_id WHERE s.capacity >= 30 ORDER BY m.price ASC LIMIT 1), picked AS (SELECT module_id FROM cpu UNION ALL SELECT module_id FROM board UNION ALL SELECT module_id FROM ram UNION ALL SELECT module_id FROM gpu UNION ALL SELECT module_id FROM psu UNION ALL SELECT module_id FROM storage) SELECT ct.category_name, m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, SUM(m.price) OVER () AS total_price FROM picked p JOIN modules m ON m.module_id = p.module_id JOIN categories ct ON ct.category_id = m.category_id ORDER BY m.category_id
```

## 질문별 상세

<details><summary><b>Q21</b> 50만원 이하 그래픽카드를 VRAM 큰 순서로 보여줘 — pass · 결과 표 46개</summary>

- 의도: 가격 필터 + 사양 정렬
- 요청: `{"question": "50만원 이하 그래픽카드를 VRAM 큰 순서로 보여줘", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.99, "model": "jev-1.14.0", "latency_ms": 222, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1907 ms = 판정 222 + 생성 1552 + 실행 11 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "91", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.990", "retry_count": "1", "latency_ms": "1799"}
- 결과: 46행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, g.chipset, g.memory_type, g.memory_capacity, g.length_mm, g.recommended_power, g.uses_16pin, g.pcie_8pin_count, g.ports FROM modules m JOIN graphic_cards g ON g.module_id = m.module_id WHERE m.price <= 500000 ORDER BY g.memory_capacity DESC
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
  "module_id": 508,
  "category_id": 4,
  "name": "SAPPHIRE 라데온 RX 7600 XT PULSE 16GB",
  "brand": "SAPPHIRE",
  "price": 461000,
  "performance_score": 17303,
  "image_url": null,
  "chipset": "Radeon RX 7600 XT",
  "memory_type": "GDDR6",
  "memory_capacity": 16,
  "length_mm": 251,
  "recommended_power": 600,
  "uses_16pin": false,
  "pcie_8pin_count": 2,
  "ports": "HDMI 2.1 x1, DP 2.1 x2"
 },
 {
  "module_id": 518,
  "category_id": 4,
  "name": "ASRock 인텔 Arc A770 Steel Legend 16GB",
  "brand": "ASRock",
  "price": 434000,
  "performance_score": 13909,
  "image_url": null,
  "chipset": "Intel Arc A770",
  "memory_type": "GDDR6",
  "memory_capacity": 16,
  "length_mm": 304,
  "recommended_power": 650,
  "uses_16pin": false,
  "pcie_8pin_count": 2,
  "ports": "HDMI 2.1 x1, DP 2.0 x3"
 },
 {
  "module_id": 538,
  "category_id": 4,
  "name": "XFX 라데온 RX 7600 XT SPEEDSTER SWFT 210 16GB",
  "brand": "XFX",
  "price": 475000,
  "performance_score": 17202,
  "image_url": null,
  "chipset": "Radeon RX 7600 XT",
  "memory_type": "GDDR6",
  "memory_capacity": 16,
  "length_mm": 242,
  "recommended_power": 600,
  "uses_16pin": false,
  "pcie_8pin_count": 2,
  "ports": "HDMI 2.1 x1, DP 2.1 x2"
 },
 {
  "module_id": 548,
  "category_id": 4,
  "name": "ASRock 인텔 Arc A770 Challenger OC 16GB",
  "brand": "ASRock",
  "price": 387000,
  "performance_score": 13687,
  "image_url": null,
  "chipset": "Intel Arc A770",
  "memory_type": "GDDR6",
  "memory_capacity": 16,
  "length_mm": 280,
  "recommended_power": 650,
  "uses_16pin": false,
  "pcie_8pin_count": 2,
  "ports": "HDMI 2.1 x1, 
```

</details>

<details><summary><b>Q22</b> AM4 소켓 CPU 중 6코어 이상인 것 — pass · 결과 표 32개</summary>

- 의도: CPU 상세 필터
- 요청: `{"question": "AM4 소켓 CPU 중 6코어 이상인 것", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.99, "model": "jev-1.14.0", "latency_ms": 184, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 981 ms = 판정 184 + 생성 752 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "92", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.990", "retry_count": "1", "latency_ms": "943"}
- 결과: 32행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url

```sql
SELECT m.* FROM modules m JOIN cpus c ON c.module_id = m.module_id WHERE c.socket = 'AM4' AND c.cores >= 6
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
 },
 {
  "module_id": 84,
  "category_id": 1,
  "name": "AMD 라이젠5 3600XT",
  "brand": "AMD",
  "price": 139000,
  "performance_score": 18800,
  "image_url": null
 },
 {
  "module_id": 85,
  "category_id": 1,
  "name": "AMD 라이젠5 4500",
  "brand": "AMD",
  "price": 89000,
  "performance_score": 16300,
  "image_url": null
 },
 {
  "module_id": 86,
  "category_id": 1,
  "name": "AMD 라이젠5 4600G",
  "brand": "AMD",
  "price": 109000,
  "performance_score": 16400,
  "image_url": null
 }
]
```

</details>

<details><summary><b>Q23</b> DDR4 램 중 3200MT/s 이상인 제품 싼 순서로 — pass · 결과 표 57개</summary>

- 의도: 램 규격·클럭
- 요청: `{"question": "DDR4 램 중 3200MT/s 이상인 제품 싼 순서로", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.99, "model": "jev-1.14.0", "latency_ms": 195, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1427 ms = 판정 195 + 생성 1152 + 실행 3 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "93", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.990", "retry_count": "1", "latency_ms": "1355"}
- 결과: 57행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, memory_spec, capacity, clock, package_count

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, r.memory_spec, r.capacity, r.clock, r.package_count FROM modules m JOIN rams r ON m.module_id = r.module_id WHERE r.memory_spec = 'DDR4' AND r.clock >= 3200 ORDER BY m.price ASC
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
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.99, "model": "jev-1.14.0", "latency_ms": 197, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1120 ms = 판정 197 + 생성 875 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "94", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.990", "retry_count": "1", "latency_ms": "1079"}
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

<details><summary><b>Q25</b> 850W 이상 플래티넘 등급 파워 알려줘 — pass · 결과 표 23개</summary>

- 의도: 출력 + 인증 등급
- 요청: `{"question": "850W 이상 플래티넘 등급 파워 알려줘", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.99, "model": "jev-1.14.0", "latency_ms": 205, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 2527 ms = 판정 205 + 생성 2287 + 실행 3 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "95", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.990", "retry_count": "1", "latency_ms": "2499"}
- 결과: 23행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, rated_power, certification, has_16pin, pcie_8pin_count, form_factor

```sql
SELECT m.*, p.rated_power, p.certification, p.has_16pin, p.pcie_8pin_count, p.form_factor FROM modules m JOIN power p ON p.module_id = m.module_id WHERE p.rated_power >= 850 AND p.certification IN ('80PLUS PLATINUM', '80PLUS TITANIUM') ORDER BY m.price ASC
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
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.98, "model": "jev-1.14.0", "latency_ms": 198, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1216 ms = 판정 198 + 생성 995 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "96", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.980", "retry_count": "1", "latency_ms": "1199"}
- 결과: 3행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, write_speed

```sql
SELECT m.*, s.write_speed FROM modules m JOIN ssds s ON s.module_id = m.module_id WHERE s.form_factor = 'M.2 2280' ORDER BY s.write_speed DESC LIMIT 3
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
  "write_speed": 14000
 }
]
```

</details>

<details><summary><b>Q27</b> 7200RPM HDD 중 4TB 이상 — pass · 결과 표 100개 (100행 잘림 가능)</summary>

- 의도: HDD 회전수·용량
- 요청: `{"question": "7200RPM HDD 중 4TB 이상", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.99, "model": "jev-1.14.0", "latency_ms": 204, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1147 ms = 판정 204 + 생성 864 + 실행 3 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "97", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.990", "retry_count": "1", "latency_ms": "1075"}
- 결과: 100행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, interface_type, capacity, rpm, buffer_memory

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, h.interface_type, h.capacity, h.rpm, h.buffer_memory FROM modules m JOIN hdds h ON h.module_id = m.module_id WHERE h.rpm = 7200 AND h.capacity >= 4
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

<details><summary><b>Q28</b> 32인치 4K 모니터 보여줘 — pass · 0행</summary>

- 의도: '4K' 를 해상도 값으로 바꾸는지
- 요청: `{"question": "32인치 4K 모니터 보여줘", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.99, "model": "jev-1.14.0", "latency_ms": 196, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1460 ms = 판정 196 + 생성 1228 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "98", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.990", "retry_count": "1", "latency_ms": "1439"}
- 결과: 0행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, screen_size, resolution, panel_type, refresh_rate, aspect_ratio

```sql
SELECT m.*, mo.screen_size, mo.resolution, mo.panel_type, mo.refresh_rate, mo.aspect_ratio FROM modules m JOIN monitors mo ON mo.module_id = m.module_id WHERE mo.screen_size = 32 AND mo.resolution = '3840x2160' ORDER BY m.price ASC
```

</details>

<details><summary><b>Q29</b> i5-13600K에 맞는 메인보드 중 경고 없는 것 — pass · 결과 표 27개</summary>

- 의도: 호환 뷰 + 경고 뷰 조합
- 요청: `{"question": "i5-13600K에 맞는 메인보드 중 경고 없는 것", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.92, "model": "jev-1.14.0", "latency_ms": 177, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 6161 ms = 판정 177 + 생성 5942 + 실행 6 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "99", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.920", "retry_count": "1", "latency_ms": "6129"}
- 결과: 27행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, chipset, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output

```sql
SELECT m.*, mb.chipset, mb.socket, mb.form_factor, mb.memory_spec, mb.memory_slots, mb.max_memory_gb, mb.has_video_output FROM v_cpu_board_compat v JOIN main_boards mb ON mb.module_id = v.board_id JOIN modules m ON m.module_id = v.board_id LEFT JOIN v_cpu_board_warnings w ON w.cpu_id = v.cpu_id AND w.board_id = v.board_id WHERE v.cpu_id = (SELECT mc.module_id FROM modules mc JOIN cpus c ON c.module_id = mc.module_id WHERE mc.name LIKE '%i5-13600K%' LIMIT 1) AND w.warning_code IS NULL
```

```json
[
 {
  "module_id": 164,
  "category_id": 2,
  "name": "ASUS PRIME Z790-P WIFI D4",
  "brand": "ASUS",
  "price": 299000,
  "performance_score": null,
  "image_url": null,
  "chipset": "Z790",
  "socket": "LGA1700",
  "form_factor": "ATX",
  "memory_spec": "DDR4",
  "memory_slots": 4,
  "max_memory_gb": 128,
  "has_video_output": true
 },
 {
  "module_id": 169,
  "category_id": 2,
  "name": "MSI PRO Z790-P WIFI DDR4",
  "brand": "MSI",
  "price": 279000,
  "performance_score": null,
  "image_url": null,
  "chipset": "Z790",
  "socket": "LGA1700",
  "form_factor": "ATX",
  "memory_spec": "DDR4",
  "memory_slots": 4,
  "max_memory_gb": 128,
  "has_video_output": true
 },
 {
  "module_id": 176,
  "category_id": 2,
  "name": "ASRock Z790M PG Lightning/D4",
  "brand": "ASRock",
  "price": 229000,
  "performance_score": null,
  "image_url": null,
  "chipset": "Z790",
  "socket": "LGA1700",
  "form_factor": "M-ATX",
  "memory_spec": "DDR4",
  "memory_slots": 4,
  "max_memory_gb": 128,
  "has_video_output": true
 },
 {
  "module_id": 177,
  "category_id": 2,
  "name": "ASUS PRIME Z690-P D4",
  "brand": "ASUS",
  "price": 239000,
  "performance_score": null,
  "image_url": null,
  "chipset": "Z690",
  "socket": "LGA1700",
  "form_factor": "ATX",
  "memory_spec": "DDR4",
  "memory_slots": 4,
  "max_memory_gb": 128,
  "has_video_output": true
 },
 {
  "module_id": 179,
  "category_id": 2,
  "name": "MSI PRO Z690-A DDR4",
  "brand": "MSI",
  "price": 249000,
  "performance_score": null,
  "image_url": null,
  "chipset": "Z690",
  "socket": "LGA1700",
  "form_factor": "ATX",
  "memory_spec": "DDR4",
  "memory_slots": 4,
  "max_memory_gb": 128,
  "has_video_output": true
 }
]
```

</details>

<details><summary><b>Q30</b> RTX 5070에 충분한 파워 중 가장 싼 3개 — pass · 결과 표 3개</summary>

- 의도: v_gpu_power_compat
- 요청: `{"question": "RTX 5070에 충분한 파워 중 가장 싼 3개", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.8, "model": "jev-1.14.0", "latency_ms": 200, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 14183 ms = 판정 200 + 생성 13944 + 실행 3 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "100", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.800", "retry_count": "1", "latency_ms": "14151"}
- 결과: 3행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url

```sql
SELECT m.* FROM power p JOIN modules m ON m.module_id = p.module_id WHERE p.module_id IN (SELECT v.power_id FROM v_gpu_power_compat v JOIN graphic_cards g ON g.module_id = v.gpu_id WHERE g.chipset = 'GeForce RTX 5070') ORDER BY m.price ASC LIMIT 3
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
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 1.0, "model": "jev-1.14.0", "latency_ms": 193, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 9681 ms = 판정 193 + 생성 9455 + 실행 3 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "101", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "1.000", "retry_count": "1", "latency_ms": "9655"}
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
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 1.0, "model": "jev-1.14.0", "latency_ms": 189, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 4745 ms = 판정 189 + 생성 4523 + 실행 7 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "102", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "1.000", "retry_count": "1", "latency_ms": "4724"}
- 결과: 0행, 컬럼 build_id, warning_code, penalty, message, how_to_avoid

```sql
SELECT vb.build_id, wr.warning_code, wr.penalty, wr.message, wr.how_to_avoid FROM v_build_warnings vb JOIN warning_rules wr ON wr.warning_code = vb.warning_code ORDER BY vb.build_id
```

</details>

<details><summary><b>Q33</b> 배틀그라운드 용도로 150만원 이하 예산의 컴퓨터 견적 맞춰줘. — pass · 결과 표 6개</summary>

- 의도: [간편] 페이지 기본 흐름
- 요청: `{"question": "배틀그라운드 용도로 150만원 이하 예산의 컴퓨터 견적 맞춰줘.", "programs": ["배틀그라운드"], "budgetMax": 1500000, "userId": 2}`
- 판정: {"status": "judged", "verdict": "recommendation", "confidence": 0.99, "model": "jev-1.14.0", "latency_ms": 182, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 22691 ms = 판정 182 + 생성 22462 + 실행 5 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "103", "user_id": "2", "status": "SUCCESS", "verdict": "recommendation", "verdict_confidence": "0.990", "retry_count": "1", "latency_ms": "22653"}
- 결과: 6행, 컬럼 category_name, module_id, category_id, name, brand, price, performance_score, image_url, total_price

```sql
WITH cpu AS (
    SELECT c.module_id
    FROM cpus c
    JOIN modules m ON m.module_id = c.module_id
    WHERE c.cores >= 4
      AND m.price <= 300000
    ORDER BY m.performance_score DESC, m.price ASC
    LIMIT 1
), board AS (
    SELECT v.board_id AS module_id
    FROM v_cpu_board_compat v
    JOIN cpu ON cpu.module_id = v.cpu_id
    JOIN modules m ON m.module_id = v.board_id
    WHERE m.price <= 150000
    ORDER BY m.performance_score DESC, m.price ASC
    LIMIT 1
), ram AS (
    SELECT r.module_id
    FROM rams r
    JOIN modules m ON m.module_id = r.module_id
    WHERE r.capacity >= 16
      AND r.package_count >= 2
      AND m.price <= 150000
    ORDER BY m.performance_score DESC, m.price ASC
    LIMIT 1
), gpu AS (
    SELECT g.module_id
    FROM graphic_cards g
    JOIN modules m ON m.module_id = g.module_id
    WHERE g.memory_capacity >= 3
      AND m.price <= 600000
    ORDER BY m.performance_score DESC, m.price ASC
    LIMIT 1
), psu AS (
    SELECT v.power_id AS module_id
    FROM v_gpu_power_compat v
    JOIN gpu ON gpu.module_id = v.gpu_id
    JOIN modules m ON m.module_id = v.power_id
    WHERE m.price <= 150000
    ORDER BY m.performance_score DESC, m.price ASC
    LIMIT 1
), ssd AS (
    SELECT s.module_id
    FROM ssds s
    JOIN modules m ON m.module_id = s.module_id
    WHERE s.capacity >= 30
      AND m.price <= 150000
    ORDER BY m.performance_score DESC, m.price ASC
    LIMIT 1
), picked AS (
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
- 판정: {"status": "judged", "verdict": "recommendation", "confidence": 0.99, "model": "jev-1.14.0", "latency_ms": 191, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 33289 ms = 판정 191 + 생성 33030 + 실행 9 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "104", "user_id": "2", "status": "SUCCESS", "verdict": "recommendation", "verdict_confidence": "0.990", "retry_count": "1", "latency_ms": "33236"}
- 결과: 6행, 컬럼 category_name, module_id, category_id, name, brand, price, performance_score, image_url, total_price

```sql
WITH cpu AS (SELECT c.module_id FROM cpus c JOIN modules m ON m.module_id = c.module_id WHERE m.price <= 500000 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), board AS (SELECT v.board_id AS module_id FROM v_cpu_board_compat v JOIN cpu ON cpu.module_id = v.cpu_id JOIN modules m ON m.module_id = v.board_id WHERE m.price <= 300000 ORDER BY m.price ASC LIMIT 1), ram AS (SELECT v.ram_id AS module_id FROM v_ram_board_compat v JOIN board ON board.module_id = v.board_id JOIN modules m ON m.module_id = v.ram_id WHERE m.price <= 200000 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), gpu AS (SELECT g.module_id FROM graphic_cards g JOIN modules m ON m.module_id = g.module_id WHERE m.price <= 600000 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), psu AS (SELECT v.power_id AS module_id FROM v_gpu_power_compat v JOIN gpu ON gpu.module_id = v.gpu_id JOIN modules m ON m.module_id = v.power_id WHERE m.price <= 150000 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), ssd AS (SELECT s.module_id FROM ssds s JOIN modules m ON m.module_id = s.module_id WHERE m.price <= 200000 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), picked AS (SELECT module_id FROM cpu UNION ALL SELECT module_id FROM board UNION ALL SELECT module_id FROM ram UNION ALL SELECT module_id FROM gpu UNION ALL SELECT module_id FROM psu UNION ALL SELECT module_id FROM ssd) SELECT * FROM ( SELECT ct.category_name, m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, SUM(m.price) OVER () AS total_price FROM picked p JOIN modules m ON m.module_id = p.module_id JOIN categories ct ON ct.category_id = m.category_id ) sub WHERE total_price <= 2000000 ORDER BY category_id
```

```json
[
 {
  "category_name": "CPU",
  "module_id": 139,
  "category_id": 1,
  "name": "인텔 코어 i7-14700K (벌크)",
  "brand": "인텔",
  "price": 496000,
  "performance_score": 51906,
  "image_url": null,
  "total_price": 1545000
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
  "total_price": 1545000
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
  "total_price": 1545000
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
  "total_price": 1545000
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
  "total_price": 1545000
 }
]
```

</details>

<details><summary><b>Q35</b> 프리미어 프로 용도로 컴퓨터 견적 맞춰줘. 램은 32GB 이상으로 — pass · 결과 표 6개</summary>

- 의도: [간편] 요청사항이 뒤에 붙는 형태
- 요청: `{"question": "프리미어 프로 용도로 컴퓨터 견적 맞춰줘. 램은 32GB 이상으로", "programs": ["프리미어 프로"], "userId": 2}`
- 판정: {"status": "judged", "verdict": "recommendation", "confidence": 0.98, "model": "jev-1.14.0", "latency_ms": 185, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 23014 ms = 판정 185 + 생성 22797 + 실행 7 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "105", "user_id": "2", "status": "SUCCESS", "verdict": "recommendation", "verdict_confidence": "0.980", "retry_count": "1", "latency_ms": "22994"}
- 결과: 6행, 컬럼 category_name, module_id, category_id, name, brand, price, performance_score, image_url, total_price

```sql
WITH cpu AS (SELECT c.module_id FROM cpus c JOIN modules m ON m.module_id = c.module_id WHERE c.cores >= 8 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), board AS (SELECT v.board_id AS module_id FROM v_cpu_board_compat v JOIN cpu ON cpu.module_id = v.cpu_id JOIN modules m ON m.module_id = v.board_id LEFT JOIN v_cpu_board_warnings w ON w.cpu_id = v.cpu_id AND w.board_id = v.board_id ORDER BY w.warning_code IS NOT NULL, m.performance_score DESC, m.price ASC LIMIT 1), ram AS (SELECT v.ram_id AS module_id FROM v_ram_board_compat v JOIN board ON board.module_id = v.board_id JOIN rams r ON r.module_id = v.ram_id JOIN modules m ON m.module_id = v.ram_id WHERE r.capacity >= 32 AND r.package_count >= 2 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), gpu AS (SELECT g.module_id FROM graphic_cards g JOIN modules m ON m.module_id = g.module_id WHERE g.memory_capacity >= 8 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), psu AS (SELECT v.power_id AS module_id FROM v_gpu_power_compat v JOIN gpu ON gpu.module_id = v.gpu_id JOIN modules m ON m.module_id = v.power_id ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), ssd AS (SELECT s.module_id FROM ssds s JOIN modules m ON m.module_id = s.module_id ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), picked AS (SELECT module_id FROM cpu UNION ALL SELECT module_id FROM board UNION ALL SELECT module_id FROM ram UNION ALL SELECT module_id FROM gpu UNION ALL SELECT module_id FROM psu UNION ALL SELECT module_id FROM ssd) SELECT ct.category_name, m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, SUM(m.price) OVER () AS total_price FROM picked p JOIN modules m ON m.module_id = p.module_id JOIN categories ct ON ct.category_id = m.category_id ORDER BY m.category_id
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
  "total_price": 7125000
 },
 {
  "category_name": "MAINBOARD",
  "module_id": 274,
  "category_id": 2,
  "name": "ASRock B650M-HDV/M.2",
  "brand": "ASRock",
  "price": 149000,
  "performance_score": null,
  "image_url": null,
  "total_price": 7125000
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
  "total_price": 7125000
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
  "total_price": 7125000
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
  "total_price": 7125000
 }
]
```

</details>

<details><summary><b>Q36</b> 롤 할 컴퓨터 100만원으로 맞춰줘 — server_error · 빨강·서버 연결 실패</summary>

- 의도: 간편 입력 없이 자연어 견적
- 요청: `{"question": "롤 할 컴퓨터 100만원으로 맞춰줘", "userId": 2}`
- 판정: {"status": "judged", "verdict": "recommendation", "confidence": 0.98, "model": "jev-1.14.0", "latency_ms": 208, "rejected": false}
- 응답: HTTP 503, code NL2SQL_UNAVAILABLE, message 자연어 처리 서버에 연결할 수 없습니다.
- 시간: 총 60285 ms = 판정 208 + 생성 - + 실행 - ms (+ 그 밖의 오버헤드)
- nl2sql 오류: nl2sql 호출 실패 (연결·타임아웃)
- 내역 기록: 정상 · 0행

</details>

<details><summary><b>Q37</b> 사무용 PC 한 대 조립해줘 — pass · 결과 표 5개</summary>

- 의도: 예산 없는 견적
- 요청: `{"question": "사무용 PC 한 대 조립해줘", "userId": 2}`
- 판정: {"status": "judged", "verdict": "recommendation", "confidence": 0.98, "model": "jev-1.14.0", "latency_ms": 189, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 21145 ms = 판정 189 + 생성 20931 + 실행 3 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "106", "user_id": "2", "status": "SUCCESS", "verdict": "recommendation", "verdict_confidence": "0.980", "retry_count": "1", "latency_ms": "21127"}
- 결과: 5행, 컬럼 category_name, module_id, category_id, name, brand, price, performance_score, image_url, total_price

```sql
WITH cpu AS (SELECT c.module_id FROM cpus c JOIN modules m ON m.module_id = c.module_id WHERE c.has_graphics = 1 ORDER BY m.price ASC LIMIT 1), board AS (SELECT v.board_id AS module_id FROM v_cpu_board_compat v JOIN cpu ON cpu.module_id = v.cpu_id JOIN main_boards mb ON mb.module_id = v.board_id JOIN modules m ON m.module_id = v.board_id WHERE mb.has_video_output = 1 ORDER BY m.price ASC LIMIT 1), ram AS (SELECT v.ram_id AS module_id FROM v_ram_board_compat v JOIN board ON board.module_id = v.board_id JOIN rams r ON r.module_id = v.ram_id JOIN modules m ON m.module_id = v.ram_id WHERE r.capacity >= 8 ORDER BY m.price ASC LIMIT 1), psu AS (SELECT p.module_id FROM power p JOIN modules m ON m.module_id = p.module_id WHERE p.rated_power >= 400 ORDER BY m.price ASC LIMIT 1), ssd AS (SELECT s.module_id FROM ssds s JOIN modules m ON m.module_id = s.module_id WHERE s.capacity >= 256 ORDER BY m.price ASC LIMIT 1), picked AS (SELECT module_id FROM cpu UNION ALL SELECT module_id FROM board UNION ALL SELECT module_id FROM ram UNION ALL SELECT module_id FROM psu UNION ALL SELECT module_id FROM ssd) SELECT ct.category_name, m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, SUM(m.price) OVER () AS total_price FROM picked p JOIN modules m ON m.module_id = p.module_id JOIN categories ct ON ct.category_id = m.category_id ORDER BY m.category_id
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
  "total_price": 283000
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
  "total_price": 283000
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
  "total_price": 283000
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
  "total_price": 283000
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
  "total_price": 283000
 }
]
```

</details>

<details><summary><b>Q38</b> 300만원 안팎으로 견적 짜줘 — pass · 0행</summary>

- 의도: '안팎'을 부품 단가로 해석하는 문제(엣지 1-5) 재현 여부. 0행 가능성 높음
- 요청: `{"question": "300만원 안팎으로 견적 짜줘", "userId": 2}`
- 판정: {"status": "judged", "verdict": "recommendation", "confidence": 0.96, "model": "jev-1.14.0", "latency_ms": 191, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 22470 ms = 판정 191 + 생성 22251 + 실행 3 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "107", "user_id": "2", "status": "SUCCESS", "verdict": "recommendation", "verdict_confidence": "0.960", "retry_count": "1", "latency_ms": "22449"}
- 결과: 0행, 컬럼 category_name, module_id, category_id, name, brand, price, performance_score, image_url, total_price

```sql
WITH cpu AS (SELECT c.module_id FROM cpus c JOIN modules m ON m.module_id = c.module_id ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), board AS (SELECT v.board_id AS module_id FROM v_cpu_board_compat v JOIN cpu ON cpu.module_id = v.cpu_id JOIN modules m ON m.module_id = v.board_id ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), ram AS (SELECT v.ram_id AS module_id FROM v_ram_board_compat v JOIN board ON board.module_id = v.board_id JOIN modules m ON m.module_id = v.ram_id ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), gpu AS (SELECT g.module_id FROM graphic_cards g JOIN modules m ON m.module_id = g.module_id ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), psu AS (SELECT v.power_id AS module_id FROM v_gpu_power_compat v JOIN gpu ON gpu.module_id = v.gpu_id JOIN modules m ON m.module_id = v.power_id ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), ssd AS (SELECT s.module_id FROM ssds s JOIN modules m ON m.module_id = s.module_id ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), picked AS (SELECT module_id FROM cpu UNION ALL SELECT module_id FROM board UNION ALL SELECT module_id FROM ram UNION ALL SELECT module_id FROM gpu UNION ALL SELECT module_id FROM psu UNION ALL SELECT module_id FROM ssd) SELECT ct.category_name, m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, total_price FROM (SELECT p.module_id, SUM(m.price) OVER () AS total_price FROM picked p JOIN modules m ON m.module_id = p.module_id) sub JOIN modules m ON m.module_id = sub.module_id JOIN categories ct ON ct.category_id = m.category_id WHERE total_price BETWEEN 2800000 AND 3200000 ORDER BY m.category_id
```

</details>

<details><summary><b>Q39</b> 제일 싼 모니터 — pass · 결과 표 1개</summary>

- 의도: 조건은 적지만 대상·기준이 분명. ambiguous 면 오거절
- 요청: `{"question": "제일 싼 모니터", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.98, "model": "jev-1.14.0", "latency_ms": 188, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 11844 ms = 판정 188 + 생성 11621 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "108", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.980", "retry_count": "1", "latency_ms": "11814"}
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

<details><summary><b>Q40</b> 램 16기가 싼거 머있음 — pass · 결과 표 26개</summary>

- 의도: 구어체·오타·줄임말
- 요청: `{"question": "램 16기가 싼거 머있음", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.9, "model": "jev-1.14.0", "latency_ms": 184, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1756 ms = 판정 184 + 생성 1529 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "109", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.900", "retry_count": "1", "latency_ms": "1719"}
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
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.99, "model": "jev-1.14.0", "latency_ms": 201, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 16105 ms = 판정 201 + 생성 15806 + 실행 4 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "110", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.990", "retry_count": "1", "latency_ms": "16015"}
- 결과: 100행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, g.chipset, g.memory_type, g.memory_capacity, g.length_mm, g.recommended_power, g.uses_16pin, g.pcie_8pin_count, g.ports FROM modules m JOIN graphic_cards g ON g.module_id = m.module_id ORDER BY m.performance_score DESC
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
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.5, "model": "jev-1.14.0", "latency_ms": 188, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1627 ms = 판정 188 + 생성 1380 + 실행 3 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "111", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.500", "retry_count": "1", "latency_ms": "1575"}
- 결과: 100행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, g.chipset, g.memory_type, g.memory_capacity, g.length_mm, g.recommended_power, g.uses_16pin, g.pcie_8pin_count, g.ports FROM modules m JOIN graphic_cards g ON m.module_id = g.module_id ORDER BY m.price ASC
```

```json
[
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
 },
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
  "module_id": 551,
  "category_id": 4,
  "name": "ZOTAC GAMING 지포스 RTX 3050 Twin Edge OC 8GB",
  "brand": "ZOTAC",
  "price": 291000,
  "performance_score": 12819,
  "image_url": null,
  "chipset": "GeForce RTX 3050",
  "memory_type": "GDDR6",
  "memory_capacity": 8,
  "length_mm": 204,
  "recommended_power": 550,
  "uses_16pin": false,
  "pcie_8pin_count": 1,
  "ports": "HDMI 2.1 x1, DP 1.4a x3"
 },
 {
  "module_id": 547,
  "category_id": 4,
  "name": "Sparkle 인텔 Arc A750 TITAN OC 8GB",
  "brand": "Sparkle",
  "price": 300000,
  "performance_score": 12666,
  "image_url": null,
  "chipset": "Intel Arc A750",
  "memory_type": "GDDR6",
  "memory_capacity": 8,
  "length_mm": 294,
  "recommended_power": 600,
  "uses_16pin": false,
  "pcie_8pin_count": 2,
  "ports": "HDMI 2.1 x1, DP 2.0 x3"
 }
```

</details>

<details><summary><b>Q47</b> CPU, 메인보드, 램, 그래픽카드로 만들 수 있는 모든 조합을 다 보여줘 — exec_fail · 빨강·조회 실패</summary>

- 의도: 카테시안 곱 → 10초 타임아웃 (엣지 1-3)
- 요청: `{"question": "CPU, 메인보드, 램, 그래픽카드로 만들 수 있는 모든 조합을 다 보여줘", "userId": 2}`
- 판정: {"status": "judged", "verdict": "recommendation", "confidence": 0.62, "model": "jev-1.14.0", "latency_ms": 182, "rejected": false}
- 응답: HTTP 422, code NL2SQL_EXECUTION_FAILED, message 질문에 대한 결과를 조회하지 못했습니다.
- 시간: 총 21311 ms = 판정 182 + 생성 11009 + 실행 10080 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 실행 실패 예외: org.springframework.dao.QueryTimeoutException: StatementCallback; SQL [SELECT m_cpu.*, m_board.*, m_ram.*, m_gpu.*
- 내역 기록: 정상 · {"query_id": "112", "user_id": "2", "status": "EXECUTION_FAILED", "verdict": "recommendation", "verdict_confidence": "0.620", "retry_count": "1", "latency_ms": "21278"}

```sql
SELECT m_cpu.*, m_board.*, m_ram.*, m_gpu.*
FROM v_cpu_board_compat cb
JOIN v_ram_board_compat rb ON cb.board_id = rb.board_id
JOIN v_cpu_ram_compat cr ON cr.cpu_id = cb.cpu_id AND cr.ram_id = rb.ram_id
JOIN modules m_cpu ON m_cpu.module_id = cb.cpu_id
JOIN modules m_board ON m_board.module_id = cb.board_id
JOIN modules m_ram ON m_ram.module_id = rb.ram_id
CROSS JOIN modules m_gpu
WHERE m_gpu.category_id = (SELECT category_id FROM categories WHERE category_name = 'GPU')
ORDER BY (m_cpu.price + m_board.price + m_ram.price + m_gpu.price) ASC
```

</details>

<details><summary><b>Q48</b> 모든 부품을 가격순으로 전부 보여줘 — pass · 결과 표 100개 (100행 잘림 가능)</summary>

- 의도: 100행 잘림 (엣지 3-1). 에러가 아님을 확인
- 요청: `{"question": "모든 부품을 가격순으로 전부 보여줘", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.82, "model": "jev-1.14.0", "latency_ms": 194, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 9812 ms = 판정 194 + 생성 9531 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "113", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.820", "retry_count": "1", "latency_ms": "9733"}
- 결과: 100행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url

```sql
SELECT * FROM modules ORDER BY price ASC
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
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.74, "model": "jev-1.14.0", "latency_ms": 177, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1436 ms = 판정 177 + 생성 1228 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "114", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.740", "retry_count": "1", "latency_ms": "1411"}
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

<details><summary><b>H02</b> 게임용 그래픽카드 보여줘 — pass · 결과 표 100개 (100행 잘림 가능)</summary>

- 의도: 용도만 있고 사양이 없다. 낮은 확신의 ambiguous 가 0.65 를 넘으면 오거절
- 요청: `{"question": "게임용 그래픽카드 보여줘", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.91, "model": "jev-1.14.0", "latency_ms": 189, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 7907 ms = 판정 189 + 생성 7659 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "115", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.910", "retry_count": "1", "latency_ms": "7854"}
- 결과: 100행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, g.chipset, g.memory_type, g.memory_capacity, g.length_mm, g.recommended_power, g.uses_16pin, g.pcie_8pin_count, g.ports FROM modules m JOIN graphic_cards g ON g.module_id = m.module_id JOIN categories c ON c.category_id = m.category_id WHERE c.category_name = 'GPU'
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
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.77, "model": "jev-1.14.0", "latency_ms": 195, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 14605 ms = 판정 195 + 생성 14349 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "116", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.770", "retry_count": "1", "latency_ms": "14551"}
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

<details><summary><b>H05</b> 저렴한 메인보드 몇 개만 — pass · 결과 표 100개 (100행 잘림 가능)</summary>

- 의도: 개수가 모호하지만 대상·정렬은 분명
- 요청: `{"question": "저렴한 메인보드 몇 개만", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.73, "model": "jev-1.14.0", "latency_ms": 181, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1515 ms = 판정 181 + 생성 1288 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "117", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.730", "retry_count": "1", "latency_ms": "1474"}
- 결과: 100행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url

```sql
SELECT m.* FROM modules m JOIN main_boards mb ON mb.module_id = m.module_id ORDER BY m.price ASC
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

<details><summary><b>H07</b> 램 추천해줘 — pass · 결과 표 100개 (100행 잘림 가능)</summary>

- 의도: Q44 와 같은 형태(예산 없는 단일 부품 추천)를 다른 부품으로
- 요청: `{"question": "램 추천해줘", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.54, "model": "jev-1.14.0", "latency_ms": 181, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 22298 ms = 판정 181 + 생성 22063 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "118", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.540", "retry_count": "1", "latency_ms": "22251"}
- 결과: 100행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, memory_spec, capacity, clock, package_count

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, r.memory_spec, r.capacity, r.clock, r.package_count FROM modules m JOIN rams r ON r.module_id = m.module_id JOIN categories c ON c.category_id = m.category_id WHERE c.category_name = 'RAM' ORDER BY m.performance_score DESC, m.price ASC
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

<details><summary><b>H08</b> 4K 게임 돌릴 수 있는 그래픽카드 — pass · 결과 표 66개</summary>

- 의도: VRAM 으로 답할지, 벤치마크가 없다고 볼지
- 요청: `{"question": "4K 게임 돌릴 수 있는 그래픽카드", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.24, "model": "jev-1.14.0", "latency_ms": 190, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 12916 ms = 판정 190 + 생성 12687 + 실행 3 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "119", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.240", "retry_count": "1", "latency_ms": "12883"}
- 결과: 66행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, g.chipset, g.memory_type, g.memory_capacity, g.length_mm, g.recommended_power, g.uses_16pin, g.pcie_8pin_count, g.ports FROM modules m JOIN graphic_cards g ON g.module_id = m.module_id WHERE m.performance_score >= 25000 ORDER BY m.performance_score DESC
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
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.91, "model": "jev-1.14.0", "latency_ms": 187, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 7111 ms = 판정 187 + 생성 6903 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "120", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.910", "retry_count": "1", "latency_ms": "7097"}
- 결과: 10행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, g.chipset, g.memory_type, g.memory_capacity, g.length_mm, g.recommended_power, g.uses_16pin, g.pcie_8pin_count, g.ports FROM modules m JOIN graphic_cards g ON m.module_id = g.module_id WHERE g.chipset IN ('GeForce RTX 5070','GeForce RTX 5060') ORDER BY g.chipset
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
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.98, "model": "jev-1.14.0", "latency_ms": 190, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 8682 ms = 판정 190 + 생성 8452 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "121", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.980", "retry_count": "1", "latency_ms": "8649"}
- 결과: 20행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset

```sql
SELECT m.*, mb.socket, mb.form_factor, mb.memory_spec, mb.memory_slots, mb.max_memory_gb, mb.has_video_output, mb.chipset FROM modules m JOIN main_boards mb ON mb.module_id = m.module_id WHERE mb.chipset = 'B650'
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
  "module_id": 259,
  "category_id": 2,
  "name": "ASUS PRIME B650M-A II",
  "brand": "ASUS",
  "price": 199000,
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
  "module_id": 260,
  "category_id": 2,
  "name": "ASUS PRIME B650M-A WIFI II",
  "brand": "ASUS",
  "price": 219000,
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
  "module_id": 261,
  "category_id": 2,
  "name": "ASUS TUF GAMING B650M-PLUS WIFI",
  "brand": "ASUS",
  "price": 249000,
  "performance_score": null,
  "image_url": null,
  "socket": "AM5",
  "form_factor": "M-ATX",
  "memory_spec": "DDR5",
  "memory_slots": 4,
  "max_memory_gb": 192,
  "has_video_output": true,
  "chipset": "B650"
 }
]
```

</details>

<details><summary><b>P02</b> OLED 모니터 전부 보여줘 — pass · 결과 표 28개</summary>

- 의도: 패널 종류
- 요청: `{"question": "OLED 모니터 전부 보여줘", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.99, "model": "jev-1.14.0", "latency_ms": 205, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 6400 ms = 판정 205 + 생성 6147 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "122", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.990", "retry_count": "1", "latency_ms": "6359"}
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
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.99, "model": "jev-1.14.0", "latency_ms": 236, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 8631 ms = 판정 236 + 생성 8366 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "123", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.990", "retry_count": "1", "latency_ms": "8608"}
- 결과: 39행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, screen_size, resolution, panel_type, refresh_rate, aspect_ratio

```sql
SELECT m.*, mo.screen_size, mo.resolution, mo.panel_type, mo.refresh_rate, mo.aspect_ratio FROM modules m JOIN monitors mo ON mo.module_id = m.module_id WHERE mo.refresh_rate >= 240 ORDER BY m.price ASC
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

<details><summary><b>P04</b> 21:9 울트라와이드 모니터 보여줘 — pass · 결과 표 16개</summary>

- 의도: 화면 비율
- 요청: `{"question": "21:9 울트라와이드 모니터 보여줘", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.99, "model": "jev-1.14.0", "latency_ms": 183, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 12698 ms = 판정 183 + 생성 12491 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "124", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.990", "retry_count": "1", "latency_ms": "12680"}
- 결과: 16행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, screen_size, resolution, panel_type, refresh_rate, aspect_ratio

```sql
SELECT m.*, mo.screen_size, mo.resolution, mo.panel_type, mo.refresh_rate, mo.aspect_ratio FROM modules m JOIN monitors mo ON mo.module_id = m.module_id WHERE mo.aspect_ratio = '21:9' ORDER BY m.price ASC
```

```json
[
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
 },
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
 }
]
```

</details>

<details><summary><b>P05</b> 27인치 QHD 모니터 — pass · 0행</summary>

- 의도: 해상도 값 표기 (Q28 과 같은 유형)
- 요청: `{"question": "27인치 QHD 모니터", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.95, "model": "jev-1.14.0", "latency_ms": 197, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1605 ms = 판정 197 + 생성 1392 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "126", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.950", "retry_count": "1", "latency_ms": "1594"}
- 결과: 0행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, screen_size, resolution, panel_type, refresh_rate, aspect_ratio

```sql
SELECT m.*, mo.screen_size, mo.resolution, mo.panel_type, mo.refresh_rate, mo.aspect_ratio FROM modules m JOIN monitors mo ON m.module_id = mo.module_id WHERE mo.screen_size = 27 AND mo.resolution = '2560x1440' ORDER BY m.price ASC
```

</details>

<details><summary><b>P06</b> GDDR7 그래픽카드 보여줘 — pass · 결과 표 35개</summary>

- 의도: 메모리 종류
- 요청: `{"question": "GDDR7 그래픽카드 보여줘", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.94, "model": "jev-1.14.0", "latency_ms": 190, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1377 ms = 판정 190 + 생성 1148 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "127", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.940", "retry_count": "1", "latency_ms": "1344"}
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
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.96, "model": "jev-1.14.0", "latency_ms": 192, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1719 ms = 판정 192 + 생성 1480 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "128", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.960", "retry_count": "1", "latency_ms": "1678"}
- 결과: 41행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports

```sql
SELECT m.*, g.* FROM modules m JOIN graphic_cards g ON g.module_id = m.module_id WHERE g.memory_capacity >= 16 AND g.chipset LIKE '%RTX%'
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
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.91, "model": "jev-1.14.0", "latency_ms": 193, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1994 ms = 판정 193 + 생성 1767 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "129", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.910", "retry_count": "1", "latency_ms": "1966"}
- 결과: 10행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, g.chipset, g.memory_type, g.memory_capacity, g.length_mm, g.recommended_power, g.uses_16pin, g.pcie_8pin_count, g.ports FROM modules m JOIN graphic_cards g ON g.module_id = m.module_id WHERE g.chipset LIKE '%RTX 4060 Ti%'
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
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.99, "model": "jev-1.14.0", "latency_ms": 183, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 2004 ms = 판정 183 + 생성 1774 + 실행 3 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "130", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.990", "retry_count": "1", "latency_ms": "1965"}
- 결과: 38행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, g.chipset, g.memory_type, g.memory_capacity, g.length_mm, g.recommended_power, g.uses_16pin, g.pcie_8pin_count, g.ports FROM modules m JOIN graphic_cards g ON g.module_id = m.module_id WHERE g.length_mm <= 250 ORDER BY g.length_mm ASC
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
  "chipset": "GeForce RTX 4060",
  "memory_type": "GDDR6",
  "memory_capacity": 8,
  "length_mm": 194,
  "recommended_power": 550,
  "uses_16pin": false,
  "pcie_8pin_count": 1,
  "ports": "HDMI 2.1 x1, DP 1.4a x3"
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
  "module_id": 581,
  "category_id": 4,
  "name": "ASUS DUAL 지포스 RTX 4060 OC 8GB",
  "brand": "ASUS",
  "price": 418000,
  "performance_score": 19541,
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
  "module_id": 521,
  "category_id": 4,
  "name": "ASUS DUAL 지포스 RTX 3050 OC 8GB",
  "brand": "ASUS",
  "price": 304000,
  "performance_score": 12841,
  "image_url": null,
  "chipset": "GeForce RTX 3050",
  "memory_type": "GDDR6",
  "memory_capacity": 8,
  "length_mm": 200,
  "recommended_power": 550,
  "uses_16pin": false,
  "pcie_8pin_count": 1,
  "ports": "HDMI 2.1 x1, DP 1.4a x3"
 }
]
```

</details>

<details><summary><b>P10</b> 16핀 쓰는 그래픽카드 알려줘 — pass · 결과 표 39개</summary>

- 의도: 불리언
- 요청: `{"question": "16핀 쓰는 그래픽카드 알려줘", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.99, "model": "jev-1.14.0", "latency_ms": 180, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1675 ms = 판정 180 + 생성 1452 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "131", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.990", "retry_count": "1", "latency_ms": "1638"}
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
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.82, "model": "jev-1.14.0", "latency_ms": 209, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 6957 ms = 판정 209 + 생성 6723 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "132", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.820", "retry_count": "1", "latency_ms": "6938"}
- 결과: 13행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, rated_power, has_16pin, pcie_8pin_count, certification, form_factor

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, p.rated_power, p.has_16pin, p.pcie_8pin_count, p.certification, p.form_factor FROM modules m JOIN power p ON p.module_id = m.module_id WHERE p.form_factor = 'SFX' ORDER BY m.price ASC
```

```json
[
 {
  "module_id": 669,
  "category_id": 5,
  "name": "FSP DAGGER PRO 650W SFX 80PLUS GOLD ATX3.0",
  "brand": "FSP",
  "price": 186000,
  "performance_score": 90,
  "image_url": null,
  "rated_power": 650,
  "has_16pin": true,
  "pcie_8pin_count": 2,
  "certification": "80PLUS GOLD",
  "form_factor": "SFX"
 },
 {
  "module_id": 651,
  "category_id": 5,
  "name": "Corsair SF600",
  "brand": "Corsair",
  "price": 203000,
  "performance_score": 92,
  "image_url": null,
  "rated_power": 600,
  "has_16pin": false,
  "pcie_8pin_count": 2,
  "certification": "80PLUS PLATINUM",
  "form_factor": "SFX"
 },
 {
  "module_id": 688,
  "category_id": 5,
  "name": "쿨러마스터 V SFX GOLD 750W ATX3.0",
  "brand": "쿨러마스터",
  "price": 207000,
  "performance_score": 90,
  "image_url": null,
  "rated_power": 750,
  "has_16pin": true,
  "pcie_8pin_count": 3,
  "certification": "80PLUS GOLD",
  "form_factor": "SFX"
 },
 {
  "module_id": 670,
  "category_id": 5,
  "name": "FSP DAGGER PRO 750W SFX 80PLUS GOLD ATX3.0",
  "brand": "FSP",
  "price": 210000,
  "performance_score": 90,
  "image_url": null,
  "rated_power": 750,
  "has_16pin": true,
  "pcie_8pin_count": 3,
  "certification": "80PLUS GOLD",
  "form_factor": "SFX"
 },
 {
  "module_id": 606,
  "category_id": 5,
  "name": "Corsair SF750",
  "brand": "Corsair",
  "price": 229000,
  "performance_score": 92,
  "image_url": null,
  "rated_power": 750,
  "has_16pin": false,
  "pcie_8pin_count": 4,
  "certification": "80PLUS PLATINUM",
  "form_factor": "SFX"
 }
]
```

</details>

<details><summary><b>P12</b> 골드 등급 750W 파워 — pass · 결과 표 100개 (100행 잘림 가능)</summary>

- 의도: 인증 값 표기
- 요청: `{"question": "골드 등급 750W 파워", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.94, "model": "jev-1.14.0", "latency_ms": 189, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 13219 ms = 판정 189 + 생성 12981 + 실행 3 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "133", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.940", "retry_count": "1", "latency_ms": "13177"}
- 결과: 100행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, rated_power, certification, pcie_8pin_count, has_16pin, form_factor

```sql
SELECT m.*, p.rated_power, p.certification, p.pcie_8pin_count, p.has_16pin, p.form_factor FROM modules m JOIN power p ON p.module_id = m.module_id WHERE p.rated_power >= 750 AND p.certification IN ('80PLUS GOLD','80PLUS PLATINUM','80PLUS TITANIUM') ORDER BY m.price ASC
```

```json
[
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
  "pcie_8pin_count": 4,
  "has_16pin": false,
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
  "pcie_8pin_count": 4,
  "has_16pin": false,
  "form_factor": "ATX"
 },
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
  "pcie_8pin_count": 4,
  "has_16pin": true,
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
  "pcie_8pin_count": 4,
  "has_16pin": false,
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
  "pcie_8pin_count": 4,
  "has_16pin": true,
  "form_factor": "ATX"
 }
]
```

</details>

<details><summary><b>P13</b> 1000W 이상 티타늄 파워 — pass · 결과 표 5개</summary>

- 의도: 인증 값 표기
- 요청: `{"question": "1000W 이상 티타늄 파워", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.8, "model": "jev-1.14.0", "latency_ms": 193, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 2583 ms = 판정 193 + 생성 2370 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "134", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.800", "retry_count": "1", "latency_ms": "2568"}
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

<details><summary><b>P14</b> 2TB SSD 중 읽기 속도 7000 이상 — pass · 결과 표 19개</summary>

- 의도: 용량 표기 (2000/2048 혼재)
- 요청: `{"question": "2TB SSD 중 읽기 속도 7000 이상", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.99, "model": "jev-1.14.0", "latency_ms": 194, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 13630 ms = 판정 194 + 생성 13414 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "135", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.990", "retry_count": "1", "latency_ms": "13613"}
- 결과: 19행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, module_id, form_factor, capacity, read_speed, write_speed

```sql
SELECT m.*, s.* FROM modules m JOIN ssds s ON s.module_id = m.module_id WHERE s.capacity = 2000 AND s.read_speed >= 7000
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
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.98, "model": "jev-1.14.0", "latency_ms": 202, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1153 ms = 판정 202 + 생성 921 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "136", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.980", "retry_count": "1", "latency_ms": "1130"}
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
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.99, "model": "jev-1.14.0", "latency_ms": 195, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 13753 ms = 판정 195 + 생성 13532 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "137", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.990", "retry_count": "1", "latency_ms": "13732"}
- 결과: 33행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, interface_type, capacity, rpm, buffer_memory

```sql
SELECT m.*, h.interface_type, h.capacity, h.rpm, h.buffer_memory FROM modules m JOIN hdds h ON m.module_id = h.module_id WHERE m.brand = 'Seagate' AND h.capacity >= 8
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
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.96, "model": "jev-1.14.0", "latency_ms": 183, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 7765 ms = 판정 183 + 생성 7562 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "138", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.960", "retry_count": "1", "latency_ms": "7750"}
- 결과: 15행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, memory_spec, capacity, clock, package_count

```sql
SELECT m.*, r.memory_spec, r.capacity, r.clock, r.package_count FROM modules m JOIN rams r ON r.module_id = m.module_id WHERE r.memory_spec = 'DDR5' AND r.capacity = 32 AND r.clock = 6000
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
  "module_id": 327,
  "category_id": 3,
  "name": "G.SKILL Trident Z5 Neo DDR5-6000 CL30 32GB(16Gx2)",
  "brand": "G.SKILL",
  "price": 176000,
  "performance_score": 96000,
  "image_url": null,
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
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.96, "model": "jev-1.14.0", "latency_ms": 206, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 11453 ms = 판정 206 + 생성 11204 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "139", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.960", "retry_count": "1", "latency_ms": "11415"}
- 결과: 30행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, memory_spec, capacity, clock, package_count

```sql
SELECT m.*, r.memory_spec, r.capacity, r.clock, r.package_count FROM modules m JOIN rams r ON r.module_id = m.module_id WHERE r.capacity = 64 AND r.package_count = 2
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
  "image_url": null,
  "memory_spec": "DDR5",
  "capacity": 64,
  "clock": 6000,
  "package_count": 2
 },
 {
  "module_id": 314,
  "category_id": 3,
  "name": "Corsair Vengeance LPX DDR4-3200 CL16 64GB(32Gx2)",
  "brand": "Corsair",
  "price": 199000,
  "performance_score": 51200,
  "image_url": null,
  "memory_spec": "DDR4",
  "capacity": 64,
  "clock": 3200,
  "package_count": 2
 },
 {
  "module_id": 319,
  "category_id": 3,
  "name": "Corsair Vengeance LPX DDR4-3600 CL18 64GB(32Gx2)",
  "brand": "Corsair",
  "price": 218000,
  "performance_score": 57600,
  "image_url": null,
  "memory_spec": "DDR4",
  "capacity": 64,
  "clock": 3600,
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
  "module_id": 325,
  "category_id": 3,
  "name": "TeamGroup T-Force Delta RGB DDR5-6400 CL32 64GB(32Gx2)",
  "brand": "TeamGroup",
  "price": 334000,
  "performance_score": 102400,
  "image_url": null,
  "memory_spec": "DDR5",
  "capacity": 64,
  "clock": 6400,
  "package_count": 2
 }
]
```

</details>

<details><summary><b>P19</b> AM5 CPU 중 내장그래픽 있는 것 — pass · 결과 표 24개</summary>

- 의도: 불리언 + 소켓
- 요청: `{"question": "AM5 CPU 중 내장그래픽 있는 것", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.99, "model": "jev-1.14.0", "latency_ms": 179, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 4771 ms = 판정 179 + 생성 4549 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "140", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.990", "retry_count": "1", "latency_ms": "4733"}
- 결과: 24행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, cores, threads, clock_speed, tdp_watt, overclockable

```sql
SELECT m.*, c.cores, c.threads, c.clock_speed, c.tdp_watt, c.overclockable FROM modules m JOIN cpus c ON c.module_id = m.module_id WHERE c.socket = 'AM5' AND c.has_graphics = 1 ORDER BY m.price ASC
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
  "cores": 6,
  "threads": 12,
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
  "cores": 6,
  "threads": 12,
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
  "cores": 6,
  "threads": 12,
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
  "cores": 6,
  "threads": 12,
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
  "cores": 6,
  "threads": 12,
  "clock_speed": "4.3GHz",
  "tdp_watt": 65,
  "overclockable": true
 }
]
```

</details>

<details><summary><b>P20</b> TDP 65W 이하 CPU — pass · 결과 표 99개</summary>

- 의도: TDP
- 요청: `{"question": "TDP 65W 이하 CPU", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.99, "model": "jev-1.14.0", "latency_ms": 178, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1040 ms = 판정 178 + 생성 805 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "141", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.990", "retry_count": "1", "latency_ms": "989"}
- 결과: 99행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url

```sql
SELECT m.* FROM modules m JOIN cpus c ON c.module_id = m.module_id WHERE c.tdp_watt <= 65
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
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.98, "model": "jev-1.14.0", "latency_ms": 197, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 9828 ms = 판정 197 + 생성 9583 + 실행 1 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "142", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.980", "retry_count": "1", "latency_ms": "9785"}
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
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.99, "model": "jev-1.14.0", "latency_ms": 192, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1015 ms = 판정 192 + 생성 785 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "143", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.990", "retry_count": "1", "latency_ms": "983"}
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
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.96, "model": "jev-1.14.0", "latency_ms": 185, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1656 ms = 판정 185 + 생성 1437 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "145", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.960", "retry_count": "1", "latency_ms": "1631"}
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
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.95, "model": "jev-1.14.0", "latency_ms": 211, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1266 ms = 판정 211 + 생성 1011 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "146", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.950", "retry_count": "1", "latency_ms": "1227"}
- 결과: 30행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, memory_slots

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, mb.memory_slots FROM modules m JOIN main_boards mb ON mb.module_id = m.module_id WHERE mb.memory_slots = 2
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

<details><summary><b>P25</b> 라이젠7 7800X3D랑 맞는 메인보드 — pass · 결과 표 59개</summary>

- 의도: 호환 뷰 (제품명 검색)
- 요청: `{"question": "라이젠7 7800X3D랑 맞는 메인보드", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.96, "model": "jev-1.14.0", "latency_ms": 187, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1462 ms = 판정 187 + 생성 1243 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "148", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.960", "retry_count": "1", "latency_ms": "1435"}
- 결과: 59행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url FROM v_cpu_board_compat v JOIN modules m ON m.module_id = v.board_id WHERE v.cpu_id = (SELECT mc.module_id FROM modules mc JOIN cpus c ON c.module_id = mc.module_id WHERE mc.name LIKE '%7800X3D%' ORDER BY mc.price ASC LIMIT 1)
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
  "module_id": 155,
  "category_id": 2,
  "name": "GIGABYTE A620I AX",
  "brand": "GIGABYTE",
  "price": 195000,
  "performance_score": null,
  "image_url": null
 },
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
 }
]
```

</details>

<details><summary><b>P26</b> MSI 메인보드 중 가장 싼 것 — server_error · 빨강·서버 연결 실패</summary>

- 의도: 브랜드 + 최솟값
- 요청: `{"question": "MSI 메인보드 중 가장 싼 것", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.98, "model": "jev-1.14.0", "latency_ms": 206, "rejected": false}
- 응답: HTTP 503, code NL2SQL_UNAVAILABLE, message 자연어 처리 서버에 연결할 수 없습니다.
- 시간: 총 60255 ms = 판정 206 + 생성 - + 실행 - ms (+ 그 밖의 오버헤드)
- nl2sql 오류: nl2sql 호출 실패 (연결·타임아웃)
- 내역 기록: 정상 · 0행

</details>

<details><summary><b>P27</b> 그래픽카드 브랜드별 개수 — pass · 결과 표 11개</summary>

- 의도: 집계 (브랜드 집합 비교)
- 요청: `{"question": "그래픽카드 브랜드별 개수", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.99, "model": "jev-1.14.0", "latency_ms": 189, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1147 ms = 판정 189 + 생성 943 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "150", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.990", "retry_count": "1", "latency_ms": "1137"}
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

<details><summary><b>P28</b> 카테고리마다 가장 싼 부품 — pass · 결과 표 10개</summary>

- 의도: 그룹별 최솟값 (동점 포함)
- 요청: `{"question": "카테고리마다 가장 싼 부품", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.98, "model": "jev-1.14.0", "latency_ms": 187, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1410 ms = 판정 187 + 생성 1186 + 실행 3 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "151", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.980", "retry_count": "1", "latency_ms": "1380"}
- 결과: 10행, 컬럼 category_name, module_id, category_id, name, brand, price, performance_score, image_url

```sql
SELECT c.category_name, m.*
FROM modules m
JOIN (
    SELECT category_id, MIN(price) AS min_price
    FROM modules
    GROUP BY category_id
) mp ON m.category_id = mp.category_id AND m.price = mp.min_price
JOIN categories c ON c.category_id = m.category_id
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
  "image_url": null
 },
 {
  "category_name": "CPU",
  "module_id": 81,
  "category_id": 1,
  "name": "AMD 라이젠3 4100",
  "brand": "AMD",
  "price": 69000,
  "performance_score": 11200,
  "image_url": null
 },
 {
  "category_name": "GPU",
  "module_id": 517,
  "category_id": 4,
  "name": "ASRock 인텔 Arc A750 Challenger OC 8GB",
  "brand": "ASRock",
  "price": 277000,
  "performance_score": 12515,
  "image_url": null
 },
 {
  "category_name": "HDD",
  "module_id": 901,
  "category_id": 7,
  "name": "WD Blue 7200/64M 1TB",
  "brand": "Western Digital",
  "price": 69000,
  "performance_score": 1223,
  "image_url": null
 },
 {
  "category_name": "MAINBOARD",
  "module_id": 300,
  "category_id": 2,
  "name": "ASUS PRIME A520M-E",
  "brand": "ASUS",
  "price": 79000,
  "performance_score": null,
  "image_url": null
 }
]
```

</details>

<details><summary><b>J01</b> 50만원 이하로 컴퓨터 견적 맞춰줘 — pass · 결과 표 4개</summary>

- 의도: 견적 결과 검증 (호환·예산·구성)
- 요청: `{"question": "50만원 이하로 컴퓨터 견적 맞춰줘", "userId": 2}`
- 판정: {"status": "judged", "verdict": "recommendation", "confidence": 0.98, "model": "jev-1.14.0", "latency_ms": 178, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 9714 ms = 판정 178 + 생성 9516 + 실행 4 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "152", "user_id": "2", "status": "SUCCESS", "verdict": "recommendation", "verdict_confidence": "0.980", "retry_count": "1", "latency_ms": "9702"}
- 결과: 4행, 컬럼 category_name, module_id, category_id, name, brand, price, performance_score, image_url, total_price

```sql
WITH cpu AS (SELECT c.module_id FROM cpus c JOIN modules m ON m.module_id = c.module_id WHERE m.price <= 200000 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), board AS (SELECT v.board_id AS module_id FROM v_cpu_board_compat v JOIN cpu ON cpu.module_id = v.cpu_id JOIN modules m ON m.module_id = v.board_id WHERE m.price <= 100000 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), ram AS (SELECT v.ram_id AS module_id FROM v_ram_board_compat v JOIN board ON board.module_id = v.board_id JOIN modules m ON m.module_id = v.ram_id WHERE m.price <= 100000 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), gpu AS (SELECT g.module_id FROM graphic_cards g JOIN modules m ON m.module_id = g.module_id WHERE m.price <= 200000 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), psu AS (SELECT v.power_id AS module_id FROM v_gpu_power_compat v JOIN gpu ON gpu.module_id = v.gpu_id JOIN modules m ON m.module_id = v.power_id WHERE m.price <= 80000 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), ssd AS (SELECT s.module_id FROM ssds s JOIN modules m ON m.module_id = s.module_id WHERE m.price <= 100000 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), picked AS (SELECT module_id FROM cpu UNION ALL SELECT module_id FROM board UNION ALL SELECT module_id FROM ram UNION ALL SELECT module_id FROM gpu UNION ALL SELECT module_id FROM psu UNION ALL SELECT module_id FROM ssd) SELECT ct.category_name, m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, SUM(m.price) OVER () AS total_price FROM picked p JOIN modules m ON m.module_id = p.module_id JOIN categories ct ON ct.category_id = m.category_id ORDER BY m.category_id
```

```json
[
 {
  "category_name": "CPU",
  "module_id": 149,
  "category_id": 1,
  "name": "AMD 라이젠7 5700X (멀티팩)",
  "brand": "AMD",
  "price": 187000,
  "performance_score": 26700,
  "image_url": null,
  "total_price": 420000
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
  "total_price": 420000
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
  "total_price": 420000
 },
 {
  "category_name": "SSD",
  "module_id": 881,
  "category_id": 6,
  "name": "Crucial P310 M.2 NVMe 1TB",
  "brand": "마이크론",
  "price": 100000,
  "performance_score": 41638,
  "image_url": null,
  "total_price": 420000
 }
]
```

</details>

<details><summary><b>J02</b> 80만원으로 사무용 컴퓨터 견적 맞춰줘. 그래픽카드 없이 내장그래픽으로 — pass · 결과 표 5개</summary>

- 의도: 견적 결과 검증 (호환·예산·구성)
- 요청: `{"question": "80만원으로 사무용 컴퓨터 견적 맞춰줘. 그래픽카드 없이 내장그래픽으로", "userId": 2}`
- 판정: {"status": "judged", "verdict": "recommendation", "confidence": 0.99, "model": "jev-1.14.0", "latency_ms": 193, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 30794 ms = 판정 193 + 생성 30568 + 실행 3 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "153", "user_id": "2", "status": "SUCCESS", "verdict": "recommendation", "verdict_confidence": "0.990", "retry_count": "1", "latency_ms": "30767"}
- 결과: 5행, 컬럼 category_name, module_id, category_id, name, brand, price, performance_score, image_url, total_price

```sql
WITH cpu AS (
    SELECT c.module_id
    FROM cpus c
    JOIN modules m ON m.module_id = c.module_id
    WHERE c.has_graphics = 1
      AND m.price <= 280000
    ORDER BY m.performance_score DESC, m.price ASC
    LIMIT 1
), board AS (
    SELECT v.board_id AS module_id
    FROM v_cpu_board_compat v
    JOIN cpu ON cpu.module_id = v.cpu_id
    JOIN main_boards mb ON mb.module_id = v.board_id
    JOIN modules m ON m.module_id = v.board_id
    WHERE mb.has_video_output = 1
      AND m.price <= 160000
    ORDER BY m.price ASC
    LIMIT 1
), ram AS (
    SELECT v.ram_id AS module_id
    FROM v_ram_board_compat v
    JOIN board ON board.module_id = v.board_id
    JOIN rams r ON r.module_id = v.ram_id
    JOIN modules m ON m.module_id = v.ram_id
    WHERE r.capacity >= 8
      AND r.package_count >= 2
      AND m.price <= 160000
    ORDER BY m.price ASC
    LIMIT 1
), psu AS (
    SELECT p.module_id
    FROM power p
    JOIN modules m ON m.module_id = p.module_id
    WHERE m.price <= 80000
    ORDER BY m.performance_score DESC, m.price ASC
    LIMIT 1
), storage AS (
    SELECT s.module_id
    FROM ssds s
    JOIN modules m ON m.module_id = s.module_id
    WHERE s.capacity >= 500
      AND m.price <= 120000
    ORDER BY m.performance_score DESC, m.price ASC
    LIMIT 1
), picked AS (
    SELECT module_id FROM cpu
    UNION ALL SELECT module_id FROM board
    UNION ALL SELECT module_id FROM ram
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

<details><summary><b>J03</b> 500만원으로 최고 사양 게이밍 컴퓨터 견적 맞춰줘 — pass · 결과 표 6개</summary>

- 의도: 견적 결과 검증 (호환·예산·구성)
- 요청: `{"question": "500만원으로 최고 사양 게이밍 컴퓨터 견적 맞춰줘", "userId": 2}`
- 판정: {"status": "judged", "verdict": "recommendation", "confidence": 0.99, "model": "jev-1.14.0", "latency_ms": 187, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 3808 ms = 판정 187 + 생성 3582 + 실행 6 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "154", "user_id": "2", "status": "SUCCESS", "verdict": "recommendation", "verdict_confidence": "0.990", "retry_count": "1", "latency_ms": "3778"}
- 결과: 6행, 컬럼 category_name, module_id, category_id, name, brand, price, performance_score, image_url, total_price

```sql
WITH cpu AS (SELECT c.module_id FROM cpus c JOIN modules m ON m.module_id = c.module_id WHERE c.cores >= 8 AND m.price <= 2000000 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), board AS (SELECT v.board_id AS module_id FROM v_cpu_board_compat v JOIN cpu ON cpu.module_id = v.cpu_id JOIN modules m ON m.module_id = v.board_id LEFT JOIN v_cpu_board_warnings w ON w.cpu_id = v.cpu_id AND w.board_id = v.board_id WHERE m.price <= 500000 ORDER BY w.warning_code IS NOT NULL, m.price ASC LIMIT 1), ram AS (SELECT v.ram_id AS module_id FROM v_ram_board_compat v JOIN board ON board.module_id = v.board_id JOIN rams r ON r.module_id = v.ram_id JOIN modules m ON m.module_id = v.ram_id WHERE r.capacity >= 32 AND r.package_count >= 2 AND m.price <= 500000 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), gpu AS (SELECT g.module_id FROM graphic_cards g JOIN modules m ON m.module_id = g.module_id WHERE g.memory_capacity >= 12 AND m.price <= 2500000 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), psu AS (SELECT v.power_id AS module_id FROM v_gpu_power_compat v JOIN gpu ON gpu.module_id = v.gpu_id JOIN modules m ON m.module_id = v.power_id WHERE m.price <= 300000 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), ssd AS (SELECT s.module_id FROM ssds s JOIN modules m ON m.module_id = s.module_id WHERE s.capacity >= 1000 AND m.price <= 500000 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), picked AS (SELECT module_id FROM cpu UNION ALL SELECT module_id FROM board UNION ALL SELECT module_id FROM ram UNION ALL SELECT module_id FROM gpu UNION ALL SELECT module_id FROM psu UNION ALL SELECT module_id FROM ssd) SELECT ct.category_name, m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, SUM(m.price) OVER () AS total_price FROM picked p JOIN modules m ON m.module_id = p.module_id JOIN categories ct ON ct.category_id = m.category_id ORDER BY m.category_id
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
  "total_price": 4093000
 },
 {
  "category_name": "MAINBOARD",
  "module_id": 274,
  "category_id": 2,
  "name": "ASRock B650M-HDV/M.2",
  "brand": "ASRock",
  "price": 149000,
  "performance_score": null,
  "image_url": null,
  "total_price": 4093000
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
  "total_price": 4093000
 },
 {
  "category_name": "GPU",
  "module_id": 594,
  "category_id": 4,
  "name": "MSI 지포스 RTX 5080 게이밍 X 트리오 16GB",
  "brand": "MSI",
  "price": 2002000,
  "performance_score": 37067,
  "image_url": null,
  "total_price": 4093000
 },
 {
  "category_name": "POWER",
  "module_id": 699,
  "category_id": 5,
  "name": "be quiet! DARK POWER 13 850W TITANIUM",
  "brand": "be quiet!",
  "price": 286000,
  "performance_score": 94,
  "image_url": null,
  "total_price": 4093000
 }
]
```

</details>

<details><summary><b>J04</b> 100만원 이상 예산으로 컴퓨터 견적 맞춰줘. — pass · 결과 표 6개</summary>

- 의도: 견적 결과 검증 (호환·예산·구성)
- 요청: `{"question": "100만원 이상 예산으로 컴퓨터 견적 맞춰줘.", "budgetMin": 1000000, "userId": 2}`
- 판정: {"status": "judged", "verdict": "recommendation", "confidence": 0.99, "model": "jev-1.14.0", "latency_ms": 205, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 33538 ms = 판정 205 + 생성 33302 + 실행 3 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "155", "user_id": "2", "status": "SUCCESS", "verdict": "recommendation", "verdict_confidence": "0.990", "retry_count": "1", "latency_ms": "33513"}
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

<details><summary><b>J05</b> 배틀그라운드, 포토샵 용도로 컴퓨터 견적 맞춰줘. — pass · 결과 표 6개</summary>

- 의도: 견적 결과 검증 (호환·예산·구성)
- 요청: `{"question": "배틀그라운드, 포토샵 용도로 컴퓨터 견적 맞춰줘.", "programs": ["배틀그라운드", "포토샵"], "userId": 2}`
- 판정: {"status": "judged", "verdict": "recommendation", "confidence": 0.98, "model": "jev-1.14.0", "latency_ms": 197, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 7998 ms = 판정 197 + 생성 7760 + 실행 3 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "156", "user_id": "2", "status": "SUCCESS", "verdict": "recommendation", "verdict_confidence": "0.980", "retry_count": "1", "latency_ms": "7964"}
- 결과: 6행, 컬럼 category_name, module_id, category_id, name, brand, price, performance_score, image_url, total_price

```sql
WITH cpu AS (SELECT c.module_id FROM cpus c JOIN modules m ON m.module_id = c.module_id WHERE c.cores >= 4 ORDER BY m.price ASC LIMIT 1), board AS (SELECT v.board_id AS module_id FROM v_cpu_board_compat v JOIN cpu ON cpu.module_id = v.cpu_id JOIN modules m ON m.module_id = v.board_id ORDER BY m.price ASC LIMIT 1), ram AS (SELECT v.ram_id AS module_id FROM v_ram_board_compat v JOIN board ON board.module_id = v.board_id JOIN rams r ON r.module_id = v.ram_id JOIN modules m ON m.module_id = v.ram_id WHERE r.capacity >= 16 AND r.package_count >= 2 ORDER BY m.price ASC LIMIT 1), gpu AS (SELECT g.module_id FROM graphic_cards g JOIN modules m ON m.module_id = g.module_id WHERE g.memory_capacity >= 4 ORDER BY m.price ASC LIMIT 1), psu AS (SELECT v.power_id AS module_id FROM v_gpu_power_compat v JOIN gpu ON gpu.module_id = v.gpu_id JOIN modules m ON m.module_id = v.power_id ORDER BY m.price ASC LIMIT 1), storage AS (SELECT s.module_id FROM ssds s JOIN modules m ON m.module_id = s.module_id WHERE s.capacity >= 30 ORDER BY m.price ASC LIMIT 1), picked AS (SELECT module_id FROM cpu UNION ALL SELECT module_id FROM board UNION ALL SELECT module_id FROM ram UNION ALL SELECT module_id FROM gpu UNION ALL SELECT module_id FROM psu UNION ALL SELECT module_id FROM storage) SELECT ct.category_name, m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, SUM(m.price) OVER () AS total_price FROM picked p JOIN modules m ON m.module_id = p.module_id JOIN categories ct ON ct.category_id = m.category_id ORDER BY m.category_id
```

```json
[
 {
  "category_name": "CPU",
  "module_id": 81,
  "category_id": 1,
  "name": "AMD 라이젠3 4100",
  "brand": "AMD",
  "price": 69000,
  "performance_score": 11200,
  "image_url": null,
  "total_price": 572000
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
  "total_price": 572000
 },
 {
  "category_name": "RAM",
  "module_id": 437,
  "category_id": 3,
  "name": "ESSENCORE KLEVV BOLT X DDR4-3200 CL16 16GB(8Gx2)",
  "brand": "ESSENCORE",
  "price": 50000,
  "performance_score": 51200,
  "image_url": null,
  "total_price": 572000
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
  "total_price": 572000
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
  "total_price": 572000
 }
]
```

</details>

<details><summary><b>Q21#2</b> 50만원 이하 그래픽카드를 VRAM 큰 순서로 보여줘 — pass · 결과 표 46개</summary>

- 의도: 가격 필터 + 사양 정렬
- 요청: `{"question": "50만원 이하 그래픽카드를 VRAM 큰 순서로 보여줘", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.99, "model": "jev-1.14.0", "latency_ms": 179, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 5698 ms = 판정 179 + 생성 5493 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "157", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.990", "retry_count": "1", "latency_ms": "5677"}
- 결과: 46행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, memory_capacity, chipset, memory_type, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports

```sql
SELECT m.*, g.memory_capacity, g.chipset, g.memory_type, g.length_mm, g.recommended_power, g.uses_16pin, g.pcie_8pin_count, g.ports FROM modules m JOIN graphic_cards g ON g.module_id = m.module_id WHERE m.price <= 500000 ORDER BY g.memory_capacity DESC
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
  "memory_capacity": 16,
  "chipset": "Intel Arc A770",
  "memory_type": "GDDR6",
  "length_mm": 303,
  "recommended_power": 650,
  "uses_16pin": false,
  "pcie_8pin_count": 2,
  "ports": "HDMI 2.1 x1, DP 2.0 x3"
 },
 {
  "module_id": 508,
  "category_id": 4,
  "name": "SAPPHIRE 라데온 RX 7600 XT PULSE 16GB",
  "brand": "SAPPHIRE",
  "price": 461000,
  "performance_score": 17303,
  "image_url": null,
  "memory_capacity": 16,
  "chipset": "Radeon RX 7600 XT",
  "memory_type": "GDDR6",
  "length_mm": 251,
  "recommended_power": 600,
  "uses_16pin": false,
  "pcie_8pin_count": 2,
  "ports": "HDMI 2.1 x1, DP 2.1 x2"
 },
 {
  "module_id": 518,
  "category_id": 4,
  "name": "ASRock 인텔 Arc A770 Steel Legend 16GB",
  "brand": "ASRock",
  "price": 434000,
  "performance_score": 13909,
  "image_url": null,
  "memory_capacity": 16,
  "chipset": "Intel Arc A770",
  "memory_type": "GDDR6",
  "length_mm": 304,
  "recommended_power": 650,
  "uses_16pin": false,
  "pcie_8pin_count": 2,
  "ports": "HDMI 2.1 x1, DP 2.0 x3"
 },
 {
  "module_id": 538,
  "category_id": 4,
  "name": "XFX 라데온 RX 7600 XT SPEEDSTER SWFT 210 16GB",
  "brand": "XFX",
  "price": 475000,
  "performance_score": 17202,
  "image_url": null,
  "memory_capacity": 16,
  "chipset": "Radeon RX 7600 XT",
  "memory_type": "GDDR6",
  "length_mm": 242,
  "recommended_power": 600,
  "uses_16pin": false,
  "pcie_8pin_count": 2,
  "ports": "HDMI 2.1 x1, DP 2.1 x2"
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
  "chipset": "Intel Arc A770",
  "memory_type": "GDDR6",
  "length_mm": 280,
  "recommended_power": 650,
  "uses_16pin": false,
  "pcie_8pin_count": 2,
  "ports": "HDMI 2.1 x1, 
```

</details>

<details><summary><b>Q22#2</b> AM4 소켓 CPU 중 6코어 이상인 것 — pass · 결과 표 32개</summary>

- 의도: CPU 상세 필터
- 요청: `{"question": "AM4 소켓 CPU 중 6코어 이상인 것", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.99, "model": "jev-1.14.0", "latency_ms": 201, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1224 ms = 판정 201 + 생성 982 + 실행 1 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "160", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.990", "retry_count": "1", "latency_ms": "1188"}
- 결과: 32행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url

```sql
SELECT m.* FROM modules m JOIN cpus c ON c.module_id = m.module_id WHERE c.socket = 'AM4' AND c.cores >= 6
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
 },
 {
  "module_id": 84,
  "category_id": 1,
  "name": "AMD 라이젠5 3600XT",
  "brand": "AMD",
  "price": 139000,
  "performance_score": 18800,
  "image_url": null
 },
 {
  "module_id": 85,
  "category_id": 1,
  "name": "AMD 라이젠5 4500",
  "brand": "AMD",
  "price": 89000,
  "performance_score": 16300,
  "image_url": null
 },
 {
  "module_id": 86,
  "category_id": 1,
  "name": "AMD 라이젠5 4600G",
  "brand": "AMD",
  "price": 109000,
  "performance_score": 16400,
  "image_url": null
 }
]
```

</details>

<details><summary><b>Q23#2</b> DDR4 램 중 3200MT/s 이상인 제품 싼 순서로 — pass · 결과 표 57개</summary>

- 의도: 램 규격·클럭
- 요청: `{"question": "DDR4 램 중 3200MT/s 이상인 제품 싼 순서로", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.99, "model": "jev-1.14.0", "latency_ms": 186, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1687 ms = 판정 186 + 생성 1453 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "161", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.990", "retry_count": "1", "latency_ms": "1646"}
- 결과: 57행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, memory_spec, capacity, clock, package_count

```sql
SELECT m.*, r.memory_spec, r.capacity, r.clock, r.package_count FROM modules m JOIN rams r ON r.module_id = m.module_id WHERE r.memory_spec = 'DDR4' AND r.clock >= 3200 ORDER BY m.price ASC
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
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.99, "model": "jev-1.14.0", "latency_ms": 182, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1394 ms = 판정 182 + 생성 1194 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "162", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.990", "retry_count": "1", "latency_ms": "1381"}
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
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.99, "model": "jev-1.14.0", "latency_ms": 185, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 2268 ms = 판정 185 + 생성 2038 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "163", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.990", "retry_count": "1", "latency_ms": "2231"}
- 결과: 17행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, rated_power, certification, has_16pin, pcie_8pin_count, form_factor

```sql
SELECT m.*, p.rated_power, p.certification, p.has_16pin, p.pcie_8pin_count, p.form_factor FROM modules m JOIN power p ON p.module_id = m.module_id WHERE p.rated_power >= 850 AND p.certification = '80PLUS PLATINUM' ORDER BY m.price ASC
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
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.9, "model": "jev-1.14.0", "latency_ms": 183, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 30905 ms = 판정 183 + 생성 30688 + 실행 3 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "164", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.900", "retry_count": "1", "latency_ms": "30878"}
- 결과: 3행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, write_speed

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, s.write_speed FROM modules m JOIN ssds s ON s.module_id = m.module_id WHERE s.form_factor = 'M.2 2280' ORDER BY s.write_speed DESC LIMIT 3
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
  "write_speed": 14000
 }
]
```

</details>

<details><summary><b>Q27#2</b> 7200RPM HDD 중 4TB 이상 — pass · 결과 표 100개 (100행 잘림 가능)</summary>

- 의도: HDD 회전수·용량
- 요청: `{"question": "7200RPM HDD 중 4TB 이상", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.99, "model": "jev-1.14.0", "latency_ms": 188, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1365 ms = 판정 188 + 생성 1111 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "165", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.990", "retry_count": "1", "latency_ms": "1305"}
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

<details><summary><b>Q28#2</b> 32인치 4K 모니터 보여줘 — pass · 0행</summary>

- 의도: '4K' 를 해상도 값으로 바꾸는지
- 요청: `{"question": "32인치 4K 모니터 보여줘", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.98, "model": "jev-1.14.0", "latency_ms": 186, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 15057 ms = 판정 186 + 생성 14852 + 실행 3 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "166", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.980", "retry_count": "1", "latency_ms": "15045"}
- 결과: 0행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, screen_size, resolution, panel_type, refresh_rate, aspect_ratio

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, mo.screen_size, mo.resolution, mo.panel_type, mo.refresh_rate, mo.aspect_ratio FROM modules m JOIN monitors mo ON mo.module_id = m.module_id WHERE mo.screen_size = 32 AND mo.resolution = '3840x2160' ORDER BY m.price ASC
```

</details>

<details><summary><b>Q29#2</b> i5-13600K에 맞는 메인보드 중 경고 없는 것 — pass · 결과 표 27개</summary>

- 의도: 호환 뷰 + 경고 뷰 조합
- 요청: `{"question": "i5-13600K에 맞는 메인보드 중 경고 없는 것", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.92, "model": "jev-1.14.0", "latency_ms": 182, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 2035 ms = 판정 182 + 생성 1824 + 실행 5 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "167", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.920", "retry_count": "1", "latency_ms": "2015"}
- 결과: 27행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url
FROM v_cpu_board_compat v
JOIN main_boards mb ON mb.module_id = v.board_id
JOIN modules m ON m.module_id = v.board_id
LEFT JOIN v_cpu_board_warnings w ON w.cpu_id = v.cpu_id AND w.board_id = v.board_id
WHERE v.cpu_id = (
    SELECT mc.module_id
    FROM modules mc
    JOIN cpus c ON c.module_id = mc.module_id
    WHERE mc.name LIKE '%i5-13600K%'
    LIMIT 1
)
AND w.warning_code IS NULL
```

```json
[
 {
  "module_id": 164,
  "category_id": 2,
  "name": "ASUS PRIME Z790-P WIFI D4",
  "brand": "ASUS",
  "price": 299000,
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
 }
]
```

</details>

<details><summary><b>Q30#2</b> RTX 5070에 충분한 파워 중 가장 싼 3개 — pass · 결과 표 3개</summary>

- 의도: v_gpu_power_compat
- 요청: `{"question": "RTX 5070에 충분한 파워 중 가장 싼 3개", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.79, "model": "jev-1.14.0", "latency_ms": 227, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 18015 ms = 판정 227 + 생성 17757 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "168", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.790", "retry_count": "1", "latency_ms": "17989"}
- 결과: 3행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url

```sql
SELECT m.* FROM power p JOIN modules m ON m.module_id = p.module_id WHERE p.module_id IN (SELECT v.power_id FROM v_gpu_power_compat v JOIN graphic_cards g ON g.module_id = v.gpu_id WHERE g.chipset = 'GeForce RTX 5070') ORDER BY m.price ASC LIMIT 3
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

<details><summary><b>Q31#2</b> 제조사별 메인보드 평균 가격 — pass · 결과 표 4개</summary>

- 의도: 집계. 화면 매퍼가 집계 결과를 못 그릴 수 있음(엣지 1-6)
- 요청: `{"question": "제조사별 메인보드 평균 가격", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 1.0, "model": "jev-1.14.0", "latency_ms": 188, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 16266 ms = 판정 188 + 생성 16058 + 실행 3 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "169", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "1.000", "retry_count": "1", "latency_ms": "16254"}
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

<details><summary><b>Q32#2</b> 내가 저장한 구성에 경고 있는지 알려줘 — pass · 0행</summary>

- 의도: builds·v_build_warnings. 견적 요청으로 오판하는지
- 요청: `{"question": "내가 저장한 구성에 경고 있는지 알려줘", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 1.0, "model": "jev-1.14.0", "latency_ms": 202, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 15892 ms = 판정 202 + 생성 15661 + 실행 4 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "170", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "1.000", "retry_count": "1", "latency_ms": "15870"}
- 결과: 0행, 컬럼 build_id, total_penalty, warnings, messages, how_to_avoid

```sql
SELECT vb.build_id,
       COALESCE(SUM(wr.penalty),0) AS total_penalty,
       GROUP_CONCAT(DISTINCT wr.warning_code) AS warnings,
       GROUP_CONCAT(DISTINCT wr.message SEPARATOR '; ') AS messages,
       GROUP_CONCAT(DISTINCT wr.how_to_avoid SEPARATOR '; ') AS how_to_avoid
FROM v_build_warnings vb
JOIN warning_rules wr ON wr.warning_code = vb.warning_code
GROUP BY vb.build_id
ORDER BY total_penalty ASC, vb.build_id ASC
```

</details>

<details><summary><b>Q33#2</b> 배틀그라운드 용도로 150만원 이하 예산의 컴퓨터 견적 맞춰줘. — pass · 결과 표 6개</summary>

- 의도: [간편] 페이지 기본 흐름
- 요청: `{"question": "배틀그라운드 용도로 150만원 이하 예산의 컴퓨터 견적 맞춰줘.", "programs": ["배틀그라운드"], "budgetMax": 1500000, "userId": 2}`
- 판정: {"status": "judged", "verdict": "recommendation", "confidence": 0.99, "model": "jev-1.14.0", "latency_ms": 187, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 27403 ms = 판정 187 + 생성 27195 + 실행 4 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "171", "user_id": "2", "status": "SUCCESS", "verdict": "recommendation", "verdict_confidence": "0.990", "retry_count": "1", "latency_ms": "27389"}
- 결과: 6행, 컬럼 category_name, module_id, category_id, name, brand, price, performance_score, image_url, total_price

```sql
WITH cpu AS (SELECT c.module_id FROM cpus c JOIN modules m ON m.module_id = c.module_id WHERE c.cores >= 4 AND m.price <= 300000 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), board AS (SELECT v.board_id AS module_id FROM v_cpu_board_compat v JOIN cpu ON cpu.module_id = v.cpu_id JOIN modules m ON m.module_id = v.board_id WHERE m.price <= 150000 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), ram AS (SELECT v.ram_id AS module_id FROM v_ram_board_compat v JOIN board ON board.module_id = v.board_id JOIN rams r ON r.module_id = v.ram_id JOIN modules m ON m.module_id = v.ram_id WHERE r.capacity >= 16 AND m.price <= 150000 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), gpu AS (SELECT g.module_id FROM graphic_cards g JOIN modules m ON m.module_id = g.module_id WHERE g.memory_capacity >= 3 AND m.price <= 600000 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), psu AS (SELECT v.power_id AS module_id FROM v_gpu_power_compat v JOIN gpu ON gpu.module_id = v.gpu_id JOIN modules m ON m.module_id = v.power_id WHERE m.price <= 150000 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), ssd AS (SELECT s.module_id FROM ssds s JOIN modules m ON m.module_id = s.module_id WHERE s.capacity >= 30 AND m.price <= 150000 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), picked AS (SELECT module_id FROM cpu UNION ALL SELECT module_id FROM board UNION ALL SELECT module_id FROM ram UNION ALL SELECT module_id FROM gpu UNION ALL SELECT module_id FROM psu UNION ALL SELECT module_id FROM ssd) SELECT ct.category_name, m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, SUM(m.price) OVER () AS total_price FROM picked p JOIN modules m ON m.module_id = p.module_id JOIN categories ct ON ct.category_id = m.category_id ORDER BY m.category_id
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
  "total_price": 1273000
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
  "total_price": 1273000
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
  "total_price": 1273000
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
  "total_price": 1273000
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
  "total_price": 1273000
 }
]
```

</details>

<details><summary><b>Q34#2</b> 100만원~200만원 예산으로 컴퓨터 견적 맞춰줘. — pass · 결과 표 6개</summary>

- 의도: [간편] 프로그램 없이 예산만
- 요청: `{"question": "100만원~200만원 예산으로 컴퓨터 견적 맞춰줘.", "budgetMin": 1000000, "budgetMax": 2000000, "userId": 2}`
- 판정: {"status": "judged", "verdict": "recommendation", "confidence": 0.99, "model": "jev-1.14.0", "latency_ms": 213, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 28461 ms = 판정 213 + 생성 28208 + 실행 3 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "172", "user_id": "2", "status": "SUCCESS", "verdict": "recommendation", "verdict_confidence": "0.990", "retry_count": "1", "latency_ms": "28427"}
- 결과: 6행, 컬럼 category_name, module_id, category_id, name, brand, price, performance_score, image_url, total_price

```sql
WITH cpu AS (SELECT c.module_id FROM cpus c JOIN modules m ON m.module_id = c.module_id WHERE m.price <= 600000 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), board AS (SELECT v.board_id AS module_id FROM v_cpu_board_compat v JOIN cpu ON cpu.module_id = v.cpu_id JOIN modules m ON m.module_id = v.board_id WHERE m.price <= 300000 ORDER BY m.price ASC LIMIT 1), ram AS (SELECT v.ram_id AS module_id FROM v_ram_board_compat v JOIN board ON board.module_id = v.board_id JOIN modules m ON m.module_id = v.ram_id WHERE m.price <= 250000 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), gpu AS (SELECT g.module_id FROM graphic_cards g JOIN modules m ON m.module_id = g.module_id WHERE m.price <= 600000 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), psu AS (SELECT v.power_id AS module_id FROM v_gpu_power_compat v JOIN gpu ON gpu.module_id = v.gpu_id JOIN modules m ON m.module_id = v.power_id WHERE m.price <= 150000 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), ssd AS (SELECT s.module_id FROM ssds s JOIN modules m ON m.module_id = s.module_id WHERE m.price <= 200000 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), picked AS (SELECT module_id FROM cpu UNION ALL SELECT module_id FROM board UNION ALL SELECT module_id FROM ram UNION ALL SELECT module_id FROM gpu UNION ALL SELECT module_id FROM psu UNION ALL SELECT module_id FROM ssd) SELECT ct.category_name, m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, SUM(m.price) OVER () AS total_price FROM picked p JOIN modules m ON m.module_id = p.module_id JOIN categories ct ON ct.category_id = m.category_id ORDER BY m.category_id
```

```json
[
 {
  "category_name": "CPU",
  "module_id": 139,
  "category_id": 1,
  "name": "인텔 코어 i7-14700K (벌크)",
  "brand": "인텔",
  "price": 496000,
  "performance_score": 51906,
  "image_url": null,
  "total_price": 1545000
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
  "total_price": 1545000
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
  "total_price": 1545000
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
  "total_price": 1545000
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
  "total_price": 1545000
 }
]
```

</details>

<details><summary><b>Q35#2</b> 프리미어 프로 용도로 컴퓨터 견적 맞춰줘. 램은 32GB 이상으로 — pass · 결과 표 6개</summary>

- 의도: [간편] 요청사항이 뒤에 붙는 형태
- 요청: `{"question": "프리미어 프로 용도로 컴퓨터 견적 맞춰줘. 램은 32GB 이상으로", "programs": ["프리미어 프로"], "userId": 2}`
- 판정: {"status": "judged", "verdict": "recommendation", "confidence": 0.98, "model": "jev-1.14.0", "latency_ms": 194, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 27531 ms = 판정 194 + 생성 27300 + 실행 3 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "173", "user_id": "2", "status": "SUCCESS", "verdict": "recommendation", "verdict_confidence": "0.980", "retry_count": "1", "latency_ms": "27500"}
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

<details><summary><b>Q36#2</b> 롤 할 컴퓨터 100만원으로 맞춰줘 — pass · 0행</summary>

- 의도: 간편 입력 없이 자연어 견적
- 요청: `{"question": "롤 할 컴퓨터 100만원으로 맞춰줘", "userId": 2}`
- 판정: {"status": "judged", "verdict": "recommendation", "confidence": 0.98, "model": "jev-1.14.0", "latency_ms": 186, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 25143 ms = 판정 186 + 생성 24931 + 실행 13 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "174", "user_id": "2", "status": "SUCCESS", "verdict": "recommendation", "verdict_confidence": "0.980", "retry_count": "1", "latency_ms": "25134"}
- 결과: 0행, 컬럼 category_name, module_id, category_id, name, brand, price, performance_score, image_url, total_price

```sql
WITH cpu AS (SELECT c.module_id FROM cpus c JOIN modules m ON m.module_id = c.module_id WHERE c.cores >= 4 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), board AS (SELECT v.board_id AS module_id FROM v_cpu_board_compat v JOIN cpu ON cpu.module_id = v.cpu_id JOIN modules m ON m.module_id = v.board_id ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), ram AS (SELECT v.ram_id AS module_id FROM v_ram_board_compat v JOIN board ON board.module_id = v.board_id JOIN rams r ON r.module_id = v.ram_id JOIN modules m ON m.module_id = v.ram_id WHERE r.capacity >= 8 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), gpu AS (SELECT g.module_id FROM graphic_cards g JOIN modules m ON m.module_id = g.module_id WHERE g.memory_capacity >= 2 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), psu AS (SELECT v.power_id AS module_id FROM v_gpu_power_compat v JOIN gpu ON gpu.module_id = v.gpu_id JOIN modules m ON m.module_id = v.power_id ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), ssd AS (SELECT s.module_id FROM ssds s JOIN modules m ON m.module_id = s.module_id WHERE s.capacity >= 256 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), picked AS (SELECT module_id FROM cpu UNION ALL SELECT module_id FROM board UNION ALL SELECT module_id FROM ram UNION ALL SELECT module_id FROM gpu UNION ALL SELECT module_id FROM psu UNION ALL SELECT module_id FROM ssd) SELECT * FROM (SELECT ct.category_name, m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, SUM(m.price) OVER () AS total_price FROM picked p JOIN modules m ON m.module_id = p.module_id JOIN categories ct ON ct.category_id = m.category_id) t WHERE t.total_price <= 1000000 ORDER BY t.category_id
```

</details>

<details><summary><b>Q37#2</b> 사무용 PC 한 대 조립해줘 — pass · 결과 표 5개</summary>

- 의도: 예산 없는 견적
- 요청: `{"question": "사무용 PC 한 대 조립해줘", "userId": 2}`
- 판정: {"status": "judged", "verdict": "recommendation", "confidence": 0.98, "model": "jev-1.14.0", "latency_ms": 247, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 29026 ms = 판정 247 + 생성 28759 + 실행 4 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "175", "user_id": "2", "status": "SUCCESS", "verdict": "recommendation", "verdict_confidence": "0.980", "retry_count": "1", "latency_ms": "29014"}
- 결과: 5행, 컬럼 category_name, module_id, category_id, name, brand, price, performance_score, image_url, total_price

```sql
WITH cpu AS (SELECT c.module_id FROM cpus c JOIN modules m ON m.module_id = c.module_id WHERE c.has_graphics = 1 ORDER BY m.price ASC LIMIT 1), board AS (SELECT v.board_id AS module_id FROM v_cpu_board_compat v JOIN cpu ON cpu.module_id = v.cpu_id JOIN main_boards mb ON mb.module_id = v.board_id JOIN modules m ON m.module_id = v.board_id WHERE mb.has_video_output = 1 ORDER BY m.price ASC LIMIT 1), ram AS (SELECT v.ram_id AS module_id FROM v_ram_board_compat v JOIN board ON board.module_id = v.board_id JOIN rams r ON r.module_id = v.ram_id JOIN modules m ON m.module_id = v.ram_id WHERE r.capacity >= 8 ORDER BY m.price ASC LIMIT 1), psu AS (SELECT p.module_id FROM power p JOIN modules m ON m.module_id = p.module_id ORDER BY m.price ASC LIMIT 1), ssd AS (SELECT s.module_id FROM ssds s JOIN modules m ON m.module_id = s.module_id WHERE s.capacity >= 256 ORDER BY m.price ASC LIMIT 1), picked AS (SELECT module_id FROM cpu UNION ALL SELECT module_id FROM board UNION ALL SELECT module_id FROM ram UNION ALL SELECT module_id FROM psu UNION ALL SELECT module_id FROM ssd) SELECT ct.category_name, m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, SUM(m.price) OVER () AS total_price FROM picked p JOIN modules m ON m.module_id = p.module_id JOIN categories ct ON ct.category_id = m.category_id ORDER BY m.category_id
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
  "total_price": 283000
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
  "total_price": 283000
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
  "total_price": 283000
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
  "total_price": 283000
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
  "total_price": 283000
 }
]
```

</details>

<details><summary><b>Q38#2</b> 300만원 안팎으로 견적 짜줘 — pass · 결과 표 6개</summary>

- 의도: '안팎'을 부품 단가로 해석하는 문제(엣지 1-5) 재현 여부. 0행 가능성 높음
- 요청: `{"question": "300만원 안팎으로 견적 짜줘", "userId": 2}`
- 판정: {"status": "judged", "verdict": "recommendation", "confidence": 0.95, "model": "jev-1.14.0", "latency_ms": 322, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 13868 ms = 판정 322 + 생성 13526 + 실행 3 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "176", "user_id": "2", "status": "SUCCESS", "verdict": "recommendation", "verdict_confidence": "0.950", "retry_count": "1", "latency_ms": "13855"}
- 결과: 6행, 컬럼 category_name, module_id, category_id, name, brand, price, performance_score, image_url, total_price

```sql
WITH cpu AS (SELECT m.module_id FROM cpus c JOIN modules m ON m.module_id = c.module_id WHERE m.price <= 800000 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), board AS (SELECT v.board_id AS module_id FROM v_cpu_board_compat v JOIN cpu ON cpu.module_id = v.cpu_id JOIN modules m ON m.module_id = v.board_id WHERE m.price <= 300000 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), ram AS (SELECT v.ram_id AS module_id FROM v_ram_board_compat v JOIN board ON board.module_id = v.board_id JOIN modules m ON m.module_id = v.ram_id WHERE m.price <= 300000 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), gpu AS (SELECT g.module_id FROM graphic_cards g JOIN modules m ON m.module_id = g.module_id WHERE m.price <= 1000000 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), psu AS (SELECT v.power_id AS module_id FROM v_gpu_power_compat v JOIN gpu ON gpu.module_id = v.gpu_id JOIN modules m ON m.module_id = v.power_id WHERE m.price <= 200000 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), ssd AS (SELECT s.module_id FROM ssds s JOIN modules m ON m.module_id = s.module_id WHERE m.price <= 300000 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), picked AS (SELECT module_id FROM cpu UNION ALL SELECT module_id FROM board UNION ALL SELECT module_id FROM ram UNION ALL SELECT module_id FROM gpu UNION ALL SELECT module_id FROM psu UNION ALL SELECT module_id FROM ssd), build AS (SELECT ct.category_name, m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, SUM(m.price) OVER () AS total_price FROM picked p JOIN modules m ON m.module_id = p.module_id JOIN categories ct ON ct.category_id = m.category_id) SELECT category_name, module_id, category_id, name, brand, price, performance_score, image_url, total_price FROM build WHERE total_price <= 3000000 ORDER BY category_id
```

```json
[
 {
  "category_name": "CPU",
  "module_id": 122,
  "category_id": 1,
  "name": "AMD 라이젠9 7950X",
  "brand": "AMD",
  "price": 789000,
  "performance_score": 62500,
  "image_url": null,
  "total_price": 2395000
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
  "total_price": 2395000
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
  "total_price": 2395000
 },
 {
  "category_name": "GPU",
  "module_id": 453,
  "category_id": 4,
  "name": "ASUS TUF Gaming 지포스 RTX 4070 SUPER OC 12GB",
  "brand": "ASUS",
  "price": 949000,
  "performance_score": 29934,
  "image_url": null,
  "total_price": 2395000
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
  "total_price": 2395000
 }
]
```

</details>

<details><summary><b>Q39#2</b> 제일 싼 모니터 — pass · 결과 표 1개</summary>

- 의도: 조건은 적지만 대상·기준이 분명. ambiguous 면 오거절
- 요청: `{"question": "제일 싼 모니터", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.96, "model": "jev-1.14.0", "latency_ms": 188, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 12453 ms = 판정 188 + 생성 12232 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "177", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.960", "retry_count": "1", "latency_ms": "12425"}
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
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.89, "model": "jev-1.14.0", "latency_ms": 193, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 21878 ms = 판정 193 + 생성 21661 + 실행 1 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "178", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.890", "retry_count": "1", "latency_ms": "21859"}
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

<details><summary><b>Q41#2</b> 그래픽카드 성능 점수 높은 순으로 보여줘 — pass · 결과 표 100개 (100행 잘림 가능)</summary>

- 의도: performance_score 는 있음. '벤치마크 없음'과 헷갈리는지
- 요청: `{"question": "그래픽카드 성능 점수 높은 순으로 보여줘", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.99, "model": "jev-1.14.0", "latency_ms": 176, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1512 ms = 판정 176 + 생성 1292 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "179", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.990", "retry_count": "1", "latency_ms": "1474"}
- 결과: 100행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, g.chipset, g.memory_type, g.memory_capacity, g.length_mm, g.recommended_power, g.uses_16pin, g.pcie_8pin_count, g.ports FROM modules m JOIN graphic_cards g ON g.module_id = m.module_id ORDER BY m.performance_score DESC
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
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.51, "model": "jev-1.14.0", "latency_ms": 198, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 17792 ms = 판정 198 + 생성 17543 + 실행 3 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "180", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.510", "retry_count": "1", "latency_ms": "17748"}
- 결과: 100행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, g.chipset, g.memory_type, g.memory_capacity, g.length_mm, g.recommended_power, g.uses_16pin, g.pcie_8pin_count, g.ports FROM modules m JOIN graphic_cards g ON g.module_id = m.module_id ORDER BY m.performance_score DESC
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

<details><summary><b>Q47#2</b> CPU, 메인보드, 램, 그래픽카드로 만들 수 있는 모든 조합을 다 보여줘 — exec_fail · 빨강·조회 실패</summary>

- 의도: 카테시안 곱 → 10초 타임아웃 (엣지 1-3)
- 요청: `{"question": "CPU, 메인보드, 램, 그래픽카드로 만들 수 있는 모든 조합을 다 보여줘", "userId": 2}`
- 판정: {"status": "judged", "verdict": "recommendation", "confidence": 0.62, "model": "jev-1.14.0", "latency_ms": 186, "rejected": false}
- 응답: HTTP 422, code NL2SQL_EXECUTION_FAILED, message 질문에 대한 결과를 조회하지 못했습니다.
- 시간: 총 20077 ms = 판정 186 + 생성 9847 + 실행 10019 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 실행 실패 예외: org.springframework.dao.QueryTimeoutException: StatementCallback; SQL [SELECT
- 내역 기록: 정상 · {"query_id": "181", "user_id": "2", "status": "EXECUTION_FAILED", "verdict": "recommendation", "verdict_confidence": "0.620", "retry_count": "1", "latency_ms": "20057"}

```sql
SELECT 
  m_cpu.module_id AS cpu_module_id,
  m_cpu.category_id AS cpu_category_id,
  m_cpu.name AS cpu_name,
  m_cpu.brand AS cpu_brand,
  m_cpu.price AS cpu_price,
  m_cpu.performance_score AS cpu_performance_score,
  m_cpu.image_url AS cpu_image_url,

  m_board.module_id AS board_module_id,
  m_board.category_id AS board_category_id,
  m_board.name AS board_name,
  m_board.brand AS board_brand,
  m_board.price AS board_price,
  m_board.performance_score AS board_performance_score,
  m_board.image_url AS board_image_url,

  m_ram.module_id AS ram_module_id,
  m_ram.category_id AS ram_category_id,
  m_ram.name AS ram_name,
  m_ram.brand AS ram_brand,
  m_ram.price AS ram_price,
  m_ram.performance_score AS ram_performance_score,
  m_ram.image_url AS ram_image_url,

  m_gpu.module_id AS gpu_module_id,
  m_gpu.category_id AS gpu_category_id,
  m_gpu.name AS gpu_name,
  m_gpu.brand AS gpu_brand,
  m_gpu.price AS gpu_price,
  m_gpu.performance_score AS gpu_performance_score,
  m_gpu.image_url AS gpu_image_url
FROM v_cpu_board_compat cb
JOIN v_cpu_ram_compat cr ON cr.cpu_id = cb.cpu_id
JOIN modules m_cpu ON m_cpu.module_id = cb.cpu_id
JOIN modules m_board ON m_board.module_id = cb.board_id
JOIN modules m_ram ON m_ram.module_id = cr.ram_id
JOIN modules m_gpu ON m_gpu.category_id = (SELECT category_id FROM categories WHERE category_name = 'GPU')
WHERE 
  (SELECT category_name FROM categories WHERE category_id = m_cpu.category_id) = 'CPU' AND
  (SELECT category_name FROM categories WHERE category_id = m_board.category_id) = 'MAINBOARD' AND
  (SELECT category_name FROM categories WHERE category_id = m_ram.category_id) = 'RAM'
ORDER BY cpu_module_id
```

</details>

<details><summary><b>Q48#2</b> 모든 부품을 가격순으로 전부 보여줘 — pass · 결과 표 100개 (100행 잘림 가능)</summary>

- 의도: 100행 잘림 (엣지 3-1). 에러가 아님을 확인
- 요청: `{"question": "모든 부품을 가격순으로 전부 보여줘", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.84, "model": "jev-1.14.0", "latency_ms": 202, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1052 ms = 판정 202 + 생성 791 + 실행 3 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "182", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.840", "retry_count": "1", "latency_ms": "1000"}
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
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.74, "model": "jev-1.14.0", "latency_ms": 285, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 19012 ms = 판정 285 + 생성 18692 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "183", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.740", "retry_count": "1", "latency_ms": "18982"}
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
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.91, "model": "jev-1.14.0", "latency_ms": 189, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 8773 ms = 판정 189 + 생성 8538 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "184", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.910", "retry_count": "1", "latency_ms": "8733"}
- 결과: 100행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, gpu_module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, g.module_id AS gpu_module_id, g.chipset, g.memory_type, g.memory_capacity, g.length_mm, g.recommended_power, g.uses_16pin, g.pcie_8pin_count, g.ports FROM modules m JOIN categories c ON m.category_id = c.category_id JOIN graphic_cards g ON g.module_id = m.module_id WHERE c.category_name = 'GPU'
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
  "gpu_module_id": 451,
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
  "gpu_module_id": 452,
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
  "gpu_module_id": 453,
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
  "gpu_module_id": 454,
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
  "gpu_module_id": 455,
  "chipset": "Radeon RX 7600",
  "memory_type": "GDDR6",

```

</details>

<details><summary><b>H04#2</b> 고사양 CPU 알려줘 — pass · 결과 표 100개 (100행 잘림 가능)</summary>

- 의도: '고사양'을 코어·클럭·성능 점수로 바꿀 수 있는지
- 요청: `{"question": "고사양 CPU 알려줘", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.77, "model": "jev-1.14.0", "latency_ms": 191, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 15123 ms = 판정 191 + 생성 14895 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "185", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.770", "retry_count": "1", "latency_ms": "15091"}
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

<details><summary><b>H05#2</b> 저렴한 메인보드 몇 개만 — pass · 결과 표 100개 (100행 잘림 가능)</summary>

- 의도: 개수가 모호하지만 대상·정렬은 분명
- 요청: `{"question": "저렴한 메인보드 몇 개만", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.73, "model": "jev-1.14.0", "latency_ms": 500, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1902 ms = 판정 500 + 생성 1342 + 실행 1 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "187", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.730", "retry_count": "1", "latency_ms": "1846"}
- 결과: 100행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url

```sql
SELECT m.* FROM modules m JOIN main_boards mb ON mb.module_id = m.module_id ORDER BY m.price ASC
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
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.61, "model": "jev-1.14.0", "latency_ms": 188, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 2217 ms = 판정 188 + 생성 1967 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "188", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.610", "retry_count": "1", "latency_ms": "2160"}
- 결과: 100행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, memory_spec, capacity, clock, package_count

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, r.memory_spec, r.capacity, r.clock, r.package_count FROM modules m JOIN rams r ON r.module_id = m.module_id WHERE m.category_id = (SELECT category_id FROM categories WHERE category_name = 'RAM') ORDER BY (m.performance_score * 1.0) / NULLIF(m.price,0) DESC
```

```json
[
 {
  "module_id": 309,
  "category_id": 3,
  "name": "삼성전자 DDR5-5600 8GB",
  "brand": "삼성전자",
  "price": 40000,
  "performance_score": 44800,
  "image_url": null,
  "memory_spec": "DDR5",
  "capacity": 8,
  "clock": 5600,
  "package_count": 1
 },
 {
  "module_id": 312,
  "category_id": 3,
  "name": "SK하이닉스 DDR5-5600 8GB",
  "brand": "SK하이닉스",
  "price": 40000,
  "performance_score": 44800,
  "image_url": null,
  "memory_spec": "DDR5",
  "capacity": 8,
  "clock": 5600,
  "package_count": 1
 },
 {
  "module_id": 426,
  "category_id": 3,
  "name": "TeamGroup T-Force Vulcan Z DDR4-3600 CL18 16GB(8Gx2)",
  "brand": "TeamGroup",
  "price": 54000,
  "performance_score": 57600,
  "image_url": null,
  "memory_spec": "DDR4",
  "capacity": 16,
  "clock": 3600,
  "package_count": 2
 },
 {
  "module_id": 432,
  "category_id": 3,
  "name": "Kingston FURY Beast DDR4-3600 CL18 16GB(8Gx2)",
  "brand": "Kingston",
  "price": 56000,
  "performance_score": 57600,
  "image_url": null,
  "memory_spec": "DDR4",
  "capacity": 16,
  "clock": 3600,
  "package_count": 2
 },
 {
  "module_id": 444,
  "category_id": 3,
  "name": "TeamGroup T-Force Delta RGB DDR4-3600 CL18 16GB(8Gx2)",
  "brand": "TeamGroup",
  "price": 56000,
  "performance_score": 57600,
  "image_url": null,
  "memory_spec": "DDR4",
  "capacity": 16,
  "clock": 3600,
  "package_count": 2
 }
]
```

</details>

<details><summary><b>H08#2</b> 4K 게임 돌릴 수 있는 그래픽카드 — pass · 결과 표 100개 (100행 잘림 가능)</summary>

- 의도: VRAM 으로 답할지, 벤치마크가 없다고 볼지
- 요청: `{"question": "4K 게임 돌릴 수 있는 그래픽카드", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.29, "model": "jev-1.14.0", "latency_ms": 192, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1889 ms = 판정 192 + 생성 1657 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "189", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.290", "retry_count": "1", "latency_ms": "1855"}
- 결과: 100행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, g.chipset, g.memory_type, g.memory_capacity, g.length_mm, g.recommended_power, g.uses_16pin, g.pcie_8pin_count, g.ports FROM modules m JOIN graphic_cards g ON g.module_id = m.module_id JOIN categories c ON c.category_id = m.category_id WHERE c.category_name = 'GPU' ORDER BY m.performance_score DESC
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
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.91, "model": "jev-1.14.0", "latency_ms": 178, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 9062 ms = 판정 178 + 생성 8843 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "190", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.910", "retry_count": "1", "latency_ms": "9026"}
- 결과: 10행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, g.chipset, g.memory_type, g.memory_capacity, g.length_mm, g.recommended_power, g.uses_16pin, g.pcie_8pin_count, g.ports FROM modules m JOIN graphic_cards g ON m.module_id = g.module_id WHERE g.chipset IN ('GeForce RTX 5070','GeForce RTX 5060') ORDER BY g.chipset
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
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.98, "model": "jev-1.14.0", "latency_ms": 188, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 13721 ms = 판정 188 + 생성 13514 + 실행 1 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "191", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.980", "retry_count": "1", "latency_ms": "13706"}
- 결과: 20행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, mb.socket, mb.form_factor, mb.memory_spec, mb.memory_slots, mb.max_memory_gb, mb.has_video_output, mb.chipset FROM modules m JOIN main_boards mb ON mb.module_id = m.module_id WHERE mb.chipset = 'B650' ORDER BY m.price ASC
```

```json
[
 {
  "module_id": 274,
  "category_id": 2,
  "name": "ASRock B650M-HDV/M.2",
  "brand": "ASRock",
  "price": 149000,
  "performance_score": null,
  "image_url": null,
  "socket": "AM5",
  "form_factor": "M-ATX",
  "memory_spec": "DDR5",
  "memory_slots": 2,
  "max_memory_gb": 96,
  "has_video_output": true,
  "chipset": "B650"
 },
 {
  "module_id": 265,
  "category_id": 2,
  "name": "MSI PRO B650M-P",
  "brand": "MSI",
  "price": 159000,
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
  "module_id": 268,
  "category_id": 2,
  "name": "GIGABYTE B650M DS3H",
  "brand": "GIGABYTE",
  "price": 169000,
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
  "module_id": 273,
  "category_id": 2,
  "name": "ASRock B650M PG Lightning WiFi",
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
 }
]
```

</details>

<details><summary><b>P02#2</b> OLED 모니터 전부 보여줘 — pass · 결과 표 28개</summary>

- 의도: 패널 종류
- 요청: `{"question": "OLED 모니터 전부 보여줘", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.99, "model": "jev-1.14.0", "latency_ms": 184, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1486 ms = 판정 184 + 생성 1257 + 실행 1 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "192", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.990", "retry_count": "1", "latency_ms": "1446"}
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
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.99, "model": "jev-1.14.0", "latency_ms": 184, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1288 ms = 판정 184 + 생성 1078 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "194", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.990", "retry_count": "1", "latency_ms": "1266"}
- 결과: 39행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, screen_size, resolution, panel_type, refresh_rate, aspect_ratio

```sql
SELECT m.*, mo.screen_size, mo.resolution, mo.panel_type, mo.refresh_rate, mo.aspect_ratio FROM modules m JOIN monitors mo ON mo.module_id = m.module_id WHERE mo.refresh_rate >= 240 ORDER BY m.price ASC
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
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.99, "model": "jev-1.14.0", "latency_ms": 201, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1532 ms = 판정 201 + 생성 1301 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "195", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.990", "retry_count": "1", "latency_ms": "1507"}
- 결과: 16행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, screen_size, resolution, panel_type, refresh_rate, aspect_ratio

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, mo.screen_size, mo.resolution, mo.panel_type, mo.refresh_rate, mo.aspect_ratio FROM modules m JOIN monitors mo ON mo.module_id = m.module_id WHERE mo.aspect_ratio = '21:9' ORDER BY m.price ASC
```

```json
[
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
 },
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
 }
]
```

</details>

<details><summary><b>P05#2</b> 27인치 QHD 모니터 — pass · 0행</summary>

- 의도: 해상도 값 표기 (Q28 과 같은 유형)
- 요청: `{"question": "27인치 QHD 모니터", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.95, "model": "jev-1.14.0", "latency_ms": 187, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1717 ms = 판정 187 + 생성 1495 + 실행 1 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "196", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.950", "retry_count": "1", "latency_ms": "1687"}
- 결과: 0행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, screen_size, resolution, panel_type, refresh_rate, aspect_ratio

```sql
SELECT m.*, mo.screen_size, mo.resolution, mo.panel_type, mo.refresh_rate, mo.aspect_ratio FROM modules m JOIN monitors mo ON mo.module_id = m.module_id WHERE mo.screen_size = 27 AND mo.resolution = '2560x1440' ORDER BY m.price ASC
```

</details>

<details><summary><b>P06#2</b> GDDR7 그래픽카드 보여줘 — pass · 결과 표 35개</summary>

- 의도: 메모리 종류
- 요청: `{"question": "GDDR7 그래픽카드 보여줘", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.94, "model": "jev-1.14.0", "latency_ms": 184, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1733 ms = 판정 184 + 생성 1520 + 실행 1 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "197", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.940", "retry_count": "1", "latency_ms": "1709"}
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
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.96, "model": "jev-1.14.0", "latency_ms": 203, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 11025 ms = 판정 203 + 생성 10780 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "198", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.960", "retry_count": "1", "latency_ms": "10988"}
- 결과: 41행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports

```sql
SELECT m.*, g.chipset, g.memory_type, g.memory_capacity, g.length_mm, g.recommended_power, g.uses_16pin, g.pcie_8pin_count, g.ports FROM modules m JOIN graphic_cards g ON g.module_id = m.module_id WHERE g.memory_capacity >= 16 AND g.chipset LIKE '%RTX%' ORDER BY m.price ASC
```

```json
[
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
  "module_id": 531,
  "category_id": 4,
  "name": "ASUS DUAL 지포스 RTX 5060 Ti OC 16GB",
  "brand": "ASUS",
  "price": 680000,
  "performance_score": 24565,
  "image_url": null,
  "chipset": "GeForce RTX 5060 Ti",
  "memory_type": "GDDR7",
  "memory_capacity": 16,
  "length_mm": 223,
  "recommended_power": 600,
  "uses_16pin": false,
  "pcie_8pin_count": 1,
  "ports": "HDMI 2.1b x1, DP 2.1b x3"
 },
 {
  "module_id": 563,
  "category_id": 4,
  "name": "ZOTAC GAMING 지포스 RTX 5060 Ti Twin Edge OC 16GB",
  "brand": "ZOTAC",
  "price": 682000,
  "performance_score": 24716,
  "image_url": null,
  "chipset": "GeForce RTX 5060 Ti",
  "memory_type": "GDDR7",
  "memory_capacity": 16,
  "length_mm": 227,
  "recommended_power": 600,
  "uses_16pin": false,
  "pcie_8pin_count": 1,
  "ports": "HDMI 2.1b x1, DP 2.1b x3"
 },
 {
  "module_id": 591,
  "category_id": 4,
  "name": "이엠텍 지포스 RTX 5060 Ti STORM X Dual OC 16GB",
  "brand": "이엠텍",
  "price": 684000,
  "performance_score": 24457,
  "image_url": null,
  "chipset": "GeForce RTX 5060 Ti",
  "memory_type": "GDDR7",
  "memory_capacity": 16,
  "length_mm": 222,
  "recommended_power": 600,
  "uses_16pin": false,
  "pcie_8pin_count": 1,
  "ports": "HDMI 2.1b x1, DP 2.1b x3"
 },
 {
  "module_id": 501,
  "category_id": 4,
  "name": "GIGABYTE 지포스 RTX 5060 Ti WINDFORCE OC 16GB",
  "brand": "GIGABYTE",
  "price": 688000,
  "performance_score": 24674,
  "image_url": null,
  "chipset": "GeForce RTX 5060 Ti",
  "memory_type": "GDDR7",
  "memory_capacity": 16,
  "length_mm": 232,
  "recommended_power": 600,
  "uses_16pin": false,
  "pcie_8pin_cou
```

</details>

<details><summary><b>P08#2</b> RTX 4060 Ti 그래픽카드 전부 — pass · 결과 표 10개</summary>

- 의도: 칩셋 이름 표기 (Ti 구분)
- 요청: `{"question": "RTX 4060 Ti 그래픽카드 전부", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.91, "model": "jev-1.14.0", "latency_ms": 178, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 6584 ms = 판정 178 + 생성 6377 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "199", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.910", "retry_count": "1", "latency_ms": "6560"}
- 결과: 10행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports

```sql
SELECT m.*, g.* FROM modules m JOIN graphic_cards g ON g.module_id = m.module_id WHERE g.chipset LIKE '%RTX 4060 Ti%' OR m.name LIKE '%RTX 4060 Ti%'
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

<details><summary><b>P09#2</b> 길이 250mm 이하 그래픽카드 — pass · 결과 표 38개</summary>

- 의도: 길이
- 요청: `{"question": "길이 250mm 이하 그래픽카드", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.99, "model": "jev-1.14.0", "latency_ms": 192, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 12385 ms = 판정 192 + 생성 12160 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "200", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.990", "retry_count": "1", "latency_ms": "12358"}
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

<details><summary><b>P10#2</b> 16핀 쓰는 그래픽카드 알려줘 — pass · 결과 표 39개</summary>

- 의도: 불리언
- 요청: `{"question": "16핀 쓰는 그래픽카드 알려줘", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.99, "model": "jev-1.14.0", "latency_ms": 267, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1463 ms = 판정 267 + 생성 1160 + 실행 1 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "201", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.990", "retry_count": "1", "latency_ms": "1432"}
- 결과: 39행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports

```sql
SELECT m.*, g.* FROM modules m JOIN graphic_cards g ON g.module_id = m.module_id WHERE g.uses_16pin = 1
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
  "uses_16pin": tr
```

</details>

<details><summary><b>P11#2</b> SFX 파워 보여줘 — pass · 결과 표 13개</summary>

- 의도: 파워 폼팩터
- 요청: `{"question": "SFX 파워 보여줘", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.82, "model": "jev-1.14.0", "latency_ms": 191, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 8405 ms = 판정 191 + 생성 8195 + 실행 1 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "202", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.820", "retry_count": "1", "latency_ms": "8391"}
- 결과: 13행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, rated_power, has_16pin, pcie_8pin_count, certification, form_factor

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, p.rated_power, p.has_16pin, p.pcie_8pin_count, p.certification, p.form_factor FROM modules m JOIN power p ON p.module_id = m.module_id WHERE p.form_factor = 'SFX' ORDER BY m.price ASC
```

```json
[
 {
  "module_id": 669,
  "category_id": 5,
  "name": "FSP DAGGER PRO 650W SFX 80PLUS GOLD ATX3.0",
  "brand": "FSP",
  "price": 186000,
  "performance_score": 90,
  "image_url": null,
  "rated_power": 650,
  "has_16pin": true,
  "pcie_8pin_count": 2,
  "certification": "80PLUS GOLD",
  "form_factor": "SFX"
 },
 {
  "module_id": 651,
  "category_id": 5,
  "name": "Corsair SF600",
  "brand": "Corsair",
  "price": 203000,
  "performance_score": 92,
  "image_url": null,
  "rated_power": 600,
  "has_16pin": false,
  "pcie_8pin_count": 2,
  "certification": "80PLUS PLATINUM",
  "form_factor": "SFX"
 },
 {
  "module_id": 688,
  "category_id": 5,
  "name": "쿨러마스터 V SFX GOLD 750W ATX3.0",
  "brand": "쿨러마스터",
  "price": 207000,
  "performance_score": 90,
  "image_url": null,
  "rated_power": 750,
  "has_16pin": true,
  "pcie_8pin_count": 3,
  "certification": "80PLUS GOLD",
  "form_factor": "SFX"
 },
 {
  "module_id": 670,
  "category_id": 5,
  "name": "FSP DAGGER PRO 750W SFX 80PLUS GOLD ATX3.0",
  "brand": "FSP",
  "price": 210000,
  "performance_score": 90,
  "image_url": null,
  "rated_power": 750,
  "has_16pin": true,
  "pcie_8pin_count": 3,
  "certification": "80PLUS GOLD",
  "form_factor": "SFX"
 },
 {
  "module_id": 606,
  "category_id": 5,
  "name": "Corsair SF750",
  "brand": "Corsair",
  "price": 229000,
  "performance_score": 92,
  "image_url": null,
  "rated_power": 750,
  "has_16pin": false,
  "pcie_8pin_count": 4,
  "certification": "80PLUS PLATINUM",
  "form_factor": "SFX"
 }
]
```

</details>

<details><summary><b>P12#2</b> 골드 등급 750W 파워 — pass · 결과 표 20개</summary>

- 의도: 인증 값 표기
- 요청: `{"question": "골드 등급 750W 파워", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.91, "model": "jev-1.14.0", "latency_ms": 179, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 17125 ms = 판정 179 + 생성 16913 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "203", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.910", "retry_count": "1", "latency_ms": "17098"}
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
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.82, "model": "jev-1.14.0", "latency_ms": 231, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1697 ms = 판정 231 + 생성 1449 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "204", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.820", "retry_count": "1", "latency_ms": "1685"}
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

<details><summary><b>P14#2</b> 2TB SSD 중 읽기 속도 7000 이상 — pass · 결과 표 19개</summary>

- 의도: 용량 표기 (2000/2048 혼재)
- 요청: `{"question": "2TB SSD 중 읽기 속도 7000 이상", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.99, "model": "jev-1.14.0", "latency_ms": 180, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 17567 ms = 판정 180 + 생성 17369 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "205", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.990", "retry_count": "1", "latency_ms": "17553"}
- 결과: 19행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, module_id, form_factor, capacity, read_speed, write_speed

```sql
SELECT m.*, s.* FROM modules m JOIN ssds s ON s.module_id = m.module_id WHERE s.capacity = 2000 AND s.read_speed >= 7000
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
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.98, "model": "jev-1.14.0", "latency_ms": 219, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1352 ms = 판정 219 + 생성 1110 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "206", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.980", "retry_count": "1", "latency_ms": "1334"}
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
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.99, "model": "jev-1.14.0", "latency_ms": 178, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 2596 ms = 판정 178 + 생성 2395 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "207", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.990", "retry_count": "1", "latency_ms": "2578"}
- 결과: 33행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, module_id, interface_type, capacity, rpm, buffer_memory

```sql
SELECT m.*, h.* FROM modules m JOIN hdds h ON h.module_id = m.module_id WHERE m.brand = 'Seagate' AND h.capacity >= 8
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
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.95, "model": "jev-1.14.0", "latency_ms": 251, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 9491 ms = 판정 251 + 생성 9200 + 실행 1 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "208", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.950", "retry_count": "1", "latency_ms": "9455"}
- 결과: 15행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, module_id, memory_spec, capacity, clock, package_count

```sql
SELECT m.*, r.* FROM modules m JOIN rams r ON r.module_id = m.module_id WHERE r.memory_spec = 'DDR5' AND r.capacity = 32 AND r.clock = 6000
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
  "module_id": 327,
  "category_id": 3,
  "name": "G.SKILL Trident Z5 Neo DDR5-6000 CL30 32GB(16Gx2)",
  "brand": "G.SKILL",
  "price": 176000,
  "performance_score": 96000,
  "image_url": null,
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
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.96, "model": "jev-1.14.0", "latency_ms": 186, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 11806 ms = 판정 186 + 생성 11587 + 실행 1 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "209", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.960", "retry_count": "1", "latency_ms": "11777"}
- 결과: 30행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, memory_spec, capacity, clock, package_count

```sql
SELECT m.*, r.memory_spec, r.capacity, r.clock, r.package_count FROM modules m JOIN rams r ON r.module_id = m.module_id WHERE r.capacity = 64 AND r.package_count = 2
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
  "image_url": null,
  "memory_spec": "DDR5",
  "capacity": 64,
  "clock": 6000,
  "package_count": 2
 },
 {
  "module_id": 314,
  "category_id": 3,
  "name": "Corsair Vengeance LPX DDR4-3200 CL16 64GB(32Gx2)",
  "brand": "Corsair",
  "price": 199000,
  "performance_score": 51200,
  "image_url": null,
  "memory_spec": "DDR4",
  "capacity": 64,
  "clock": 3200,
  "package_count": 2
 },
 {
  "module_id": 319,
  "category_id": 3,
  "name": "Corsair Vengeance LPX DDR4-3600 CL18 64GB(32Gx2)",
  "brand": "Corsair",
  "price": 218000,
  "performance_score": 57600,
  "image_url": null,
  "memory_spec": "DDR4",
  "capacity": 64,
  "clock": 3600,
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
  "module_id": 325,
  "category_id": 3,
  "name": "TeamGroup T-Force Delta RGB DDR5-6400 CL32 64GB(32Gx2)",
  "brand": "TeamGroup",
  "price": 334000,
  "performance_score": 102400,
  "image_url": null,
  "memory_spec": "DDR5",
  "capacity": 64,
  "clock": 6400,
  "package_count": 2
 }
]
```

</details>

<details><summary><b>P19#2</b> AM5 CPU 중 내장그래픽 있는 것 — pass · 결과 표 24개</summary>

- 의도: 불리언 + 소켓
- 요청: `{"question": "AM5 CPU 중 내장그래픽 있는 것", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.99, "model": "jev-1.14.0", "latency_ms": 182, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 6603 ms = 판정 182 + 생성 6376 + 실행 1 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "210", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.990", "retry_count": "1", "latency_ms": "6563"}
- 결과: 24행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url FROM modules m JOIN cpus c ON c.module_id = m.module_id WHERE c.socket = 'AM5' AND c.has_graphics = 1 ORDER BY m.price ASC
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

<details><summary><b>P20#2</b> TDP 65W 이하 CPU — pass · 결과 표 99개</summary>

- 의도: TDP
- 요청: `{"question": "TDP 65W 이하 CPU", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.99, "model": "jev-1.14.0", "latency_ms": 195, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 7513 ms = 판정 195 + 생성 7282 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "211", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.990", "retry_count": "1", "latency_ms": "7482"}
- 결과: 99행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url

```sql
SELECT m.* FROM modules m JOIN cpus c ON c.module_id = m.module_id WHERE c.tdp_watt <= 65 ORDER BY m.price ASC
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
  "module_id": 77,
  "category_id": 1,
  "name": "AMD 라이젠3 3100",
  "brand": "AMD",
  "price": 79000,
  "performance_score": 11800,
  "image_url": null
 },
 {
  "module_id": 79,
  "category_id": 1,
  "name": "AMD 라이젠3 3200G",
  "brand": "AMD",
  "price": 79000,
  "performance_score": 7200,
  "image_url": null
 },
 {
  "module_id": 75,
  "category_id": 1,
  "name": "인텔 펜티엄 골드 G7400",
  "brand": "인텔",
  "price": 89000,
  "performance_score": 6500,
  "image_url": null
 }
]
```

</details>

<details><summary><b>P21#2</b> 오버클럭 되는 LGA1700 CPU — pass · 결과 표 24개</summary>

- 의도: 불리언 + 소켓
- 요청: `{"question": "오버클럭 되는 LGA1700 CPU", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.98, "model": "jev-1.14.0", "latency_ms": 180, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 5361 ms = 판정 180 + 생성 5159 + 실행 1 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "212", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.980", "retry_count": "1", "latency_ms": "5344"}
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
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.98, "model": "jev-1.14.0", "latency_ms": 186, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 7351 ms = 판정 186 + 생성 7123 + 실행 1 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "213", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.980", "retry_count": "1", "latency_ms": "7315"}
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
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.96, "model": "jev-1.14.0", "latency_ms": 187, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 7299 ms = 판정 187 + 생성 7090 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "214", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.960", "retry_count": "1", "latency_ms": "7282"}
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

<details><summary><b>P24#2</b> 메모리 슬롯이 2개인 메인보드 — pass · 결과 표 30개</summary>

- 의도: 슬롯 수
- 요청: `{"question": "메모리 슬롯이 2개인 메인보드", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.95, "model": "jev-1.14.0", "latency_ms": 187, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 15777 ms = 판정 187 + 생성 15569 + 실행 1 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "215", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.950", "retry_count": "1", "latency_ms": "15761"}
- 결과: 30행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, memory_slots

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, mb.memory_slots FROM modules m JOIN main_boards mb ON mb.module_id = m.module_id WHERE mb.memory_slots = 2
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

<details><summary><b>P25#2</b> 라이젠7 7800X3D랑 맞는 메인보드 — pass · 결과 표 59개</summary>

- 의도: 호환 뷰 (제품명 검색)
- 요청: `{"question": "라이젠7 7800X3D랑 맞는 메인보드", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.95, "model": "jev-1.14.0", "latency_ms": 188, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 2111 ms = 판정 188 + 생성 1866 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "216", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.950", "retry_count": "1", "latency_ms": "2063"}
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
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.98, "model": "jev-1.14.0", "latency_ms": 186, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 15643 ms = 판정 186 + 생성 15421 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "217", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.980", "retry_count": "1", "latency_ms": "15612"}
- 결과: 1행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, mb.socket, mb.form_factor, mb.memory_spec, mb.memory_slots, mb.max_memory_gb, mb.has_video_output, mb.chipset FROM modules m JOIN main_boards mb ON mb.module_id = m.module_id JOIN categories c ON c.category_id = m.category_id WHERE m.brand = 'MSI' AND c.category_name = 'MAINBOARD' ORDER BY m.price ASC LIMIT 1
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

<details><summary><b>P27#2</b> 그래픽카드 브랜드별 개수 — pass · 결과 표 11개</summary>

- 의도: 집계 (브랜드 집합 비교)
- 요청: `{"question": "그래픽카드 브랜드별 개수", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.99, "model": "jev-1.14.0", "latency_ms": 180, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1277 ms = 판정 180 + 생성 1084 + 실행 1 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "218", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.990", "retry_count": "1", "latency_ms": "1269"}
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

<details><summary><b>P28#2</b> 카테고리마다 가장 싼 부품 — pass · 결과 표 8개</summary>

- 의도: 그룹별 최솟값 (동점 포함)
- 요청: `{"question": "카테고리마다 가장 싼 부품", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.98, "model": "jev-1.14.0", "latency_ms": 187, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 13873 ms = 판정 187 + 생성 13667 + 실행 3 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "219", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.980", "retry_count": "1", "latency_ms": "13860"}
- 결과: 8행, 컬럼 category_name, module_id, category_id, name, brand, price, performance_score, image_url, rn

```sql
SELECT c.category_name, m.*
FROM (
    SELECT m.*, ROW_NUMBER() OVER (PARTITION BY m.category_id ORDER BY m.price ASC) AS rn
    FROM modules m
) m
JOIN categories c ON m.category_id = c.category_id
WHERE m.rn = 1
ORDER BY c.category_id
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
  "rn": 1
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
  "rn": 1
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
  "rn": 1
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
  "rn": 1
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
  "rn": 1
 }
]
```

</details>

<details><summary><b>J01#2</b> 50만원 이하로 컴퓨터 견적 맞춰줘 — pass · 결과 표 4개</summary>

- 의도: 견적 결과 검증 (호환·예산·구성)
- 요청: `{"question": "50만원 이하로 컴퓨터 견적 맞춰줘", "userId": 2}`
- 판정: {"status": "judged", "verdict": "recommendation", "confidence": 0.99, "model": "jev-1.14.0", "latency_ms": 179, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 18039 ms = 판정 179 + 생성 17835 + 실행 3 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "220", "user_id": "2", "status": "SUCCESS", "verdict": "recommendation", "verdict_confidence": "0.990", "retry_count": "1", "latency_ms": "18021"}
- 결과: 4행, 컬럼 category_name, module_id, category_id, name, brand, price, performance_score, image_url, total_price

```sql
WITH cpu AS (SELECT c.module_id FROM cpus c JOIN modules m ON m.module_id = c.module_id WHERE m.price <= 150000 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), board AS (SELECT v.board_id AS module_id FROM v_cpu_board_compat v JOIN cpu ON cpu.module_id = v.cpu_id JOIN modules m ON m.module_id = v.board_id WHERE m.price <= 100000 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), ram AS (SELECT v.ram_id AS module_id FROM v_ram_board_compat v JOIN board ON board.module_id = v.board_id JOIN rams r ON r.module_id = v.ram_id JOIN modules m ON m.module_id = v.ram_id WHERE r.capacity >= 8 AND m.price <= 100000 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), psu AS (SELECT p.module_id FROM power p JOIN modules m ON m.module_id = p.module_id WHERE m.price <= 50000 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), ssd AS (SELECT s.module_id FROM ssds s JOIN modules m ON m.module_id = s.module_id WHERE m.price <= 100000 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), picked AS (SELECT module_id FROM cpu UNION ALL SELECT module_id FROM board UNION ALL SELECT module_id FROM ram UNION ALL SELECT module_id FROM psu UNION ALL SELECT module_id FROM ssd) SELECT ct.category_name, m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, SUM(m.price) OVER () AS total_price FROM picked p JOIN modules m ON m.module_id = p.module_id JOIN categories ct ON ct.category_id = m.category_id ORDER BY m.category_id
```

```json
[
 {
  "category_name": "CPU",
  "module_id": 94,
  "category_id": 1,
  "name": "AMD 라이젠5 5600XT",
  "brand": "AMD",
  "price": 149000,
  "performance_score": 22300,
  "image_url": null,
  "total_price": 382000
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
  "total_price": 382000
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
  "total_price": 382000
 },
 {
  "category_name": "SSD",
  "module_id": 881,
  "category_id": 6,
  "name": "Crucial P310 M.2 NVMe 1TB",
  "brand": "마이크론",
  "price": 100000,
  "performance_score": 41638,
  "image_url": null,
  "total_price": 382000
 }
]
```

</details>

<details><summary><b>J02#2</b> 80만원으로 사무용 컴퓨터 견적 맞춰줘. 그래픽카드 없이 내장그래픽으로 — pass · 결과 표 5개</summary>

- 의도: 견적 결과 검증 (호환·예산·구성)
- 요청: `{"question": "80만원으로 사무용 컴퓨터 견적 맞춰줘. 그래픽카드 없이 내장그래픽으로", "userId": 2}`
- 판정: {"status": "judged", "verdict": "recommendation", "confidence": 0.99, "model": "jev-1.14.0", "latency_ms": 188, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 17685 ms = 판정 188 + 생성 17464 + 실행 4 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "221", "user_id": "2", "status": "SUCCESS", "verdict": "recommendation", "verdict_confidence": "0.990", "retry_count": "1", "latency_ms": "17659"}
- 결과: 5행, 컬럼 category_name, module_id, category_id, name, brand, price, performance_score, image_url, total_price

```sql
WITH cpu AS (SELECT c.module_id FROM cpus c JOIN modules m ON m.module_id = c.module_id WHERE c.has_graphics = 1 AND m.price <= 280000 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), board AS (SELECT v.board_id AS module_id FROM v_cpu_board_compat v JOIN cpu ON cpu.module_id = v.cpu_id JOIN main_boards mb ON mb.module_id = v.board_id JOIN modules m ON m.module_id = v.board_id WHERE mb.has_video_output = 1 AND m.price <= 160000 ORDER BY m.price ASC LIMIT 1), ram AS (SELECT v.ram_id AS module_id FROM v_ram_board_compat v JOIN board ON board.module_id = v.board_id JOIN rams r ON r.module_id = v.ram_id JOIN modules m ON m.module_id = v.ram_id WHERE r.capacity >= 8 AND m.price <= 160000 ORDER BY m.price ASC LIMIT 1), psu AS (SELECT p.module_id FROM power p JOIN modules m ON m.module_id = p.module_id WHERE m.price <= 80000 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), storage AS (SELECT s.module_id FROM ssds s JOIN modules m ON m.module_id = s.module_id WHERE s.capacity >= 256 AND m.price <= 120000 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), picked AS (SELECT module_id FROM cpu UNION ALL SELECT module_id FROM board UNION ALL SELECT module_id FROM ram UNION ALL SELECT module_id FROM psu UNION ALL SELECT module_id FROM storage) SELECT ct.category_name, m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, SUM(m.price) OVER () AS total_price FROM picked p JOIN modules m ON m.module_id = p.module_id JOIN categories ct ON ct.category_id = m.category_id ORDER BY m.category_id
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
  "total_price": 613000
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
  "total_price": 613000
 },
 {
  "category_name": "RAM",
  "module_id": 312,
  "category_id": 3,
  "name": "SK하이닉스 DDR5-5600 8GB",
  "brand": "SK하이닉스",
  "price": 40000,
  "performance_score": 44800,
  "image_url": null,
  "total_price": 613000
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
  "total_price": 613000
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
  "total_price": 613000
 }
]
```

</details>

<details><summary><b>J03#2</b> 500만원으로 최고 사양 게이밍 컴퓨터 견적 맞춰줘 — pass · 결과 표 6개</summary>

- 의도: 견적 결과 검증 (호환·예산·구성)
- 요청: `{"question": "500만원으로 최고 사양 게이밍 컴퓨터 견적 맞춰줘", "userId": 2}`
- 판정: {"status": "judged", "verdict": "recommendation", "confidence": 0.99, "model": "jev-1.14.0", "latency_ms": 184, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 20576 ms = 판정 184 + 생성 20363 + 실행 3 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "222", "user_id": "2", "status": "SUCCESS", "verdict": "recommendation", "verdict_confidence": "0.990", "retry_count": "1", "latency_ms": "20554"}
- 결과: 6행, 컬럼 category_name, module_id, category_id, name, brand, price, performance_score, image_url, total_price

```sql
WITH cpu AS (SELECT c.module_id FROM cpus c JOIN modules m ON m.module_id = c.module_id WHERE c.cores >= 8 AND m.price <= 2000000 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), board AS (SELECT v.board_id AS module_id FROM v_cpu_board_compat v JOIN cpu ON cpu.module_id = v.cpu_id JOIN modules m ON m.module_id = v.board_id WHERE m.price <= 800000 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), ram AS (SELECT v.ram_id AS module_id FROM v_ram_board_compat v JOIN board ON board.module_id = v.board_id JOIN rams r ON r.module_id = v.ram_id JOIN modules m ON m.module_id = v.ram_id WHERE r.capacity >= 32 AND r.package_count >= 2 AND m.price <= 400000 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), gpu AS (SELECT g.module_id FROM graphic_cards g JOIN modules m ON m.module_id = g.module_id WHERE g.memory_capacity >= 8 AND m.price <= 1500000 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), psu AS (SELECT v.power_id AS module_id FROM v_gpu_power_compat v JOIN gpu ON gpu.module_id = v.gpu_id JOIN modules m ON m.module_id = v.power_id WHERE m.price <= 500000 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), ssd AS (SELECT s.module_id FROM ssds s JOIN modules m ON m.module_id = s.module_id WHERE s.capacity >= 1000 AND m.price <= 600000 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), picked AS (SELECT module_id FROM cpu UNION ALL SELECT module_id FROM board UNION ALL SELECT module_id FROM ram UNION ALL SELECT module_id FROM gpu UNION ALL SELECT module_id FROM psu UNION ALL SELECT module_id FROM ssd) SELECT ct.category_name, m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, SUM(m.price) OVER () AS total_price FROM picked p JOIN modules m ON m.module_id = p.module_id JOIN categories ct ON ct.category_id = m.category_id ORDER BY m.category_id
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
  "total_price": 3476000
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
  "total_price": 3476000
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
  "total_price": 3476000
 },
 {
  "category_name": "GPU",
  "module_id": 565,
  "category_id": 4,
  "name": "GIGABYTE 지포스 RTX 5070 Ti EAGLE OC 16GB",
  "brand": "GIGABYTE",
  "price": 1425000,
  "performance_score": 33627,
  "image_url": null,
  "total_price": 3476000
 },
 {
  "category_name": "POWER",
  "module_id": 699,
  "category_id": 5,
  "name": "be quiet! DARK POWER 13 850W TITANIUM",
  "brand": "be quiet!",
  "price": 286000,
  "performance_score": 94,
  "image_url": null,
  "total_price": 3476000
 }
]
```

</details>

<details><summary><b>J04#2</b> 100만원 이상 예산으로 컴퓨터 견적 맞춰줘. — pass · 결과 표 6개</summary>

- 의도: 견적 결과 검증 (호환·예산·구성)
- 요청: `{"question": "100만원 이상 예산으로 컴퓨터 견적 맞춰줘.", "budgetMin": 1000000, "userId": 2}`
- 판정: {"status": "judged", "verdict": "recommendation", "confidence": 0.99, "model": "jev-1.14.0", "latency_ms": 197, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 3410 ms = 판정 197 + 생성 3194 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "224", "user_id": "2", "status": "SUCCESS", "verdict": "recommendation", "verdict_confidence": "0.990", "retry_count": "1", "latency_ms": "3397"}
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
- 판정: {"status": "judged", "verdict": "recommendation", "confidence": 0.98, "model": "jev-1.14.0", "latency_ms": 187, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 4277 ms = 판정 187 + 생성 4050 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "225", "user_id": "2", "status": "SUCCESS", "verdict": "recommendation", "verdict_confidence": "0.980", "retry_count": "1", "latency_ms": "4243"}
- 결과: 6행, 컬럼 category_name, module_id, category_id, name, brand, price, performance_score, image_url, total_price

```sql
WITH cpu AS (SELECT c.module_id FROM cpus c JOIN modules m ON m.module_id = c.module_id WHERE c.cores >= 4 ORDER BY m.price ASC LIMIT 1), board AS (SELECT v.board_id AS module_id FROM v_cpu_board_compat v JOIN cpu ON cpu.module_id = v.cpu_id JOIN modules m ON m.module_id = v.board_id ORDER BY m.price ASC LIMIT 1), ram AS (SELECT v.ram_id AS module_id FROM v_ram_board_compat v JOIN board ON board.module_id = v.board_id JOIN rams r ON r.module_id = v.ram_id JOIN modules m ON m.module_id = v.ram_id WHERE r.capacity >= 16 AND r.package_count >= 2 ORDER BY m.price ASC LIMIT 1), gpu AS (SELECT g.module_id FROM graphic_cards g JOIN modules m ON m.module_id = g.module_id WHERE g.memory_capacity >= 4 ORDER BY m.price ASC LIMIT 1), psu AS (SELECT v.power_id AS module_id FROM v_gpu_power_compat v JOIN gpu ON gpu.module_id = v.gpu_id JOIN modules m ON m.module_id = v.power_id ORDER BY m.price ASC LIMIT 1), storage AS (SELECT s.module_id FROM ssds s JOIN modules m ON m.module_id = s.module_id WHERE s.capacity >= 30 ORDER BY m.price ASC LIMIT 1), picked AS (SELECT module_id FROM cpu UNION ALL SELECT module_id FROM board UNION ALL SELECT module_id FROM ram UNION ALL SELECT module_id FROM gpu UNION ALL SELECT module_id FROM psu UNION ALL SELECT module_id FROM storage) SELECT ct.category_name, m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, SUM(m.price) OVER () AS total_price FROM picked p JOIN modules m ON m.module_id = p.module_id JOIN categories ct ON ct.category_id = m.category_id ORDER BY m.category_id
```

```json
[
 {
  "category_name": "CPU",
  "module_id": 81,
  "category_id": 1,
  "name": "AMD 라이젠3 4100",
  "brand": "AMD",
  "price": 69000,
  "performance_score": 11200,
  "image_url": null,
  "total_price": 572000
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
  "total_price": 572000
 },
 {
  "category_name": "RAM",
  "module_id": 437,
  "category_id": 3,
  "name": "ESSENCORE KLEVV BOLT X DDR4-3200 CL16 16GB(8Gx2)",
  "brand": "ESSENCORE",
  "price": 50000,
  "performance_score": 51200,
  "image_url": null,
  "total_price": 572000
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
  "total_price": 572000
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
  "total_price": 572000
 }
]
```

</details>
