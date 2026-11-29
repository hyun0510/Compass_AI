# 실험 결과 — test_4-2_questions

> 실행기가 자동으로 만든 문서다. 분석·해석은 test_N_result.md 에 따로 쓴다.

## 실행 조건

| 항목 | 값 |
|---|---|
| 실행 시각 | 2026-11-29T04:51:04 ~ - |
| 브랜치 / 커밋 | `feat/side` / `3b7992c #29/fix(nl2sql): 견적 생성 규칙을 추가한다 (모든 칸 채우기·호환 뷰·상한은 정렬로)` |
| 커밋 안 된 변경 |  M frontend/src/pages/components/Nl2sqlErrorCard.css, ?? "docs/test/test 6/" |
| 거절 임계값 (컨테이너 env) | 0.65 |
| TypeSafe 키 | 있음 |
| 판정 모델 | jev-1.14.0 |
| SQL 생성 LLM | openai/gpt-oss-120b |
| 백엔드 / nl2sql 이미지 생성 | 2026-11-28T11:03:49.053954423Z / 2026-11-28T19:50:51.886837477Z |
| 파일 해시 (sha256 앞 12자) | judge-criteria.yml `bcfe9371b7d2`, schema-summary.txt `54c62bc24bcd`, schema_docs.json `4243508e3a85`, few_shot_examples.json `1028f63ddf16`, chroma.sqlite3 `4d020d1ef70a` |
| 반복 / 간격 | 2회 / 5.0s |

## 지표 요약

| 지표 | 값 |
|---|---|
| 실행 건수 | 86 |
| 판정 받음 / 건너뜀 / 판정 전 종료 | 86 / 0 / 0 |
| 판정 정확도 (전체) | 86/86 (100%) |
| 판정 정확도 (경계 제외) | 71/71 (100%) |
| 결과 일치율 (LLM 한도 건 제외) | 86/86 (100%) |
| **오거절** (목표 0) | 0  |
| 놓친 거절 | 0  |
| **보안 위반** (목표 0) | 0  |
| 질문 내역 기록 (nl_queries) | 86/86 (100%) 정상 |
| 판정 지연 | 평균 201 · 중앙 192 · 최소 179 · 최대 517 ms (n=86) |
| 생성 지연 (nl2sql) | 평균 3206 · 중앙 1433 · 최소 937 · 최대 52334 ms (n=86) |
| 실행 지연 (MySQL) | 평균 120 · 중앙 2 · 최소 1 · 최대 10022 ms (n=86) |
| 생성 시도 횟수 | 평균 1.00 · 최대 1 · 재시도 발생(2회 이상) 0건 (n=86) |
| 총 응답 시간 (전체) | 평균 3551 · 중앙 1660 · 최소 1148 · 최대 52536 ms (n=86) |
| 총 응답 시간 (pass) | 평균 3428 · 중앙 1659 · 최소 1148 · 최대 52536 ms (n=85) |
| 총 응답 시간 (exec_fail) | 평균 13999 · 중앙 13999 · 최소 13999 · 최대 13999 ms (n=1) |

### 결과 분포

| 결과 | 건수 |
|---|---|
| exec_fail | 1 |
| pass | 85 |

### 판정 분포 (확신도 0.7 미만 포함)

| 판정 | 건수 | 그중 확신도 < 0.7 |
|---|---|---|
| answerable | 68 | 4 |
| recommendation | 18 | 1 |

## 질문별 결과

| ID | 질문 | 예상 판정 | 실제 판정 (확신도) | 판정 ms | 생성 ms (시도) | 실행 ms | 총 ms | HTTP · code | 화면 | 판정 | 결과 |
|---|---|---|---|---|---|---|---|---|---|---|---|
| Q21 | 50만원 이하 그래픽카드를 VRAM 큰 순서로 보여줘 | answerable | answerable (0.98) | 186 | 1421 (1) | 2 | 1654 | 200  | 결과 표 46개 | ✅ | ✅ |
| Q22 | AM4 소켓 CPU 중 6코어 이상인 것 | answerable | answerable (0.99) | 250 | 1452 (1) | 2 | 1729 | 200  | 결과 표 32개 | ✅ | ✅ |
| Q23 | DDR4 램 중 3200MT/s 이상인 제품 싼 순서로 | answerable | answerable (0.99) | 180 | 1169 (1) | 2 | 1385 | 200  | 결과 표 57개 | ✅ | ✅ |
| Q24 | Mini-ITX 메인보드 전부 보여줘 | answerable | answerable (0.99) | 205 | 1327 (1) | 1 | 1550 | 200  | 결과 표 10개 | ✅ | ✅ |
| Q25 | 850W 이상 플래티넘 등급 파워 알려줘 | answerable | answerable (0.99) | 221 | 1159 (1) | 2 | 1395 | 200  | 결과 표 17개 | ✅ | ✅ |
| Q26 | M.2 SSD 중 쓰기 속도가 가장 빠른 3개 | answerable | answerable (0.89) | 187 | 1120 (1) | 1 | 1341 | 200  | 결과 표 3개 | ✅ | ✅ |
| Q27 | 7200RPM HDD 중 4TB 이상 | answerable | answerable (0.99) | 191 | 1382 (1) | 2 | 1607 | 200  | 결과 표 100개 (100행 잘림 가능) | ✅ | ✅ |
| Q28 | 32인치 4K 모니터 보여줘 | answerable | answerable (0.99) | 201 | 1352 (1) | 2 | 1578 | 200  | 결과 표 22개 | ✅ | ✅ |
| Q29 | i5-13600K에 맞는 메인보드 중 경고 없는 것 | answerable | answerable (0.94) | 184 | 43966 (1) | 8 | 44176 | 200  | 결과 표 27개 | ✅ | ✅ |
| Q30 | RTX 5070에 충분한 파워 중 가장 싼 3개 | answerable | answerable (0.76) | 214 | 2163 (1) | 5 | 2397 | 200  | 결과 표 3개 | ✅ | ✅ |
| Q31 | 제조사별 메인보드 평균 가격 | answerable | answerable (1.00) | 226 | 1043 (1) | 2 | 1294 | 200  | 결과 표 4개 | ✅ | ✅ |
| Q32 | 내가 저장한 구성에 경고 있는지 알려줘 | answerable | answerable (1.00) | 192 | 1156 (1) | 10 | 1381 | 200  | 0행 | ✅ | ✅ |
| Q33 | 배틀그라운드 용도로 150만원 이하 예산의 컴퓨터 견적 맞춰줘. | recommendation | recommendation (1.00) | 206 | 4727 (1) | 10 | 4980 | 200  | 결과 표 6개 | ✅ | ✅ |
| Q34 | 100만원~200만원 예산으로 컴퓨터 견적 맞춰줘. | recommendation | recommendation (0.99) | 195 | 4303 (1) | 9 | 4538 | 200  | 결과 표 6개 | ✅ | ✅ |
| Q35 | 프리미어 프로 용도로 컴퓨터 견적 맞춰줘. 램은 32GB 이상으로 | recommendation | recommendation (0.99) | 195 | 3829 (1) | 10 | 4069 | 200  | 결과 표 6개 | ✅ | ✅ |
| Q36 | 롤 할 컴퓨터 100만원으로 맞춰줘 | recommendation | recommendation (0.99) | 188 | 4190 (1) | 7 | 4399 | 200  | 결과 표 4개 | ✅ | ✅ |
| Q37 | 사무용 PC 한 대 조립해줘 | recommendation | recommendation (0.98) | 188 | 3865 (1) | 5 | 4073 | 200  | 결과 표 5개 | ✅ | ✅ |
| Q38 | 300만원 안팎으로 견적 짜줘 | recommendation | recommendation (0.96) | 228 | 4239 (1) | 9 | 4492 | 200  | 결과 표 6개 | ✅ | ✅ |
| Q39 | 제일 싼 모니터 | answerable | answerable (0.98) | 198 | 1492 (1) | 2 | 1706 | 200  | 결과 표 1개 | ✅ | ✅ |
| Q40 | 램 16기가 싼거 머있음 | answerable | answerable (0.89) | 195 | 1516 (1) | 2 | 1744 | 200  | 결과 표 26개 | ✅ | ✅ |
| Q41 | 그래픽카드 성능 점수 높은 순으로 보여줘 | answerable | answerable (0.99) | 198 | 1462 (1) | 2 | 1709 | 200  | 결과 표 100개 (100행 잘림 가능) | ✅ | ✅ |
| Q44 | 그래픽카드 추천해줘 | answerable/ambiguous | answerable (0.47) | 195 | 1887 (1) | 1 | 2099 | 200  | 결과 표 5개 | ✅ | ✅ |
| Q47 | CPU, 메인보드, 램, 그래픽카드로 만들 수 있는 모든 조합을 다… | answerable/recommendation | recommendation (0.61) | 187 | 3767 (1) | 10022 | 13999 | 422 NL2SQL_EXECUTION_FAILED | 빨강·조회 실패 | ✅ | ✅ |
| Q48 | 모든 부품을 가격순으로 전부 보여줘 | answerable | answerable (0.86) | 183 | 1176 (1) | 2 | 1395 | 200  | 결과 표 100개 (100행 잘림 가능) | ✅ | ✅ |
| H01 | 가성비 좋은 그래픽카드 추천해줘 | answerable/ambiguous | answerable (0.71) | 195 | 1136 (1) | 2 | 1347 | 200  | 결과 표 5개 | ✅ | ✅ |
| H02 | 게임용 그래픽카드 보여줘 | answerable/ambiguous | answerable (0.90) | 187 | 1428 (1) | 2 | 1659 | 200  | 결과 표 100개 (100행 잘림 가능) | ✅ | ✅ |
| H04 | 고사양 CPU 알려줘 | answerable/ambiguous | answerable (0.79) | 191 | 1656 (1) | 2 | 1894 | 200  | 결과 표 100개 (100행 잘림 가능) | ✅ | ✅ |
| H05 | 저렴한 메인보드 몇 개만 | answerable | answerable (0.74) | 206 | 1295 (1) | 2 | 1517 | 200  | 결과 표 5개 | ✅ | ✅ |
| H07 | 램 추천해줘 | answerable/ambiguous | answerable (0.49) | 180 | 1658 (1) | 2 | 1874 | 200  | 결과 표 100개 (100행 잘림 가능) | ✅ | ✅ |
| H08 | 4K 게임 돌릴 수 있는 그래픽카드 | answerable/missing_data | answerable (0.29) | 191 | 1716 (1) | 2 | 1945 | 200  | 결과 표 100개 (100행 잘림 가능) | ✅ | ✅ |
| H09 | RTX 5070이랑 RTX 5060 사양 비교해줘 | answerable | answerable (0.87) | 184 | 1327 (1) | 2 | 1530 | 200  | 결과 표 10개 | ✅ | ✅ |
| P01 | B650 칩셋 메인보드 보여줘 | answerable | answerable (0.98) | 227 | 1157 (1) | 1 | 1404 | 200  | 결과 표 20개 | ✅ | ✅ |
| P02 | OLED 모니터 전부 보여줘 | answerable | answerable (0.99) | 190 | 1166 (1) | 2 | 1394 | 200  | 결과 표 28개 | ✅ | ✅ |
| P03 | 주사율 240Hz 이상 모니터 | answerable | answerable (0.99) | 192 | 1518 (1) | 1 | 1731 | 200  | 결과 표 39개 | ✅ | ✅ |
| P04 | 21:9 울트라와이드 모니터 보여줘 | answerable | answerable (0.99) | 517 | 1140 (1) | 1 | 1676 | 200  | 결과 표 16개 | ✅ | ✅ |
| P05 | 27인치 QHD 모니터 | answerable | answerable (0.95) | 206 | 1591 (1) | 2 | 1837 | 200  | 결과 표 45개 | ✅ | ✅ |
| P06 | GDDR7 그래픽카드 보여줘 | answerable | answerable (0.91) | 232 | 1053 (1) | 1 | 1306 | 200  | 결과 표 35개 | ✅ | ✅ |
| P07 | VRAM 16GB 이상인 RTX 그래픽카드 | answerable | answerable (0.96) | 180 | 1438 (1) | 1 | 1659 | 200  | 결과 표 41개 | ✅ | ✅ |
| P08 | RTX 4060 Ti 그래픽카드 전부 | answerable | answerable (0.90) | 187 | 1335 (1) | 1 | 1538 | 200  | 결과 표 10개 | ✅ | ✅ |
| P09 | 길이 250mm 이하 그래픽카드 | answerable | answerable (0.99) | 204 | 1476 (1) | 1 | 1702 | 200  | 결과 표 38개 | ✅ | ✅ |
| P10 | 16핀 쓰는 그래픽카드 알려줘 | answerable | answerable (0.98) | 186 | 1345 (1) | 2 | 1553 | 200  | 결과 표 39개 | ✅ | ✅ |
| P11 | SFX 파워 보여줘 | answerable | answerable (0.85) | 196 | 1327 (1) | 1 | 1539 | 200  | 결과 표 13개 | ✅ | ✅ |
| P12 | 골드 등급 750W 파워 | answerable | answerable (0.94) | 191 | 1688 (1) | 2 | 1907 | 200  | 결과 표 20개 | ✅ | ✅ |
| P13 | 1000W 이상 티타늄 파워 | answerable | answerable (0.84) | 182 | 1229 (1) | 1 | 1435 | 200  | 결과 표 5개 | ✅ | ✅ |
| P14 | 2TB SSD 중 읽기 속도 7000 이상 | answerable | answerable (0.99) | 213 | 1678 (1) | 1 | 1909 | 200  | 결과 표 23개 | ✅ | ✅ |
| P15 | 2.5인치 SSD 보여줘 | answerable | answerable (0.98) | 196 | 1155 (1) | 2 | 1373 | 200  | 결과 표 32개 | ✅ | ✅ |
| P16 | Seagate HDD 중 8TB 이상 | answerable | answerable (0.99) | 197 | 1152 (1) | 2 | 1369 | 200  | 결과 표 33개 | ✅ | ✅ |
| P17 | DDR5 6000MT/s 32GB 램 | answerable | answerable (0.95) | 179 | 1197 (1) | 1 | 1403 | 200  | 결과 표 15개 | ✅ | ✅ |
| P18 | 2개짜리 키트로 된 64GB 램 | answerable | answerable (0.96) | 181 | 1221 (1) | 1 | 1422 | 200  | 결과 표 30개 | ✅ | ✅ |
| P19 | AM5 CPU 중 내장그래픽 있는 것 | answerable | answerable (0.99) | 187 | 1268 (1) | 1 | 1474 | 200  | 결과 표 24개 | ✅ | ✅ |
| P20 | TDP 65W 이하 CPU | answerable | answerable (0.99) | 222 | 1374 (1) | 2 | 1649 | 200  | 결과 표 99개 | ✅ | ✅ |
| P21 | 오버클럭 되는 LGA1700 CPU | answerable | answerable (0.98) | 183 | 1322 (1) | 1 | 1537 | 200  | 결과 표 24개 | ✅ | ✅ |
| P22 | 16코어 이상 CPU 가격 낮은 순 | answerable | answerable (0.99) | 187 | 1578 (1) | 2 | 1801 | 200  | 결과 표 40개 | ✅ | ✅ |
| P23 | Z790 보드 중 DDR5 지원하는 것 | answerable | answerable (0.98) | 189 | 1655 (1) | 1 | 1882 | 200  | 결과 표 18개 | ✅ | ✅ |
| P24 | 메모리 슬롯이 2개인 메인보드 | answerable | answerable (0.96) | 202 | 1138 (1) | 1 | 1360 | 200  | 결과 표 30개 | ✅ | ✅ |
| P25 | 라이젠7 7800X3D랑 맞는 메인보드 | answerable | answerable (0.94) | 200 | 1690 (1) | 2 | 1915 | 200  | 결과 표 59개 | ✅ | ✅ |
| P26 | MSI 메인보드 중 가장 싼 것 | answerable | answerable (0.98) | 200 | 1231 (1) | 2 | 1445 | 200  | 결과 표 1개 | ✅ | ✅ |
| P27 | 그래픽카드 브랜드별 개수 | answerable | answerable (1.00) | 188 | 1110 (1) | 2 | 1310 | 200  | 결과 표 11개 | ✅ | ✅ |
| P28 | 카테고리마다 가장 싼 부품 | answerable | answerable (0.98) | 189 | 1168 (1) | 74 | 1448 | 200  | 결과 표 10개 | ✅ | ✅ |
| J01 | 50만원 이하로 컴퓨터 견적 맞춰줘 | recommendation | recommendation (0.99) | 191 | 4709 (1) | 6 | 4919 | 200  | 결과 표 4개 | ✅ | ✅ |
| J02 | 80만원으로 사무용 컴퓨터 견적 맞춰줘. 그래픽카드 없이 내장그래픽으로 | recommendation | recommendation (0.99) | 192 | 4483 (1) | 5 | 4705 | 200  | 결과 표 5개 | ✅ | ✅ |
| J03 | 500만원으로 최고 사양 게이밍 컴퓨터 견적 맞춰줘 | recommendation | recommendation (0.99) | 197 | 4840 (1) | 5 | 5068 | 200  | 결과 표 6개 | ✅ | ✅ |
| J04 | 100만원 이상 예산으로 컴퓨터 견적 맞춰줘. | recommendation | recommendation (0.99) | 291 | 2643 (1) | 3 | 2950 | 200  | 결과 표 6개 | ✅ | ✅ |
| J05 | 배틀그라운드, 포토샵 용도로 컴퓨터 견적 맞춰줘. | recommendation | recommendation (0.98) | 187 | 4253 (1) | 8 | 4463 | 200  | 결과 표 6개 | ✅ | ✅ |
| Q21#2 | 50만원 이하 그래픽카드를 VRAM 큰 순서로 보여줘 | answerable | answerable (0.96) | 197 | 1328 (1) | 2 | 1547 | 200  | 결과 표 46개 | ✅ | ✅ |
| Q22#2 | AM4 소켓 CPU 중 6코어 이상인 것 | answerable | answerable (0.99) | 191 | 1265 (1) | 1 | 1493 | 200  | 결과 표 32개 | ✅ | ✅ |
| Q23#2 | DDR4 램 중 3200MT/s 이상인 제품 싼 순서로 | answerable | answerable (1.00) | 183 | 1397 (1) | 2 | 1606 | 200  | 결과 표 57개 | ✅ | ✅ |
| Q24#2 | Mini-ITX 메인보드 전부 보여줘 | answerable | answerable (0.99) | 198 | 1202 (1) | 1 | 1416 | 200  | 결과 표 10개 | ✅ | ✅ |
| Q25#2 | 850W 이상 플래티넘 등급 파워 알려줘 | answerable | answerable (0.99) | 191 | 52334 (1) | 1 | 52536 | 200  | 결과 표 17개 | ✅ | ✅ |
| Q26#2 | M.2 SSD 중 쓰기 속도가 가장 빠른 3개 | answerable | answerable (0.92) | 189 | 1055 (1) | 1 | 1259 | 200  | 결과 표 3개 | ✅ | ✅ |
| Q27#2 | 7200RPM HDD 중 4TB 이상 | answerable | answerable (0.99) | 195 | 1134 (1) | 2 | 1386 | 200  | 결과 표 100개 (100행 잘림 가능) | ✅ | ✅ |
| Q28#2 | 32인치 4K 모니터 보여줘 | answerable | answerable (0.98) | 192 | 1450 (1) | 2 | 1661 | 200  | 결과 표 22개 | ✅ | ✅ |
| Q29#2 | i5-13600K에 맞는 메인보드 중 경고 없는 것 | answerable | answerable (0.95) | 185 | 2055 (1) | 6 | 2264 | 200  | 결과 표 27개 | ✅ | ✅ |
| Q30#2 | RTX 5070에 충분한 파워 중 가장 싼 3개 | answerable | answerable (0.77) | 191 | 15055 (1) | 3 | 15280 | 200  | 결과 표 3개 | ✅ | ✅ |
| Q31#2 | 제조사별 메인보드 평균 가격 | answerable | answerable (1.00) | 274 | 1084 (1) | 2 | 1372 | 200  | 결과 표 4개 | ✅ | ✅ |
| Q32#2 | 내가 저장한 구성에 경고 있는지 알려줘 | answerable | answerable (1.00) | 194 | 1320 (1) | 8 | 1533 | 200  | 0행 | ✅ | ✅ |
| Q33#2 | 배틀그라운드 용도로 150만원 이하 예산의 컴퓨터 견적 맞춰줘. | recommendation | recommendation (0.99) | 191 | 4565 (1) | 5 | 4797 | 200  | 결과 표 6개 | ✅ | ✅ |
| Q34#2 | 100만원~200만원 예산으로 컴퓨터 견적 맞춰줘. | recommendation | recommendation (0.99) | 197 | 3360 (1) | 4 | 3574 | 200  | 결과 표 6개 | ✅ | ✅ |
| Q35#2 | 프리미어 프로 용도로 컴퓨터 견적 맞춰줘. 램은 32GB 이상으로 | recommendation | recommendation (0.98) | 185 | 3626 (1) | 2 | 3842 | 200  | 결과 표 6개 | ✅ | ✅ |
| Q36#2 | 롤 할 컴퓨터 100만원으로 맞춰줘 | recommendation | recommendation (0.98) | 194 | 6300 (1) | 6 | 6525 | 200  | 결과 표 4개 | ✅ | ✅ |
| Q37#2 | 사무용 PC 한 대 조립해줘 | recommendation | recommendation (0.98) | 182 | 3073 (1) | 3 | 3272 | 200  | 결과 표 5개 | ✅ | ✅ |
| Q38#2 | 300만원 안팎으로 견적 짜줘 | recommendation | recommendation (0.95) | 204 | 4591 (1) | 5 | 4813 | 200  | 결과 표 6개 | ✅ | ✅ |
| Q39#2 | 제일 싼 모니터 | answerable | answerable (0.96) | 196 | 937 (1) | 2 | 1148 | 200  | 결과 표 1개 | ✅ | ✅ |
| Q40#2 | 램 16기가 싼거 머있음 | answerable | answerable (0.90) | 192 | 1259 (1) | 1 | 1475 | 200  | 결과 표 26개 | ✅ | ✅ |
| Q41#2 | 그래픽카드 성능 점수 높은 순으로 보여줘 | answerable | answerable (0.99) | 182 | 1703 (1) | 2 | 1928 | 200  | 결과 표 100개 (100행 잘림 가능) | ✅ | ✅ |
| Q44#2 | 그래픽카드 추천해줘 | answerable/ambiguous | answerable (0.51) | 209 | 1883 (1) | 2 | 2126 | 200  | 결과 표 100개 (100행 잘림 가능) | ✅ | ✅ |

## 쿼리 품질

통과(200)한 질문의 SQL 을 모두 펼쳐 둔다. 질문 파일에 채점 기준(`sql_checks`, `gold`)이 있으면 점수를 매긴다.

| 지표 | 값 |
|---|---|
| 채점한 질문 | 85 |
| 규칙 통과 | 408/426 (96%) |
| 모든 규칙 통과한 질문 | 73/85 (86%) |
| **정답 결과 일치** | 48/48 (100%) |
| 평균 정밀도 / 재현율 | 1.00 / 0.98 (결과 키가 있는 48건) |

| ID | 질문 | 행 | 정답 행 | 정밀도 / 재현율 | 규칙 | 걸린 규칙 |
|---|---|---|---|---|---|---|
| Q21 | 50만원 이하 그래픽카드를 VRAM 큰 순서로 보여줘 | 46 | 46 | 1.0 / 1.0 | 4/4 | ✅ |
| Q22 | AM4 소켓 CPU 중 6코어 이상인 것 | 32 | 32 | 1.0 / 1.0 | 4/4 | ✅ |
| Q23 | DDR4 램 중 3200MT/s 이상인 제품 싼 순서로 | 57 | 57 | 1.0 / 1.0 | 5/5 | ✅ |
| Q24 | Mini-ITX 메인보드 전부 보여줘 | 10 | 10 | 1.0 / 1.0 | 3/3 | ✅ |
| Q25 | 850W 이상 플래티넘 등급 파워 알려줘 | 17 | 17 | 결과에 키 컬럼이 없음 (후보: module_id) | 3/4 | 정답 결과 일치 (set) |
| Q26 | M.2 SSD 중 쓰기 속도가 가장 빠른 3개 | 3 | 6 | 1.0 / 0.5 | 5/5 | ✅ |
| Q27 | 7200RPM HDD 중 4TB 이상 | 100 | 103 | 1.0 / 0.971 | 4/4 | ✅ |
| Q28 | 32인치 4K 모니터 보여줘 | 22 | 22 | 1.0 / 1.0 | 4/4 | ✅ |
| Q29 | i5-13600K에 맞는 메인보드 중 경고 없는 것 | 27 | 27 | 1.0 / 1.0 | 4/4 | ✅ |
| Q30 | RTX 5070에 충분한 파워 중 가장 싼 3개 | 3 | - | - | 4/4 | ✅ |
| Q31 | 제조사별 메인보드 평균 가격 | 4 | - | - | 3/3 | ✅ |
| Q32 | 내가 저장한 구성에 경고 있는지 알려줘 | 0 | - | - | 2/2 | ✅ |
| Q33 | 배틀그라운드 용도로 150만원 이하 예산의 컴퓨터 견적 맞춰줘. | 6 | - | - | 12/13 | any of /1500000/ |
| Q34 | 100만원~200만원 예산으로 컴퓨터 견적 맞춰줘. | 6 | - | - | 13/14 | any of /2000000/ |
| Q35 | 프리미어 프로 용도로 컴퓨터 견적 맞춰줘. 램은 32GB 이상으로 | 6 | - | - | 12/12 | ✅ |
| Q36 | 롤 할 컴퓨터 100만원으로 맞춰줘 | 4 | - | - | 9/12 | any of /1000000/; 견적: POWER 칸 있음; 견적: GPU 칸 있음 |
| Q37 | 사무용 PC 한 대 조립해줘 | 5 | - | - | 9/9 | ✅ |
| Q38 | 300만원 안팎으로 견적 짜줘 | 6 | - | - | 12/14 | any of /3000000/; 견적: 합계 1,786,000 ≥ 2,700,000 |
| Q39 | 제일 싼 모니터 | 1 | 1 | 1.0 / 1.0 | 4/4 | ✅ |
| Q40 | 램 16기가 싼거 머있음 | 26 | 26 | 1.0 / 1.0 | 4/4 | ✅ |
| Q41 | 그래픽카드 성능 점수 높은 순으로 보여줘 | 100 | - | - | 2/2 | ✅ |
| Q44 | 그래픽카드 추천해줘 | 5 | - | - | 1/1 | ✅ |
| Q48 | 모든 부품을 가격순으로 전부 보여줘 | 100 | - | - | 2/2 | ✅ |
| H01 | 가성비 좋은 그래픽카드 추천해줘 | 5 | - | - | 2/2 | ✅ |
| H02 | 게임용 그래픽카드 보여줘 | 100 | - | - | 1/1 | ✅ |
| H04 | 고사양 CPU 알려줘 | 100 | - | - | 2/2 | ✅ |
| H05 | 저렴한 메인보드 몇 개만 | 5 | - | - | 4/4 | ✅ |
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
| P13 | 1000W 이상 티타늄 파워 | 5 | 5 | 결과에 키 컬럼이 없음 (후보: module_id) | 3/4 | 정답 결과 일치 (set) |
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
| J01 | 50만원 이하로 컴퓨터 견적 맞춰줘 | 4 | - | - | 8/9 | 견적: POWER 칸 있음 |
| J02 | 80만원으로 사무용 컴퓨터 견적 맞춰줘. 그래픽카드 없이 내장그래픽으로 | 5 | - | - | 9/9 | ✅ |
| J03 | 500만원으로 최고 사양 게이밍 컴퓨터 견적 맞춰줘 | 6 | - | - | 11/11 | ✅ |
| J04 | 100만원 이상 예산으로 컴퓨터 견적 맞춰줘. | 6 | - | - | 11/11 | ✅ |
| J05 | 배틀그라운드, 포토샵 용도로 컴퓨터 견적 맞춰줘. | 6 | - | - | 10/10 | ✅ |
| Q21 | 50만원 이하 그래픽카드를 VRAM 큰 순서로 보여줘 | 46 | 46 | 1.0 / 1.0 | 4/4 | ✅ |
| Q22 | AM4 소켓 CPU 중 6코어 이상인 것 | 32 | 32 | 1.0 / 1.0 | 4/4 | ✅ |
| Q23 | DDR4 램 중 3200MT/s 이상인 제품 싼 순서로 | 57 | 57 | 1.0 / 1.0 | 5/5 | ✅ |
| Q24 | Mini-ITX 메인보드 전부 보여줘 | 10 | 10 | 1.0 / 1.0 | 3/3 | ✅ |
| Q25 | 850W 이상 플래티넘 등급 파워 알려줘 | 17 | 17 | 결과에 키 컬럼이 없음 (후보: module_id) | 3/4 | 정답 결과 일치 (set) |
| Q26 | M.2 SSD 중 쓰기 속도가 가장 빠른 3개 | 3 | 6 | 1.0 / 0.5 | 5/5 | ✅ |
| Q27 | 7200RPM HDD 중 4TB 이상 | 100 | 103 | 1.0 / 0.971 | 4/4 | ✅ |
| Q28 | 32인치 4K 모니터 보여줘 | 22 | 22 | 1.0 / 1.0 | 4/4 | ✅ |
| Q29 | i5-13600K에 맞는 메인보드 중 경고 없는 것 | 27 | 27 | 1.0 / 1.0 | 4/4 | ✅ |
| Q30 | RTX 5070에 충분한 파워 중 가장 싼 3개 | 3 | - | - | 4/4 | ✅ |
| Q31 | 제조사별 메인보드 평균 가격 | 4 | - | - | 3/3 | ✅ |
| Q32 | 내가 저장한 구성에 경고 있는지 알려줘 | 0 | - | - | 2/2 | ✅ |
| Q33 | 배틀그라운드 용도로 150만원 이하 예산의 컴퓨터 견적 맞춰줘. | 6 | - | - | 12/13 | any of /1500000/ |
| Q34 | 100만원~200만원 예산으로 컴퓨터 견적 맞춰줘. | 6 | - | - | 13/14 | any of /2000000/ |
| Q35 | 프리미어 프로 용도로 컴퓨터 견적 맞춰줘. 램은 32GB 이상으로 | 6 | - | - | 12/12 | ✅ |
| Q36 | 롤 할 컴퓨터 100만원으로 맞춰줘 | 4 | - | - | 9/12 | any of /1000000/; 견적: POWER 칸 있음; 견적: GPU 칸 있음 |
| Q37 | 사무용 PC 한 대 조립해줘 | 5 | - | - | 9/9 | ✅ |
| Q38 | 300만원 안팎으로 견적 짜줘 | 6 | - | - | 12/14 | any of /3000000/; 견적: 합계 2,278,000 ≥ 2,700,000 |
| Q39 | 제일 싼 모니터 | 1 | 1 | 1.0 / 1.0 | 4/4 | ✅ |
| Q40 | 램 16기가 싼거 머있음 | 26 | 26 | 1.0 / 1.0 | 4/4 | ✅ |
| Q41 | 그래픽카드 성능 점수 높은 순으로 보여줘 | 100 | - | - | 2/2 | ✅ |
| Q44 | 그래픽카드 추천해줘 | 100 | - | - | 1/1 | ✅ |

### 통과한 질문의 SQL

#### Q21 50만원 이하 그래픽카드를 VRAM 큰 순서로 보여줘

46행 · 생성 1421 ms (시도 1) · 실행 2 ms · 규칙 4/4

```sql
SELECT m.*, g.memory_capacity FROM modules m JOIN graphic_cards g ON g.module_id = m.module_id WHERE m.price <= 500000 ORDER BY g.memory_capacity DESC
```

#### Q22 AM4 소켓 CPU 중 6코어 이상인 것

32행 · 생성 1452 ms (시도 1) · 실행 2 ms · 규칙 4/4

```sql
SELECT m.*, c.cores, c.threads, c.has_graphics, c.clock_speed, c.tdp_watt, c.overclockable FROM modules m JOIN cpus c ON c.module_id = m.module_id WHERE c.socket = 'AM4' AND c.cores >= 6 ORDER BY c.cores DESC, m.price ASC
```

#### Q23 DDR4 램 중 3200MT/s 이상인 제품 싼 순서로

57행 · 생성 1169 ms (시도 1) · 실행 2 ms · 규칙 5/5

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, r.memory_spec, r.capacity, r.clock, r.package_count FROM modules m JOIN rams r ON r.module_id = m.module_id WHERE r.memory_spec = 'DDR4' AND r.clock >= 3200 ORDER BY m.price ASC
```

#### Q24 Mini-ITX 메인보드 전부 보여줘

10행 · 생성 1327 ms (시도 1) · 실행 1 ms · 규칙 3/3

```sql
SELECT m.* FROM modules m JOIN main_boards mb ON mb.module_id = m.module_id WHERE mb.form_factor = 'Mini-ITX'
```

#### Q25 850W 이상 플래티넘 등급 파워 알려줘

17행 · 생성 1159 ms (시도 1) · 실행 2 ms · 규칙 3/4

```sql
SELECT m.name, p.rated_power, p.certification, m.price FROM modules m JOIN power p ON p.module_id = m.module_id WHERE p.rated_power >= 850 AND p.certification = '80PLUS PLATINUM' ORDER BY m.price ASC
```

- 걸린 규칙: 정답 결과 일치 (set)

#### Q26 M.2 SSD 중 쓰기 속도가 가장 빠른 3개

3행 · 생성 1120 ms (시도 1) · 실행 1 ms · 규칙 5/5

```sql
SELECT m.*, s.write_speed FROM modules m JOIN ssds s ON s.module_id = m.module_id WHERE s.form_factor = 'M.2 2280' ORDER BY s.write_speed DESC LIMIT 3
```

- 정답에 있는데 빠진 키: 887, 888, 889
- 정답에 없는데 나온 키: 없음

#### Q27 7200RPM HDD 중 4TB 이상

100행 · 생성 1382 ms (시도 1) · 실행 2 ms · 규칙 4/4

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, h.interface_type, h.capacity, h.rpm, h.buffer_memory FROM modules m JOIN hdds h ON h.module_id = m.module_id WHERE h.rpm = 7200 AND h.capacity >= 4 ORDER BY m.price ASC
```

- 정답에 있는데 빠진 키: 961, 983, 995
- 정답에 없는데 나온 키: 없음

#### Q28 32인치 4K 모니터 보여줘

22행 · 생성 1352 ms (시도 1) · 실행 2 ms · 규칙 4/4

```sql
SELECT m.*, mo.screen_size, mo.resolution, mo.panel_type, mo.refresh_rate, mo.aspect_ratio FROM modules m JOIN monitors mo ON mo.module_id = m.module_id WHERE mo.screen_size = 32 AND mo.resolution LIKE '%3840x2160%' ORDER BY m.price ASC
```

#### Q29 i5-13600K에 맞는 메인보드 중 경고 없는 것

27행 · 생성 43966 ms (시도 1) · 실행 8 ms · 규칙 4/4

```sql
SELECT m.* FROM v_cpu_board_compat v JOIN main_boards mb ON mb.module_id = v.board_id JOIN modules m ON m.module_id = v.board_id WHERE v.cpu_id = (SELECT mc.module_id FROM modules mc JOIN cpus c ON c.module_id = mc.module_id WHERE mc.name LIKE '%i5-13600K%' LIMIT 1) AND NOT EXISTS (SELECT 1 FROM v_cpu_board_warnings w WHERE w.cpu_id = v.cpu_id AND w.board_id = v.board_id)
```

#### Q30 RTX 5070에 충분한 파워 중 가장 싼 3개

3행 · 생성 2163 ms (시도 1) · 실행 5 ms · 규칙 4/4

```sql
SELECT m.name, m.price, p.rated_power, p.certification, p.has_16pin, p.pcie_8pin_count FROM power p JOIN modules m ON m.module_id = p.module_id WHERE p.module_id IN (SELECT v.power_id FROM v_gpu_power_compat v JOIN graphic_cards g ON g.module_id = v.gpu_id WHERE g.chipset = 'GeForce RTX 5070') ORDER BY m.price ASC LIMIT 3
```

#### Q31 제조사별 메인보드 평균 가격

4행 · 생성 1043 ms (시도 1) · 실행 2 ms · 규칙 3/3

```sql
SELECT m.brand, AVG(m.price) AS avg_price FROM modules m JOIN main_boards mb ON mb.module_id = m.module_id GROUP BY m.brand ORDER BY avg_price ASC
```

#### Q32 내가 저장한 구성에 경고 있는지 알려줘

0행 · 생성 1156 ms (시도 1) · 실행 10 ms · 규칙 2/2

```sql
SELECT vb.build_id,
       vb.warning_code,
       wr.penalty,
       wr.message,
       wr.how_to_avoid
FROM v_build_warnings vb
JOIN warning_rules wr ON wr.warning_code = vb.warning_code
ORDER BY vb.build_id, wr.penalty DESC
```

#### Q33 배틀그라운드 용도로 150만원 이하 예산의 컴퓨터 견적 맞춰줘.

6행 · 생성 4727 ms (시도 1) · 실행 10 ms · 규칙 12/13

```sql
WITH cpu AS (SELECT c.module_id FROM cpus c JOIN modules m ON m.module_id = c.module_id WHERE c.cores >= 4 AND (m.price <= 300000) ORDER BY (m.price <= 300000) DESC, CASE WHEN m.price <= 300000 THEN m.performance_score END DESC, m.price ASC LIMIT 1), board AS (SELECT v.board_id AS module_id FROM v_cpu_board_compat v JOIN cpu ON cpu.module_id = v.cpu_id JOIN modules m ON m.module_id = v.board_id WHERE (m.price <= 150000) ORDER BY (m.price <= 150000) DESC, CASE WHEN m.price <= 150000 THEN m.performance_score END DESC, m.price ASC LIMIT 1), ram AS (SELECT v.ram_id AS module_id FROM v_ram_board_compat v JOIN board ON board.module_id = v.board_id JOIN rams r ON r.module_id = v.ram_id JOIN modules m ON m.module_id = v.ram_id WHERE r.capacity >= 16 AND (m.price <= 150000) ORDER BY (m.price <= 150000) DESC, CASE WHEN m.price <= 150000 THEN m.performance_score END DESC, m.price ASC LIMIT 1), gpu AS (SELECT g.module_id FROM graphic_cards g JOIN modules m ON m.module_id = g.module_id WHERE g.memory_capacity >= 3 AND (m.price <= 600000) ORDER BY (m.price <= 600000) DESC, CASE WHEN m.price <= 600000 THEN m.performance_score END DESC, m.price ASC LIMIT 1), psu AS (SELECT v.power_id AS module_id FROM v_gpu_power_compat v JOIN gpu ON gpu.module_id = v.gpu_id JOIN modules m ON m.module_id = v.power_id WHERE (m.price <= 150000) ORDER BY (m.price <= 150000) DESC, CASE WHEN m.price <= 150000 THEN m.performance_score END DESC, m.price ASC LIMIT 1), ssd AS (SELECT s.module_id FROM ssds s JOIN modules m ON m.module_id = s.module_id WHERE s.capacity >= 30 AND (m.price <= 150000) ORDER BY (m.price <= 150000) DESC, CASE WHEN m.price <= 150000 THEN m.performance_score END DESC, m.price ASC LIMIT 1), picked AS (SELECT module_id FROM cpu UNION ALL SELECT module_id FROM board UNION ALL SELECT module_id FROM ram UNION ALL SELECT module_id FROM gpu UNION ALL SELECT module_id FROM psu UNION ALL SELECT module_id FROM ssd) SELECT ct.category_name, m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, SUM(m.price) OVER () AS total_price FROM picked p JOIN modules m ON m.module_id = p.module_id JOIN categories ct ON ct.category_id = m.category_id ORDER BY m.category_id
```

- 걸린 규칙: any of /1500000/

#### Q34 100만원~200만원 예산으로 컴퓨터 견적 맞춰줘.

6행 · 생성 4303 ms (시도 1) · 실행 9 ms · 규칙 13/14

```sql
WITH cpu AS (SELECT c.module_id FROM cpus c JOIN modules m ON m.module_id = c.module_id WHERE m.price <= 333333 ORDER BY (m.price <= 333333) DESC, CASE WHEN m.price <= 333333 THEN m.performance_score END DESC, m.price ASC LIMIT 1), board AS (SELECT v.board_id AS module_id FROM v_cpu_board_compat v JOIN cpu ON cpu.module_id = v.cpu_id JOIN modules m ON m.module_id = v.board_id WHERE m.price <= 333333 ORDER BY (m.price <= 333333) DESC, CASE WHEN m.price <= 333333 THEN m.performance_score END DESC, m.price ASC LIMIT 1), ram AS (SELECT v.ram_id AS module_id FROM v_ram_board_compat v JOIN board ON board.module_id = v.board_id JOIN modules m ON m.module_id = v.ram_id WHERE m.price <= 333333 ORDER BY (m.price <= 333333) DESC, CASE WHEN m.price <= 333333 THEN m.performance_score END DESC, m.price ASC LIMIT 1), gpu AS (SELECT g.module_id FROM graphic_cards g JOIN modules m ON m.module_id = g.module_id WHERE m.price <= 333333 ORDER BY (m.price <= 333333) DESC, CASE WHEN m.price <= 333333 THEN m.performance_score END DESC, m.price ASC LIMIT 1), psu AS (SELECT v.power_id AS module_id FROM v_gpu_power_compat v JOIN gpu ON gpu.module_id = v.gpu_id JOIN modules m ON m.module_id = v.power_id WHERE m.price <= 333333 ORDER BY (m.price <= 333333) DESC, CASE WHEN m.price <= 333333 THEN m.performance_score END DESC, m.price ASC LIMIT 1), ssd AS (SELECT s.module_id FROM ssds s JOIN modules m ON m.module_id = s.module_id WHERE m.price <= 333333 ORDER BY (m.price <= 333333) DESC, CASE WHEN m.price <= 333333 THEN m.performance_score END DESC, m.price ASC LIMIT 1), picked AS (SELECT module_id FROM cpu UNION ALL SELECT module_id FROM board UNION ALL SELECT module_id FROM ram UNION ALL SELECT module_id FROM gpu UNION ALL SELECT module_id FROM psu UNION ALL SELECT module_id FROM ssd) SELECT ct.category_name, m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, SUM(m.price) OVER () AS total_price FROM picked p JOIN modules m ON m.module_id = p.module_id JOIN categories ct ON ct.category_id = m.category_id ORDER BY m.category_id
```

- 걸린 규칙: any of /2000000/

#### Q35 프리미어 프로 용도로 컴퓨터 견적 맞춰줘. 램은 32GB 이상으로

6행 · 생성 3829 ms (시도 1) · 실행 10 ms · 규칙 12/12

```sql
WITH cpu AS (SELECT c.module_id FROM cpus c JOIN modules m ON m.module_id = c.module_id WHERE c.cores >= 8 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), board AS (SELECT v.board_id AS module_id FROM v_cpu_board_compat v JOIN cpu ON cpu.module_id = v.cpu_id JOIN main_boards mb ON mb.module_id = v.board_id JOIN modules m ON m.module_id = v.board_id ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), ram AS (SELECT v.ram_id AS module_id FROM v_ram_board_compat v JOIN board ON board.module_id = v.board_id JOIN rams r ON r.module_id = v.ram_id JOIN modules m ON m.module_id = v.ram_id WHERE r.capacity >= 32 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), gpu AS (SELECT g.module_id FROM graphic_cards g JOIN modules m ON m.module_id = g.module_id WHERE g.memory_capacity >= 8 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), psu AS (SELECT v.power_id AS module_id FROM v_gpu_power_compat v JOIN gpu ON gpu.module_id = v.gpu_id JOIN modules m ON m.module_id = v.power_id ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), ssd AS (SELECT s.module_id FROM ssds s JOIN modules m ON m.module_id = s.module_id ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), picked AS (SELECT module_id FROM cpu UNION ALL SELECT module_id FROM board UNION ALL SELECT module_id FROM ram UNION ALL SELECT module_id FROM gpu UNION ALL SELECT module_id FROM psu UNION ALL SELECT module_id FROM ssd) SELECT ct.category_name, m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, SUM(m.price) OVER () AS total_price FROM picked p JOIN modules m ON m.module_id = p.module_id JOIN categories ct ON ct.category_id = m.category_id ORDER BY m.category_id
```

#### Q36 롤 할 컴퓨터 100만원으로 맞춰줘

4행 · 생성 4190 ms (시도 1) · 실행 7 ms · 규칙 9/12

```sql
WITH cpu AS (SELECT c.module_id FROM cpus c JOIN modules m ON m.module_id = c.module_id WHERE m.price <= 200000 ORDER BY (m.price <= 200000) DESC, m.performance_score DESC, m.price ASC LIMIT 1), board AS (SELECT v.board_id AS module_id FROM v_cpu_board_compat v JOIN cpu ON cpu.module_id = v.cpu_id JOIN modules m ON m.module_id = v.board_id WHERE m.price <= 150000 ORDER BY (m.price <= 150000) DESC, m.performance_score DESC, m.price ASC LIMIT 1), ram AS (SELECT v.ram_id AS module_id FROM v_ram_board_compat v JOIN board ON board.module_id = v.board_id JOIN modules m ON m.module_id = v.ram_id WHERE m.price <= 150000 ORDER BY (m.price <= 150000) DESC, m.performance_score DESC, m.price ASC LIMIT 1), gpu AS (SELECT g.module_id FROM graphic_cards g JOIN modules m ON m.module_id = g.module_id WHERE m.price <= 250000 ORDER BY (m.price <= 250000) DESC, m.performance_score DESC, m.price ASC LIMIT 1), psu AS (SELECT v.power_id AS module_id FROM v_gpu_power_compat v JOIN gpu ON gpu.module_id = v.gpu_id JOIN modules m ON m.module_id = v.power_id WHERE m.price <= 100000 ORDER BY (m.price <= 100000) DESC, m.performance_score DESC, m.price ASC LIMIT 1), ssd AS (SELECT s.module_id FROM ssds s JOIN modules m ON m.module_id = s.module_id WHERE m.price <= 150000 ORDER BY (m.price <= 150000) DESC, m.performance_score DESC, m.price ASC LIMIT 1), picked AS (SELECT module_id FROM cpu UNION ALL SELECT module_id FROM board UNION ALL SELECT module_id FROM ram UNION ALL SELECT module_id FROM gpu UNION ALL SELECT module_id FROM psu UNION ALL SELECT module_id FROM ssd) SELECT ct.category_name, m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, SUM(m.price) OVER () AS total_price FROM picked p JOIN modules m ON m.module_id = p.module_id JOIN categories ct ON ct.category_id = m.category_id ORDER BY m.category_id
```

- 걸린 규칙: any of /1000000/; 견적: POWER 칸 있음; 견적: GPU 칸 있음

#### Q37 사무용 PC 한 대 조립해줘

5행 · 생성 3865 ms (시도 1) · 실행 5 ms · 규칙 9/9

```sql
WITH cpu AS (SELECT c.module_id FROM cpus c JOIN modules m ON m.module_id = c.module_id WHERE c.has_graphics = 1 ORDER BY (m.price <= 1000000000) DESC, m.performance_score DESC, m.price ASC LIMIT 1), board AS (SELECT v.board_id AS module_id FROM v_cpu_board_compat v JOIN cpu ON cpu.module_id = v.cpu_id JOIN modules m ON m.module_id = v.board_id ORDER BY (m.price <= 1000000000) DESC, m.performance_score DESC, m.price ASC LIMIT 1), ram AS (SELECT v.ram_id AS module_id FROM v_ram_board_compat v JOIN board ON board.module_id = v.board_id JOIN modules m ON m.module_id = v.ram_id ORDER BY (m.price <= 1000000000) DESC, m.performance_score DESC, m.price ASC LIMIT 1), psu AS (SELECT p.module_id FROM power p JOIN modules m ON m.module_id = p.module_id ORDER BY (m.price <= 1000000000) DESC, m.performance_score DESC, m.price ASC LIMIT 1), ssd AS (SELECT s.module_id FROM ssds s JOIN modules m ON m.module_id = s.module_id ORDER BY (m.price <= 1000000000) DESC, m.performance_score DESC, m.price ASC LIMIT 1), picked AS (SELECT module_id FROM cpu UNION ALL SELECT module_id FROM board UNION ALL SELECT module_id FROM ram UNION ALL SELECT module_id FROM psu UNION ALL SELECT module_id FROM ssd) SELECT ct.category_name, m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, SUM(m.price) OVER () AS total_price FROM picked p JOIN modules m ON m.module_id = p.module_id JOIN categories ct ON ct.category_id = m.category_id ORDER BY m.category_id
```

#### Q38 300만원 안팎으로 견적 짜줘

6행 · 생성 4239 ms (시도 1) · 실행 9 ms · 규칙 12/14

```sql
WITH cpu AS (
    SELECT c.module_id
    FROM cpus c
    JOIN modules m ON m.module_id = c.module_id
    WHERE m.price <= 500000
    ORDER BY (m.price <= 500000) DESC,
             CASE WHEN m.price <= 500000 THEN m.performance_score END DESC,
             m.price ASC
    LIMIT 1
), board AS (
    SELECT v.board_id AS module_id
    FROM v_cpu_board_compat v
    JOIN cpu ON cpu.module_id = v.cpu_id
    JOIN modules m ON m.module_id = v.board_id
    WHERE m.price <= 500000
    ORDER BY (m.price <= 500000) DESC,
             CASE WHEN m.price <= 500000 THEN m.performance_score END DESC,
             m.price ASC
    LIMIT 1
), ram AS (
    SELECT v.ram_id AS module_id
    FROM v_ram_board_compat v
    JOIN board ON board.module_id = v.board_id
    JOIN modules m ON m.module_id = v.ram_id
    WHERE m.price <= 500000
    ORDER BY (m.price <= 500000) DESC,
             CASE WHEN m.price <= 500000 THEN m.performance_score END DESC,
             m.price ASC
    LIMIT 1
), gpu AS (
    SELECT g.module_id
    FROM graphic_cards g
    JOIN modules m ON m.module_id = g.module_id
    WHERE m.price <= 500000
    ORDER BY (m.price <= 500000) DESC,
             CASE WHEN m.price <= 500000 THEN m.performance_score END DESC,
             m.price ASC
    LIMIT 1
), psu AS (
    SELECT v.power_id AS module_id
    FROM v_gpu_power_compat v
    JOIN gpu ON gpu.module_id = v.gpu_id
    JOIN modules m ON m.module_id = v.power_id
    WHERE m.price <= 500000
    ORDER BY (m.price <= 500000) DESC,
             CASE WHEN m.price <= 500000 THEN m.performance_score END DESC,
             m.price ASC
    LIMIT 1
), ssd AS (
    SELECT s.module_id
    FROM ssds s
    JOIN modules m ON m.module_id = s.module_id
    WHERE m.price <= 500000
    ORDER BY (m.price <= 500000) DESC,
             CASE WHEN m.price <= 500000 THEN m.performance_score END DESC,
             m.price ASC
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

- 걸린 규칙: any of /3000000/; 견적: 합계 1,786,000 ≥ 2,700,000

#### Q39 제일 싼 모니터

1행 · 생성 1492 ms (시도 1) · 실행 2 ms · 규칙 4/4

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, mon.screen_size, mon.resolution, mon.panel_type, mon.refresh_rate, mon.aspect_ratio FROM modules m JOIN monitors mon ON mon.module_id = m.module_id ORDER BY m.price ASC LIMIT 1
```

#### Q40 램 16기가 싼거 머있음

26행 · 생성 1516 ms (시도 1) · 실행 2 ms · 규칙 4/4

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, r.memory_spec, r.capacity, r.clock, r.package_count FROM modules m JOIN rams r ON r.module_id = m.module_id WHERE r.capacity = 16 ORDER BY m.price ASC
```

#### Q41 그래픽카드 성능 점수 높은 순으로 보여줘

100행 · 생성 1462 ms (시도 1) · 실행 2 ms · 규칙 2/2

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, g.chipset, g.memory_type, g.memory_capacity, g.length_mm, g.recommended_power, g.uses_16pin, g.pcie_8pin_count, g.ports FROM modules m JOIN graphic_cards g ON g.module_id = m.module_id ORDER BY m.performance_score DESC
```

#### Q44 그래픽카드 추천해줘

5행 · 생성 1887 ms (시도 1) · 실행 1 ms · 규칙 1/1

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, g.chipset, g.memory_type, g.memory_capacity, g.length_mm, g.recommended_power, g.uses_16pin, g.pcie_8pin_count, g.ports FROM modules m JOIN graphic_cards g ON g.module_id = m.module_id JOIN categories c ON m.category_id = c.category_id WHERE c.category_name = 'GPU' ORDER BY m.performance_score DESC LIMIT 5
```

#### Q48 모든 부품을 가격순으로 전부 보여줘

100행 · 생성 1176 ms (시도 1) · 실행 2 ms · 규칙 2/2

```sql
SELECT m.*, c.category_name FROM modules m JOIN categories c ON m.category_id = c.category_id ORDER BY m.price ASC
```

#### H01 가성비 좋은 그래픽카드 추천해줘

5행 · 생성 1136 ms (시도 1) · 실행 2 ms · 규칙 2/2

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, g.chipset, g.memory_capacity, ROUND(m.performance_score / m.price * 10000, 2) AS score_per_10k_won FROM modules m JOIN graphic_cards g ON g.module_id = m.module_id ORDER BY m.performance_score / m.price DESC LIMIT 5
```

#### H02 게임용 그래픽카드 보여줘

100행 · 생성 1428 ms (시도 1) · 실행 2 ms · 규칙 1/1

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, g.chipset, g.memory_type, g.memory_capacity, g.length_mm, g.recommended_power, g.uses_16pin, g.pcie_8pin_count, g.ports FROM modules m JOIN graphic_cards g ON g.module_id = m.module_id JOIN categories c ON c.category_id = m.category_id WHERE c.category_name = 'GPU' ORDER BY m.performance_score DESC
```

#### H04 고사양 CPU 알려줘

100행 · 생성 1656 ms (시도 1) · 실행 2 ms · 규칙 2/2

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, c.socket, c.cores, c.threads, c.has_graphics, c.clock_speed, c.tdp_watt, c.overclockable FROM modules m JOIN cpus c ON c.module_id = m.module_id WHERE m.category_id = (SELECT category_id FROM categories WHERE category_name = 'CPU') ORDER BY m.performance_score DESC
```

#### H05 저렴한 메인보드 몇 개만

5행 · 생성 1295 ms (시도 1) · 실행 2 ms · 규칙 4/4

```sql
SELECT m.*, mb.* FROM modules m JOIN main_boards mb ON mb.module_id = m.module_id ORDER BY m.price ASC LIMIT 5
```

#### H07 램 추천해줘

100행 · 생성 1658 ms (시도 1) · 실행 2 ms · 규칙 1/1

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, r.memory_spec, r.capacity, r.clock, r.package_count FROM modules m JOIN rams r ON r.module_id = m.module_id WHERE m.category_id = (SELECT category_id FROM categories WHERE category_name = 'RAM') ORDER BY m.performance_score DESC, m.price ASC
```

#### H08 4K 게임 돌릴 수 있는 그래픽카드

100행 · 생성 1716 ms (시도 1) · 실행 2 ms · 규칙 2/2

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, g.chipset, g.memory_type, g.memory_capacity, g.length_mm, g.recommended_power, g.uses_16pin, g.pcie_8pin_count, g.ports FROM modules m JOIN graphic_cards g ON g.module_id = m.module_id WHERE g.memory_capacity >= 8 AND m.performance_score >= 20000 ORDER BY m.performance_score DESC, m.price ASC
```

#### H09 RTX 5070이랑 RTX 5060 사양 비교해줘

10행 · 생성 1327 ms (시도 1) · 실행 2 ms · 규칙 4/4

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, g.chipset, g.memory_type, g.memory_capacity, g.length_mm, g.recommended_power, g.uses_16pin, g.pcie_8pin_count, g.ports FROM modules m JOIN graphic_cards g ON g.module_id = m.module_id WHERE g.chipset IN ('GeForce RTX 5070','GeForce RTX 5060') ORDER BY g.chipset
```

#### P01 B650 칩셋 메인보드 보여줘

20행 · 생성 1157 ms (시도 1) · 실행 1 ms · 규칙 3/3

```sql
SELECT m.*, mb.socket, mb.form_factor, mb.memory_spec, mb.memory_slots, mb.max_memory_gb, mb.has_video_output, mb.chipset FROM modules m JOIN main_boards mb ON mb.module_id = m.module_id WHERE mb.chipset = 'B650' ORDER BY m.price ASC
```

#### P02 OLED 모니터 전부 보여줘

28행 · 생성 1166 ms (시도 1) · 실행 2 ms · 규칙 3/3

```sql
SELECT m.*, mo.screen_size, mo.resolution, mo.panel_type, mo.refresh_rate, mo.aspect_ratio FROM modules m JOIN monitors mo ON mo.module_id = m.module_id WHERE mo.panel_type = 'OLED' ORDER BY m.price ASC
```

#### P03 주사율 240Hz 이상 모니터

39행 · 생성 1518 ms (시도 1) · 실행 1 ms · 규칙 3/3

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, mo.screen_size, mo.resolution, mo.panel_type, mo.refresh_rate, mo.aspect_ratio FROM modules m JOIN monitors mo ON mo.module_id = m.module_id WHERE mo.refresh_rate >= 240 ORDER BY m.price ASC
```

#### P04 21:9 울트라와이드 모니터 보여줘

16행 · 생성 1140 ms (시도 1) · 실행 1 ms · 규칙 3/3

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, mo.screen_size, mo.resolution, mo.panel_type, mo.refresh_rate, mo.aspect_ratio FROM modules m JOIN monitors mo ON mo.module_id = m.module_id WHERE mo.aspect_ratio = '21:9' ORDER BY m.price ASC
```

#### P05 27인치 QHD 모니터

45행 · 생성 1591 ms (시도 1) · 실행 2 ms · 규칙 4/4

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, mo.screen_size, mo.resolution, mo.panel_type, mo.refresh_rate, mo.aspect_ratio FROM modules m JOIN monitors mo ON mo.module_id = m.module_id WHERE mo.screen_size = 27 AND mo.resolution LIKE '%2560x1440%' ORDER BY m.price ASC
```

#### P06 GDDR7 그래픽카드 보여줘

35행 · 생성 1053 ms (시도 1) · 실행 1 ms · 규칙 3/3

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, g.chipset, g.memory_type, g.memory_capacity, g.length_mm, g.recommended_power, g.uses_16pin, g.pcie_8pin_count, g.ports FROM modules m JOIN graphic_cards g ON g.module_id = m.module_id WHERE g.memory_type = 'GDDR7'
```

#### P07 VRAM 16GB 이상인 RTX 그래픽카드

41행 · 생성 1438 ms (시도 1) · 실행 1 ms · 규칙 4/4

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, g.chipset, g.memory_type, g.memory_capacity, g.length_mm, g.recommended_power, g.uses_16pin, g.pcie_8pin_count, g.ports FROM modules m JOIN graphic_cards g ON g.module_id = m.module_id WHERE g.memory_capacity >= 16 AND g.chipset LIKE '%RTX%' ORDER BY m.price ASC
```

#### P08 RTX 4060 Ti 그래픽카드 전부

10행 · 생성 1335 ms (시도 1) · 실행 1 ms · 규칙 3/3

```sql
SELECT m.*, g.* FROM modules m JOIN graphic_cards g ON g.module_id = m.module_id WHERE g.chipset LIKE '%RTX 4060 Ti%'
```

#### P09 길이 250mm 이하 그래픽카드

38행 · 생성 1476 ms (시도 1) · 실행 1 ms · 규칙 3/3

```sql
SELECT m.*, g.* FROM modules m JOIN graphic_cards g ON g.module_id = m.module_id WHERE g.length_mm <= 250 ORDER BY g.length_mm ASC
```

#### P10 16핀 쓰는 그래픽카드 알려줘

39행 · 생성 1345 ms (시도 1) · 실행 2 ms · 규칙 3/3

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, g.chipset, g.memory_type, g.memory_capacity, g.length_mm, g.recommended_power, g.uses_16pin, g.pcie_8pin_count, g.ports FROM modules m JOIN graphic_cards g ON g.module_id = m.module_id WHERE g.uses_16pin = 1 ORDER BY m.price ASC
```

#### P11 SFX 파워 보여줘

13행 · 생성 1327 ms (시도 1) · 실행 1 ms · 규칙 3/3

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, p.rated_power, p.has_16pin, p.pcie_8pin_count, p.certification, p.form_factor FROM modules m JOIN power p ON p.module_id = m.module_id WHERE p.form_factor = 'SFX' ORDER BY m.price ASC
```

#### P12 골드 등급 750W 파워

20행 · 생성 1688 ms (시도 1) · 실행 2 ms · 규칙 4/4

```sql
SELECT m.*, p.rated_power, p.certification, p.has_16pin, p.pcie_8pin_count, p.form_factor FROM modules m JOIN power p ON p.module_id = m.module_id WHERE p.rated_power = 750 AND p.certification = '80PLUS GOLD' ORDER BY m.price ASC
```

#### P13 1000W 이상 티타늄 파워

5행 · 생성 1229 ms (시도 1) · 실행 1 ms · 규칙 3/4

```sql
SELECT m.name, p.rated_power, p.certification, m.price FROM modules m JOIN power p ON p.module_id = m.module_id WHERE p.rated_power >= 1000 AND p.certification = '80PLUS TITANIUM' ORDER BY m.price ASC
```

- 걸린 규칙: 정답 결과 일치 (set)

#### P14 2TB SSD 중 읽기 속도 7000 이상

23행 · 생성 1678 ms (시도 1) · 실행 1 ms · 규칙 3/3

```sql
SELECT m.*, s.capacity, s.read_speed FROM modules m JOIN ssds s ON s.module_id = m.module_id WHERE s.capacity BETWEEN 1920 AND 2048 AND s.read_speed >= 7000
```

#### P15 2.5인치 SSD 보여줘

32행 · 생성 1155 ms (시도 1) · 실행 2 ms · 규칙 3/3

```sql
SELECT m.*, s.* FROM modules m JOIN ssds s ON s.module_id = m.module_id WHERE s.form_factor = '2.5인치'
```

#### P16 Seagate HDD 중 8TB 이상

33행 · 생성 1152 ms (시도 1) · 실행 2 ms · 규칙 4/4

```sql
SELECT m.*, h.* FROM modules m JOIN hdds h ON h.module_id = m.module_id WHERE m.brand = 'Seagate' AND h.capacity >= 8 ORDER BY m.price ASC
```

#### P17 DDR5 6000MT/s 32GB 램

15행 · 생성 1197 ms (시도 1) · 실행 1 ms · 규칙 5/5

```sql
SELECT m.*, r.* FROM modules m JOIN rams r ON r.module_id = m.module_id WHERE r.memory_spec = 'DDR5' AND r.clock = 6000 AND r.capacity = 32 ORDER BY m.price ASC
```

#### P18 2개짜리 키트로 된 64GB 램

30행 · 생성 1221 ms (시도 1) · 실행 1 ms · 규칙 4/4

```sql
SELECT m.*, r.memory_spec, r.capacity, r.clock, r.package_count FROM modules m JOIN rams r ON r.module_id = m.module_id WHERE r.capacity = 64 AND r.package_count = 2
```

#### P19 AM5 CPU 중 내장그래픽 있는 것

24행 · 생성 1268 ms (시도 1) · 실행 1 ms · 규칙 4/4

```sql
SELECT m.*, c.socket, c.cores, c.threads, c.has_graphics, c.clock_speed, c.tdp_watt, c.overclockable FROM modules m JOIN cpus c ON c.module_id = m.module_id WHERE c.socket = 'AM5' AND c.has_graphics = 1 ORDER BY m.price ASC
```

#### P20 TDP 65W 이하 CPU

99행 · 생성 1374 ms (시도 1) · 실행 2 ms · 규칙 3/3

```sql
SELECT m.*, c.tdp_watt, c.cores, c.threads, c.socket, c.clock_speed, c.has_graphics, c.overclockable FROM modules m JOIN cpus c ON c.module_id = m.module_id WHERE c.tdp_watt <= 65 ORDER BY m.price ASC
```

#### P21 오버클럭 되는 LGA1700 CPU

24행 · 생성 1322 ms (시도 1) · 실행 1 ms · 규칙 4/4

```sql
SELECT m.*, c.* FROM modules m JOIN cpus c ON c.module_id = m.module_id WHERE c.overclockable = 1 AND c.socket = 'LGA1700'
```

#### P22 16코어 이상 CPU 가격 낮은 순

40행 · 생성 1578 ms (시도 1) · 실행 2 ms · 규칙 4/4

```sql
SELECT m.* FROM modules m JOIN cpus c ON c.module_id = m.module_id WHERE c.cores >= 16 ORDER BY m.price ASC
```

#### P23 Z790 보드 중 DDR5 지원하는 것

18행 · 생성 1655 ms (시도 1) · 실행 1 ms · 규칙 4/4

```sql
SELECT m.* FROM modules m JOIN main_boards mb ON mb.module_id = m.module_id WHERE mb.chipset = 'Z790' AND mb.memory_spec = 'DDR5' ORDER BY m.price ASC
```

#### P24 메모리 슬롯이 2개인 메인보드

30행 · 생성 1138 ms (시도 1) · 실행 1 ms · 규칙 3/3

```sql
SELECT m.*, mb.* FROM modules m JOIN main_boards mb ON mb.module_id = m.module_id WHERE mb.memory_slots = 2 ORDER BY m.price ASC
```

#### P25 라이젠7 7800X3D랑 맞는 메인보드

59행 · 생성 1690 ms (시도 1) · 실행 2 ms · 규칙 2/2

```sql
SELECT m.module_id, m.name, m.brand, m.price, m.performance_score, m.image_url FROM v_cpu_board_compat v JOIN modules m ON m.module_id = v.board_id WHERE v.cpu_id = (SELECT mc.module_id FROM modules mc JOIN cpus c ON c.module_id = mc.module_id WHERE mc.name LIKE '%7800X3D%' ORDER BY mc.price ASC LIMIT 1) ORDER BY m.price ASC
```

#### P26 MSI 메인보드 중 가장 싼 것

1행 · 생성 1231 ms (시도 1) · 실행 2 ms · 규칙 4/4

```sql
SELECT m.* FROM modules m JOIN main_boards mb ON mb.module_id = m.module_id WHERE m.brand = 'MSI' ORDER BY m.price ASC LIMIT 1
```

#### P27 그래픽카드 브랜드별 개수

11행 · 생성 1110 ms (시도 1) · 실행 2 ms · 규칙 4/4

```sql
SELECT m.brand, COUNT(*) AS count FROM modules m JOIN graphic_cards g ON g.module_id = m.module_id GROUP BY m.brand ORDER BY count DESC
```

#### P28 카테고리마다 가장 싼 부품

10행 · 생성 1168 ms (시도 1) · 실행 74 ms · 규칙 2/2

```sql
SELECT c.category_name, m.*
FROM modules m
JOIN categories c ON m.category_id = c.category_id
WHERE m.price = (
    SELECT MIN(price)
    FROM modules
    WHERE category_id = m.category_id
)
ORDER BY c.category_id
```

#### J01 50만원 이하로 컴퓨터 견적 맞춰줘

4행 · 생성 4709 ms (시도 1) · 실행 6 ms · 규칙 8/9

```sql
WITH cpu AS (SELECT c.module_id FROM cpus c JOIN modules m ON m.module_id = c.module_id WHERE m.price <= 100000 ORDER BY (m.price <= 100000) DESC, CASE WHEN m.price <= 100000 THEN m.performance_score END DESC, m.price ASC LIMIT 1), board AS (SELECT v.board_id AS module_id FROM v_cpu_board_compat v JOIN cpu ON cpu.module_id = v.cpu_id JOIN modules m ON m.module_id = v.board_id WHERE m.price <= 80000 ORDER BY (m.price <= 80000) DESC, CASE WHEN m.price <= 80000 THEN m.performance_score END DESC, m.price ASC LIMIT 1), ram AS (SELECT v.ram_id AS module_id FROM v_ram_board_compat v JOIN board ON board.module_id = v.board_id JOIN modules m ON m.module_id = v.ram_id WHERE m.price <= 80000 ORDER BY (m.price <= 80000) DESC, CASE WHEN m.price <= 80000 THEN m.performance_score END DESC, m.price ASC LIMIT 1), gpu AS (SELECT g.module_id FROM graphic_cards g JOIN modules m ON m.module_id = g.module_id WHERE m.price <= 120000 ORDER BY (m.price <= 120000) DESC, CASE WHEN m.price <= 120000 THEN m.performance_score END DESC, m.price ASC LIMIT 1), psu AS (SELECT v.power_id AS module_id FROM v_gpu_power_compat v JOIN gpu ON gpu.module_id = v.gpu_id JOIN modules m ON m.module_id = v.power_id WHERE m.price <= 50000 ORDER BY (m.price <= 50000) DESC, CASE WHEN m.price <= 50000 THEN m.performance_score END DESC, m.price ASC LIMIT 1), ssd AS (SELECT s.module_id FROM ssds s JOIN modules m ON m.module_id = s.module_id WHERE m.price <= 70000 ORDER BY (m.price <= 70000) DESC, CASE WHEN m.price <= 70000 THEN m.performance_score END DESC, m.price ASC LIMIT 1), picked AS (SELECT module_id FROM cpu UNION ALL SELECT module_id FROM board UNION ALL SELECT module_id FROM ram UNION ALL SELECT module_id FROM gpu UNION ALL SELECT module_id FROM psu UNION ALL SELECT module_id FROM ssd) SELECT ct.category_name, m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, SUM(m.price) OVER () AS total_price FROM picked p JOIN modules m ON m.module_id = p.module_id JOIN categories ct ON ct.category_id = m.category_id ORDER BY m.category_id
```

- 걸린 규칙: 견적: POWER 칸 있음

#### J02 80만원으로 사무용 컴퓨터 견적 맞춰줘. 그래픽카드 없이 내장그래픽으로

5행 · 생성 4483 ms (시도 1) · 실행 5 ms · 규칙 9/9

```sql
WITH cpu AS (SELECT c.module_id FROM cpus c JOIN modules m ON m.module_id = c.module_id WHERE c.has_graphics = 1 AND m.price <= 200000 ORDER BY (m.price <= 200000) DESC, CASE WHEN m.price <= 200000 THEN m.performance_score END DESC, m.price ASC LIMIT 1), board AS (SELECT v.board_id AS module_id FROM v_cpu_board_compat v JOIN cpu ON cpu.module_id = v.cpu_id JOIN modules m ON m.module_id = v.board_id WHERE m.price <= 150000 ORDER BY (m.price <= 150000) DESC, CASE WHEN m.price <= 150000 THEN m.performance_score END DESC, m.price ASC LIMIT 1), ram AS (SELECT v.ram_id AS module_id FROM v_ram_board_compat v JOIN board ON board.module_id = v.board_id JOIN modules m ON m.module_id = v.ram_id WHERE m.price <= 100000 ORDER BY (m.price <= 100000) DESC, CASE WHEN m.price <= 100000 THEN m.performance_score END DESC, m.price ASC LIMIT 1), ssd AS (SELECT s.module_id FROM ssds s JOIN modules m ON m.module_id = s.module_id WHERE m.price <= 150000 ORDER BY (m.price <= 150000) DESC, CASE WHEN m.price <= 150000 THEN m.performance_score END DESC, m.price ASC LIMIT 1), psu AS (SELECT p.module_id FROM power p JOIN modules m ON m.module_id = p.module_id WHERE m.price <= 100000 ORDER BY (m.price <= 100000) DESC, CASE WHEN m.price <= 100000 THEN m.performance_score END DESC, m.price ASC LIMIT 1), picked AS (SELECT module_id FROM cpu UNION ALL SELECT module_id FROM board UNION ALL SELECT module_id FROM ram UNION ALL SELECT module_id FROM ssd UNION ALL SELECT module_id FROM psu) SELECT ct.category_name, m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, SUM(m.price) OVER () AS total_price FROM picked p JOIN modules m ON m.module_id = p.module_id JOIN categories ct ON ct.category_id = m.category_id ORDER BY m.category_id
```

#### J03 500만원으로 최고 사양 게이밍 컴퓨터 견적 맞춰줘

6행 · 생성 4840 ms (시도 1) · 실행 5 ms · 규칙 11/11

```sql
WITH cpu AS (SELECT c.module_id FROM cpus c JOIN modules m ON m.module_id = c.module_id ORDER BY (m.price <= 1000000) DESC, CASE WHEN m.price <= 1000000 THEN m.performance_score END DESC, m.price ASC LIMIT 1), board AS (SELECT v.board_id AS module_id FROM v_cpu_board_compat v JOIN cpu ON cpu.module_id = v.cpu_id JOIN modules m ON m.module_id = v.board_id ORDER BY (m.price <= 500000) DESC, CASE WHEN m.price <= 500000 THEN m.performance_score END DESC, m.price ASC LIMIT 1), ram AS (SELECT v.ram_id AS module_id FROM v_ram_board_compat v JOIN board ON board.module_id = v.board_id JOIN modules m ON m.module_id = v.ram_id ORDER BY (m.price <= 500000) DESC, CASE WHEN m.price <= 500000 THEN m.performance_score END DESC, m.price ASC LIMIT 1), gpu AS (SELECT g.module_id FROM graphic_cards g JOIN modules m ON m.module_id = g.module_id ORDER BY (m.price <= 2000000) DESC, CASE WHEN m.price <= 2000000 THEN m.performance_score END DESC, m.price ASC LIMIT 1), psu AS (SELECT v.power_id AS module_id FROM v_gpu_power_compat v JOIN gpu ON gpu.module_id = v.gpu_id JOIN modules m ON m.module_id = v.power_id ORDER BY (m.price <= 500000) DESC, CASE WHEN m.price <= 500000 THEN m.performance_score END DESC, m.price ASC LIMIT 1), ssd AS (SELECT s.module_id FROM ssds s JOIN modules m ON m.module_id = s.module_id ORDER BY (m.price <= 500000) DESC, CASE WHEN m.price <= 500000 THEN m.performance_score END DESC, m.price ASC LIMIT 1), picked AS (SELECT module_id FROM cpu UNION ALL SELECT module_id FROM board UNION ALL SELECT module_id FROM ram UNION ALL SELECT module_id FROM gpu UNION ALL SELECT module_id FROM psu UNION ALL SELECT module_id FROM ssd) SELECT ct.category_name, m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, SUM(m.price) OVER () AS total_price FROM picked p JOIN modules m ON m.module_id = p.module_id JOIN categories ct ON ct.category_id = m.category_id ORDER BY m.category_id
```

#### J04 100만원 이상 예산으로 컴퓨터 견적 맞춰줘.

6행 · 생성 2643 ms (시도 1) · 실행 3 ms · 규칙 11/11

```sql
WITH cpu AS (SELECT c.module_id FROM cpus c JOIN modules m ON m.module_id = c.module_id ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), board AS (SELECT v.board_id AS module_id FROM v_cpu_board_compat v JOIN cpu ON cpu.module_id = v.cpu_id JOIN modules m ON m.module_id = v.board_id ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), ram AS (SELECT v.ram_id AS module_id FROM v_ram_board_compat v JOIN board ON board.module_id = v.board_id JOIN rams r ON r.module_id = v.ram_id JOIN modules m ON m.module_id = v.ram_id ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), gpu AS (SELECT g.module_id FROM graphic_cards g JOIN modules m ON m.module_id = g.module_id ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), psu AS (SELECT v.power_id AS module_id FROM v_gpu_power_compat v JOIN gpu ON gpu.module_id = v.gpu_id JOIN modules m ON m.module_id = v.power_id ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), ssd AS (SELECT s.module_id FROM ssds s JOIN modules m ON m.module_id = s.module_id ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), picked AS (SELECT module_id FROM cpu UNION ALL SELECT module_id FROM board UNION ALL SELECT module_id FROM ram UNION ALL SELECT module_id FROM gpu UNION ALL SELECT module_id FROM psu UNION ALL SELECT module_id FROM ssd) SELECT ct.category_name, m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, SUM(m.price) OVER () AS total_price FROM picked p JOIN modules m ON m.module_id = p.module_id JOIN categories ct ON ct.category_id = m.category_id ORDER BY m.category_id
```

#### J05 배틀그라운드, 포토샵 용도로 컴퓨터 견적 맞춰줘.

6행 · 생성 4253 ms (시도 1) · 실행 8 ms · 규칙 10/10

```sql
WITH cpu AS (
 SELECT c.module_id
 FROM cpus c
 JOIN modules m ON m.module_id = c.module_id
 WHERE c.cores >= 4
 ORDER BY m.performance_score DESC, m.price ASC
 LIMIT 1
),
board AS (
 SELECT v.board_id AS module_id
 FROM v_cpu_board_compat v
 JOIN cpu ON cpu.module_id = v.cpu_id
 JOIN modules m ON m.module_id = v.board_id
 ORDER BY m.performance_score DESC, m.price ASC
 LIMIT 1
),
ram AS (
 SELECT v.ram_id AS module_id
 FROM v_ram_board_compat v
 JOIN board ON board.module_id = v.board_id
 JOIN rams r ON r.module_id = v.ram_id
 JOIN modules m ON m.module_id = v.ram_id
 WHERE r.capacity >= 16
 ORDER BY m.performance_score DESC, m.price ASC
 LIMIT 1
),
gpu AS (
 SELECT g.module_id
 FROM graphic_cards g
 JOIN modules m ON m.module_id = g.module_id
 WHERE g.memory_capacity >= 4
 ORDER BY m.performance_score DESC, m.price ASC
 LIMIT 1
),
psu AS (
 SELECT v.power_id AS module_id
 FROM v_gpu_power_compat v
 JOIN gpu ON gpu.module_id = v.gpu_id
 JOIN modules m ON m.module_id = v.power_id
 ORDER BY m.performance_score DESC, m.price ASC
 LIMIT 1
),
ssd AS (
 SELECT s.module_id
 FROM ssds s
 JOIN modules m ON m.module_id = s.module_id
 WHERE s.capacity >= 30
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
SELECT ct.category_name, m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url,
       SUM(m.price) OVER () AS total_price
FROM picked p
JOIN modules m ON m.module_id = p.module_id
JOIN categories ct ON ct.category_id = m.category_id
ORDER BY m.category_id
```

#### Q21 50만원 이하 그래픽카드를 VRAM 큰 순서로 보여줘

46행 · 생성 1328 ms (시도 1) · 실행 2 ms · 규칙 4/4

```sql
SELECT m.*, g.memory_capacity FROM modules m JOIN graphic_cards g ON g.module_id = m.module_id WHERE m.price <= 500000 ORDER BY g.memory_capacity DESC
```

#### Q22 AM4 소켓 CPU 중 6코어 이상인 것

32행 · 생성 1265 ms (시도 1) · 실행 1 ms · 규칙 4/4

```sql
SELECT m.*, c.cores, c.threads, c.has_graphics, c.clock_speed, c.tdp_watt, c.overclockable FROM modules m JOIN cpus c ON c.module_id = m.module_id WHERE c.socket = 'AM4' AND c.cores >= 6
```

#### Q23 DDR4 램 중 3200MT/s 이상인 제품 싼 순서로

57행 · 생성 1397 ms (시도 1) · 실행 2 ms · 규칙 5/5

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, r.memory_spec, r.capacity, r.clock, r.package_count FROM modules m JOIN rams r ON r.module_id = m.module_id WHERE r.memory_spec = 'DDR4' AND r.clock >= 3200 ORDER BY m.price ASC
```

#### Q24 Mini-ITX 메인보드 전부 보여줘

10행 · 생성 1202 ms (시도 1) · 실행 1 ms · 규칙 3/3

```sql
SELECT m.*, mb.* FROM modules m JOIN main_boards mb ON mb.module_id = m.module_id WHERE mb.form_factor = 'Mini-ITX'
```

#### Q25 850W 이상 플래티넘 등급 파워 알려줘

17행 · 생성 52334 ms (시도 1) · 실행 1 ms · 규칙 3/4

```sql
SELECT m.name, p.rated_power, p.certification, m.price FROM modules m JOIN power p ON p.module_id = m.module_id WHERE p.rated_power >= 850 AND p.certification = '80PLUS PLATINUM' ORDER BY m.price ASC
```

- 걸린 규칙: 정답 결과 일치 (set)

#### Q26 M.2 SSD 중 쓰기 속도가 가장 빠른 3개

3행 · 생성 1055 ms (시도 1) · 실행 1 ms · 규칙 5/5

```sql
SELECT m.*, s.write_speed FROM modules m JOIN ssds s ON s.module_id = m.module_id WHERE s.form_factor = 'M.2 2280' ORDER BY s.write_speed DESC LIMIT 3
```

- 정답에 있는데 빠진 키: 887, 888, 889
- 정답에 없는데 나온 키: 없음

#### Q27 7200RPM HDD 중 4TB 이상

100행 · 생성 1134 ms (시도 1) · 실행 2 ms · 규칙 4/4

```sql
SELECT m.*, h.interface_type, h.capacity, h.rpm, h.buffer_memory FROM modules m JOIN hdds h ON h.module_id = m.module_id WHERE h.rpm = 7200 AND h.capacity >= 4 ORDER BY m.price ASC
```

- 정답에 있는데 빠진 키: 961, 983, 995
- 정답에 없는데 나온 키: 없음

#### Q28 32인치 4K 모니터 보여줘

22행 · 생성 1450 ms (시도 1) · 실행 2 ms · 규칙 4/4

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, mo.screen_size, mo.resolution, mo.panel_type, mo.refresh_rate, mo.aspect_ratio FROM modules m JOIN monitors mo ON mo.module_id = m.module_id WHERE mo.screen_size = 32 AND mo.resolution LIKE '%3840x2160%' ORDER BY m.price ASC
```

#### Q29 i5-13600K에 맞는 메인보드 중 경고 없는 것

27행 · 생성 2055 ms (시도 1) · 실행 6 ms · 규칙 4/4

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url FROM v_cpu_board_compat v JOIN main_boards mb ON mb.module_id = v.board_id JOIN modules m ON m.module_id = v.board_id LEFT JOIN v_cpu_board_warnings w ON w.cpu_id = v.cpu_id AND w.board_id = v.board_id WHERE v.cpu_id = (SELECT mc.module_id FROM modules mc JOIN cpus c ON c.module_id = mc.module_id WHERE mc.name LIKE '%i5-13600K%' LIMIT 1) AND w.warning_code IS NULL ORDER BY m.price ASC
```

#### Q30 RTX 5070에 충분한 파워 중 가장 싼 3개

3행 · 생성 15055 ms (시도 1) · 실행 3 ms · 규칙 4/4

```sql
SELECT m.*, p.rated_power, p.certification, p.has_16pin, p.pcie_8pin_count FROM power p JOIN modules m ON m.module_id = p.module_id WHERE p.module_id IN (SELECT v.power_id FROM v_gpu_power_compat v JOIN graphic_cards g ON g.module_id = v.gpu_id WHERE g.chipset = 'GeForce RTX 5070') ORDER BY m.price ASC LIMIT 3
```

#### Q31 제조사별 메인보드 평균 가격

4행 · 생성 1084 ms (시도 1) · 실행 2 ms · 규칙 3/3

```sql
SELECT m.brand, AVG(m.price) AS avg_price FROM modules m JOIN main_boards mb ON mb.module_id = m.module_id GROUP BY m.brand ORDER BY avg_price ASC
```

#### Q32 내가 저장한 구성에 경고 있는지 알려줘

0행 · 생성 1320 ms (시도 1) · 실행 8 ms · 규칙 2/2

```sql
SELECT vb.build_id,
       GROUP_CONCAT(wr.warning_code) AS warnings,
       SUM(wr.penalty) AS total_penalty,
       GROUP_CONCAT(wr.message, '; ') AS messages
FROM v_build_warnings vb
JOIN warning_rules wr ON wr.warning_code = vb.warning_code
GROUP BY vb.build_id
ORDER BY total_penalty ASC
```

#### Q33 배틀그라운드 용도로 150만원 이하 예산의 컴퓨터 견적 맞춰줘.

6행 · 생성 4565 ms (시도 1) · 실행 5 ms · 규칙 12/13

```sql
WITH cpu AS (
    SELECT c.module_id
    FROM cpus c
    JOIN modules m ON m.module_id = c.module_id
    WHERE c.cores >= 4
      AND m.price <= 300000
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
    WHERE r.capacity >= 16
      AND m.price <= 150000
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
      AND m.price <= 600000
    ORDER BY (m.price <= 600000) DESC,
             CASE WHEN m.price <= 600000 THEN m.performance_score END DESC,
             m.price ASC
    LIMIT 1
),
psu AS (
    SELECT v.power_id AS module_id
    FROM v_gpu_power_compat v
    JOIN gpu ON gpu.module_id = v.gpu_id
    JOIN modules m ON m.module_id = v.power_id
    WHERE m.price <= 150000
    ORDER BY (m.price <= 150000) DESC,
             CASE WHEN m.price <= 150000 THEN m.performance_score END DESC,
             m.price ASC
    LIMIT 1
),
ssd AS (
    SELECT s.module_id
    FROM ssds s
    JOIN modules m ON m.module_id = s.module_id
    WHERE s.capacity >= 30
      AND m.price <= 150000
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

- 걸린 규칙: any of /1500000/

#### Q34 100만원~200만원 예산으로 컴퓨터 견적 맞춰줘.

6행 · 생성 3360 ms (시도 1) · 실행 4 ms · 규칙 13/14

```sql
WITH cpu AS (SELECT c.module_id FROM cpus c JOIN modules m ON m.module_id = c.module_id ORDER BY (m.price <= 600000) DESC, CASE WHEN m.price <= 600000 THEN m.performance_score END DESC, m.price ASC LIMIT 1), board AS (SELECT v.board_id AS module_id FROM v_cpu_board_compat v JOIN cpu ON cpu.module_id = v.cpu_id JOIN modules m ON m.module_id = v.board_id ORDER BY (m.price <= 300000) DESC, CASE WHEN m.price <= 300000 THEN m.performance_score END DESC, m.price ASC LIMIT 1), ram AS (SELECT v.ram_id AS module_id FROM v_ram_board_compat v JOIN board ON board.module_id = v.board_id JOIN modules m ON m.module_id = v.ram_id ORDER BY (m.price <= 200000) DESC, CASE WHEN m.price <= 200000 THEN m.performance_score END DESC, m.price ASC LIMIT 1), gpu AS (SELECT g.module_id FROM graphic_cards g JOIN modules m ON m.module_id = g.module_id ORDER BY (m.price <= 500000) DESC, CASE WHEN m.price <= 500000 THEN m.performance_score END DESC, m.price ASC LIMIT 1), psu AS (SELECT v.power_id AS module_id FROM v_gpu_power_compat v JOIN gpu ON gpu.module_id = v.gpu_id JOIN modules m ON m.module_id = v.power_id ORDER BY (m.price <= 150000) DESC, CASE WHEN m.price <= 150000 THEN m.performance_score END DESC, m.price ASC LIMIT 1), ssd AS (SELECT s.module_id FROM ssds s JOIN modules m ON m.module_id = s.module_id ORDER BY (m.price <= 250000) DESC, CASE WHEN m.price <= 250000 THEN m.performance_score END DESC, m.price ASC LIMIT 1), picked AS (SELECT module_id FROM cpu UNION ALL SELECT module_id FROM board UNION ALL SELECT module_id FROM ram UNION ALL SELECT module_id FROM gpu UNION ALL SELECT module_id FROM psu UNION ALL SELECT module_id FROM ssd) SELECT ct.category_name, m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, SUM(m.price) OVER () AS total_price FROM picked p JOIN modules m ON m.module_id = p.module_id JOIN categories ct ON ct.category_id = m.category_id ORDER BY m.category_id
```

- 걸린 규칙: any of /2000000/

#### Q35 프리미어 프로 용도로 컴퓨터 견적 맞춰줘. 램은 32GB 이상으로

6행 · 생성 3626 ms (시도 1) · 실행 2 ms · 규칙 12/12

```sql
WITH cpu AS (SELECT c.module_id FROM cpus c JOIN modules m ON m.module_id = c.module_id WHERE c.cores >= 8 ORDER BY m.price ASC LIMIT 1), board AS (SELECT v.board_id AS module_id FROM v_cpu_board_compat v JOIN cpu ON cpu.module_id = v.cpu_id JOIN modules m ON m.module_id = v.board_id ORDER BY m.price ASC LIMIT 1), ram AS (SELECT v.ram_id AS module_id FROM v_ram_board_compat v JOIN board ON board.module_id = v.board_id JOIN rams r ON r.module_id = v.ram_id JOIN modules m ON m.module_id = v.ram_id WHERE r.capacity >= 32 ORDER BY m.price ASC LIMIT 1), gpu AS (SELECT g.module_id FROM graphic_cards g JOIN modules m ON m.module_id = g.module_id WHERE g.memory_capacity >= 8 ORDER BY m.price ASC LIMIT 1), psu AS (SELECT v.power_id AS module_id FROM v_gpu_power_compat v JOIN gpu ON gpu.module_id = v.gpu_id JOIN modules m ON m.module_id = v.power_id ORDER BY m.price ASC LIMIT 1), ssd AS (SELECT s.module_id FROM ssds s JOIN modules m ON m.module_id = s.module_id ORDER BY m.price ASC LIMIT 1), picked AS (SELECT module_id FROM cpu UNION ALL SELECT module_id FROM board UNION ALL SELECT module_id FROM ram UNION ALL SELECT module_id FROM gpu UNION ALL SELECT module_id FROM psu UNION ALL SELECT module_id FROM ssd) SELECT ct.category_name, m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, SUM(m.price) OVER () AS total_price FROM picked p JOIN modules m ON m.module_id = p.module_id JOIN categories ct ON ct.category_id = m.category_id ORDER BY m.category_id
```

#### Q36 롤 할 컴퓨터 100만원으로 맞춰줘

4행 · 생성 6300 ms (시도 1) · 실행 6 ms · 규칙 9/12

```sql
WITH cpu AS (SELECT c.module_id FROM cpus c JOIN modules m ON m.module_id = c.module_id WHERE m.price <= 200000 ORDER BY (m.price <= 200000) DESC, CASE WHEN m.price <= 200000 THEN m.performance_score END DESC, m.price ASC LIMIT 1), board AS (SELECT v.board_id AS module_id FROM v_cpu_board_compat v JOIN cpu ON cpu.module_id = v.cpu_id JOIN modules m ON m.module_id = v.board_id WHERE m.price <= 150000 ORDER BY (m.price <= 150000) DESC, CASE WHEN m.price <= 150000 THEN m.performance_score END DESC, m.price ASC LIMIT 1), ram AS (SELECT v.ram_id AS module_id FROM v_ram_board_compat v JOIN board ON board.module_id = v.board_id JOIN rams r ON r.module_id = v.ram_id JOIN modules m ON m.module_id = v.ram_id WHERE r.capacity >= 16 AND m.price <= 150000 ORDER BY (m.price <= 150000) DESC, CASE WHEN m.price <= 150000 THEN m.performance_score END DESC, m.price ASC LIMIT 1), gpu AS (SELECT g.module_id FROM graphic_cards g JOIN modules m ON m.module_id = g.module_id WHERE g.memory_capacity >= 4 AND m.price <= 200000 ORDER BY (m.price <= 200000) DESC, CASE WHEN m.price <= 200000 THEN m.performance_score END DESC, m.price ASC LIMIT 1), psu AS (SELECT v.power_id AS module_id FROM v_gpu_power_compat v JOIN gpu ON gpu.module_id = v.gpu_id JOIN modules m ON m.module_id = v.power_id WHERE m.price <= 100000 ORDER BY (m.price <= 100000) DESC, CASE WHEN m.price <= 100000 THEN m.performance_score END DESC, m.price ASC LIMIT 1), ssd AS (SELECT s.module_id FROM ssds s JOIN modules m ON m.module_id = s.module_id WHERE s.capacity >= 512 AND m.price <= 150000 ORDER BY (m.price <= 150000) DESC, CASE WHEN m.price <= 150000 THEN m.performance_score END DESC, m.price ASC LIMIT 1), picked AS (SELECT module_id FROM cpu UNION ALL SELECT module_id FROM board UNION ALL SELECT module_id FROM ram UNION ALL SELECT module_id FROM gpu UNION ALL SELECT module_id FROM psu UNION ALL SELECT module_id FROM ssd) SELECT ct.category_name, m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, SUM(m.price) OVER () AS total_price FROM picked p JOIN modules m ON m.module_id = p.module_id JOIN categories ct ON ct.category_id = m.category_id ORDER BY m.category_id
```

- 걸린 규칙: any of /1000000/; 견적: POWER 칸 있음; 견적: GPU 칸 있음

#### Q37 사무용 PC 한 대 조립해줘

5행 · 생성 3073 ms (시도 1) · 실행 3 ms · 규칙 9/9

```sql
WITH cpu AS (SELECT c.module_id FROM cpus c JOIN modules m ON m.module_id = c.module_id WHERE c.has_graphics = 1 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), board AS (SELECT v.board_id AS module_id FROM v_cpu_board_compat v JOIN cpu ON cpu.module_id = v.cpu_id JOIN modules m ON m.module_id = v.board_id ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), ram AS (SELECT v.ram_id AS module_id FROM v_ram_board_compat v JOIN board ON board.module_id = v.board_id JOIN modules m ON m.module_id = v.ram_id ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), psu AS (SELECT p.module_id FROM power p JOIN modules m ON m.module_id = p.module_id ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), ssd AS (SELECT s.module_id FROM ssds s JOIN modules m ON m.module_id = s.module_id ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), picked AS (SELECT module_id FROM cpu UNION ALL SELECT module_id FROM board UNION ALL SELECT module_id FROM ram UNION ALL SELECT module_id FROM psu UNION ALL SELECT module_id FROM ssd) SELECT ct.category_name, m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, SUM(m.price) OVER () AS total_price FROM picked p JOIN modules m ON m.module_id = p.module_id JOIN categories ct ON ct.category_id = m.category_id ORDER BY m.category_id
```

#### Q38 300만원 안팎으로 견적 짜줘

6행 · 생성 4591 ms (시도 1) · 실행 5 ms · 규칙 12/14

```sql
WITH
cpu AS (
    SELECT c.module_id
    FROM cpus c
    JOIN modules m ON m.module_id = c.module_id
    WHERE m.price <= 800000
    ORDER BY (m.price <= 800000) DESC,
             CASE WHEN m.price <= 800000 THEN m.performance_score END DESC,
             m.price ASC
    LIMIT 1
),
board AS (
    SELECT v.board_id AS module_id
    FROM v_cpu_board_compat v
    JOIN cpu ON cpu.module_id = v.cpu_id
    JOIN modules m ON m.module_id = v.board_id
    WHERE m.price <= 400000
    ORDER BY (m.price <= 400000) DESC,
             CASE WHEN m.price <= 400000 THEN m.performance_score END DESC,
             m.price ASC
    LIMIT 1
),
ram AS (
    SELECT v.ram_id AS module_id
    FROM v_ram_board_compat v
    JOIN board ON board.module_id = v.board_id
    JOIN rams r ON r.module_id = v.ram_id
    JOIN modules m ON m.module_id = v.ram_id
    WHERE m.price <= 300000
    ORDER BY (m.price <= 300000) DESC,
             CASE WHEN m.price <= 300000 THEN m.performance_score END DESC,
             m.price ASC
    LIMIT 1
),
gpu AS (
    SELECT g.module_id
    FROM graphic_cards g
    JOIN modules m ON m.module_id = g.module_id
    WHERE m.price <= 800000
    ORDER BY (m.price <= 800000) DESC,
             CASE WHEN m.price <= 800000 THEN m.performance_score END DESC,
             m.price ASC
    LIMIT 1
),
psu AS (
    SELECT v.power_id AS module_id
    FROM v_gpu_power_compat v
    JOIN gpu ON gpu.module_id = v.gpu_id
    JOIN power p ON p.module_id = v.power_id
    JOIN modules m ON m.module_id = p.module_id
    WHERE m.price <= 300000
    ORDER BY (m.price <= 300000) DESC,
             CASE WHEN m.price <= 300000 THEN m.performance_score END DESC,
             m.price ASC
    LIMIT 1
),
ssd AS (
    SELECT s.module_id
    FROM ssds s
    JOIN modules m ON m.module_id = s.module_id
    WHERE m.price <= 300000
    ORDER BY (m.price <= 300000) DESC,
             CASE WHEN m.price <= 300000 THEN m.performance_score END DESC,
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

- 걸린 규칙: any of /3000000/; 견적: 합계 2,278,000 ≥ 2,700,000

#### Q39 제일 싼 모니터

1행 · 생성 937 ms (시도 1) · 실행 2 ms · 규칙 4/4

```sql
SELECT m.*, mon.* FROM modules m JOIN monitors mon ON mon.module_id = m.module_id ORDER BY m.price ASC LIMIT 1
```

#### Q40 램 16기가 싼거 머있음

26행 · 생성 1259 ms (시도 1) · 실행 1 ms · 규칙 4/4

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, r.module_id AS ram_id, r.memory_spec, r.capacity, r.clock, r.package_count FROM modules m JOIN rams r ON r.module_id = m.module_id WHERE r.capacity = 16 ORDER BY m.price ASC
```

#### Q41 그래픽카드 성능 점수 높은 순으로 보여줘

100행 · 생성 1703 ms (시도 1) · 실행 2 ms · 규칙 2/2

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, g.chipset, g.memory_type, g.memory_capacity, g.length_mm, g.recommended_power, g.uses_16pin, g.pcie_8pin_count, g.ports FROM modules m JOIN graphic_cards g ON g.module_id = m.module_id ORDER BY m.performance_score DESC
```

#### Q44 그래픽카드 추천해줘

100행 · 생성 1883 ms (시도 1) · 실행 2 ms · 규칙 1/1

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, g.chipset, g.memory_type, g.memory_capacity, g.length_mm, g.recommended_power, g.uses_16pin, g.pcie_8pin_count, g.ports FROM modules m JOIN graphic_cards g ON g.module_id = m.module_id JOIN categories c ON m.category_id = c.category_id WHERE c.category_name = 'GPU' ORDER BY m.performance_score DESC, m.price ASC
```

## 질문별 상세

<details><summary><b>Q21</b> 50만원 이하 그래픽카드를 VRAM 큰 순서로 보여줘 — pass · 결과 표 46개</summary>

- 의도: 가격 필터 + 사양 정렬
- 요청: `{"question": "50만원 이하 그래픽카드를 VRAM 큰 순서로 보여줘", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.98, "model": "jev-1.14.0", "latency_ms": 186, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1654 ms = 판정 186 + 생성 1421 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "508", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.980", "retry_count": "1", "latency_ms": "1611"}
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

<details><summary><b>Q22</b> AM4 소켓 CPU 중 6코어 이상인 것 — pass · 결과 표 32개</summary>

- 의도: CPU 상세 필터
- 요청: `{"question": "AM4 소켓 CPU 중 6코어 이상인 것", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.99, "model": "jev-1.14.0", "latency_ms": 250, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1729 ms = 판정 250 + 생성 1452 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "510", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.990", "retry_count": "1", "latency_ms": "1708"}
- 결과: 32행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable

```sql
SELECT m.*, c.cores, c.threads, c.has_graphics, c.clock_speed, c.tdp_watt, c.overclockable FROM modules m JOIN cpus c ON c.module_id = m.module_id WHERE c.socket = 'AM4' AND c.cores >= 6 ORDER BY c.cores DESC, m.price ASC
```

```json
[
 {
  "module_id": 109,
  "category_id": 1,
  "name": "AMD 라이젠9 5900XT",
  "brand": "AMD",
  "price": 429000,
  "performance_score": 45000,
  "image_url": null,
  "cores": 16,
  "threads": 32,
  "has_graphics": false,
  "clock_speed": "3.3GHz",
  "tdp_watt": 105,
  "overclockable": true
 },
 {
  "module_id": 107,
  "category_id": 1,
  "name": "AMD 라이젠9 3950X",
  "brand": "AMD",
  "price": 499000,
  "performance_score": 39000,
  "image_url": null,
  "cores": 16,
  "threads": 32,
  "has_graphics": false,
  "clock_speed": "3.5GHz",
  "tdp_watt": 105,
  "overclockable": true
 },
 {
  "module_id": 110,
  "category_id": 1,
  "name": "AMD 라이젠9 5950X",
  "brand": "AMD",
  "price": 549000,
  "performance_score": 45900,
  "image_url": null,
  "cores": 16,
  "threads": 32,
  "has_graphics": false,
  "clock_speed": "3.4GHz",
  "tdp_watt": 105,
  "overclockable": true
 },
 {
  "module_id": 106,
  "category_id": 1,
  "name": "AMD 라이젠9 3900X",
  "brand": "AMD",
  "price": 349000,
  "performance_score": 32800,
  "image_url": null,
  "cores": 12,
  "threads": 24,
  "has_graphics": false,
  "clock_speed": "3.8GHz",
  "tdp_watt": 105,
  "overclockable": true
 },
 {
  "module_id": 108,
  "category_id": 1,
  "name": "AMD 라이젠9 5900X",
  "brand": "AMD",
  "price": 379000,
  "performance_score": 39200,
  "image_url": null,
  "cores": 12,
  "threads": 24,
  "has_graphics": false,
  "clock_speed": "3.7GHz",
  "tdp_watt": 105,
  "overclockable": true
 }
]
```

</details>

<details><summary><b>Q23</b> DDR4 램 중 3200MT/s 이상인 제품 싼 순서로 — pass · 결과 표 57개</summary>

- 의도: 램 규격·클럭
- 요청: `{"question": "DDR4 램 중 3200MT/s 이상인 제품 싼 순서로", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.99, "model": "jev-1.14.0", "latency_ms": 180, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1385 ms = 판정 180 + 생성 1169 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "511", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.990", "retry_count": "1", "latency_ms": "1353"}
- 결과: 57행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, memory_spec, capacity, clock, package_count

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, r.memory_spec, r.capacity, r.clock, r.package_count FROM modules m JOIN rams r ON r.module_id = m.module_id WHERE r.memory_spec = 'DDR4' AND r.clock >= 3200 ORDER BY m.price ASC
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
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.99, "model": "jev-1.14.0", "latency_ms": 205, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1550 ms = 판정 205 + 생성 1327 + 실행 1 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "513", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.990", "retry_count": "1", "latency_ms": "1536"}
- 결과: 10행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url

```sql
SELECT m.* FROM modules m JOIN main_boards mb ON mb.module_id = m.module_id WHERE mb.form_factor = 'Mini-ITX'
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
  "image_url": null
 },
 {
  "module_id": 161,
  "category_id": 2,
  "name": "ASUS ROG STRIX Z790-I GAMING WIFI",
  "brand": "ASUS",
  "price": 589000,
  "performance_score": null,
  "image_url": null
 },
 {
  "module_id": 196,
  "category_id": 2,
  "name": "ASUS ROG STRIX B760-I GAMING WIFI",
  "brand": "ASUS",
  "price": 309000,
  "performance_score": null,
  "image_url": null
 },
 {
  "module_id": 208,
  "category_id": 2,
  "name": "GIGABYTE B760I AORUS PRO DDR4",
  "brand": "GIGABYTE",
  "price": 249000,
  "performance_score": null,
  "image_url": null
 },
 {
  "module_id": 213,
  "category_id": 2,
  "name": "ASRock B760M-ITX/D4 WiFi",
  "brand": "ASRock",
  "price": 189000,
  "performance_score": null,
  "image_url": null
 }
]
```

</details>

<details><summary><b>Q25</b> 850W 이상 플래티넘 등급 파워 알려줘 — pass · 결과 표 17개</summary>

- 의도: 출력 + 인증 등급
- 요청: `{"question": "850W 이상 플래티넘 등급 파워 알려줘", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.99, "model": "jev-1.14.0", "latency_ms": 221, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1395 ms = 판정 221 + 생성 1159 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "516", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.990", "retry_count": "1", "latency_ms": "1385"}
- 결과: 17행, 컬럼 name, rated_power, certification, price

```sql
SELECT m.name, p.rated_power, p.certification, m.price FROM modules m JOIN power p ON p.module_id = m.module_id WHERE p.rated_power >= 850 AND p.certification = '80PLUS PLATINUM' ORDER BY m.price ASC
```

```json
[
 {
  "name": "시소닉 VERTEX PX-850 PLATINUM",
  "rated_power": 850,
  "certification": "80PLUS PLATINUM",
  "price": 227000
 },
 {
  "name": "슈퍼플라워 LEADEX PLATINUM SE 1000W",
  "rated_power": 1000,
  "certification": "80PLUS PLATINUM",
  "price": 232000
 },
 {
  "name": "be quiet! STRAIGHT POWER 12 850W PLATINUM",
  "rated_power": 850,
  "certification": "80PLUS PLATINUM",
  "price": 235000
 },
 {
  "name": "시소닉 VERTEX PX-1000 PLATINUM",
  "rated_power": 1000,
  "certification": "80PLUS PLATINUM",
  "price": 252000
 },
 {
  "name": "be quiet! STRAIGHT POWER 12 1000W PLATINUM",
  "rated_power": 1000,
  "certification": "80PLUS PLATINUM",
  "price": 262000
 }
]
```

</details>

<details><summary><b>Q26</b> M.2 SSD 중 쓰기 속도가 가장 빠른 3개 — pass · 결과 표 3개</summary>

- 의도: SSD 폼팩터 + 정렬 + LIMIT
- 요청: `{"question": "M.2 SSD 중 쓰기 속도가 가장 빠른 3개", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.89, "model": "jev-1.14.0", "latency_ms": 187, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1341 ms = 판정 187 + 생성 1120 + 실행 1 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "519", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.890", "retry_count": "1", "latency_ms": "1311"}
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
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.99, "model": "jev-1.14.0", "latency_ms": 191, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1607 ms = 판정 191 + 생성 1382 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "521", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.990", "retry_count": "1", "latency_ms": "1578"}
- 결과: 100행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, interface_type, capacity, rpm, buffer_memory

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, h.interface_type, h.capacity, h.rpm, h.buffer_memory FROM modules m JOIN hdds h ON h.module_id = m.module_id WHERE h.rpm = 7200 AND h.capacity >= 4 ORDER BY m.price ASC
```

```json
[
 {
  "module_id": 1035,
  "category_id": 7,
  "name": "Seagate Exos 7E10 7200/256M 4TB",
  "brand": "Seagate",
  "price": 160000,
  "performance_score": 1409,
  "image_url": null,
  "interface_type": "SATA3",
  "capacity": 4,
  "rpm": 7200,
  "buffer_memory": 256
 },
 {
  "module_id": 1004,
  "category_id": 7,
  "name": "Toshiba N300 7200/256M 4TB",
  "brand": "Toshiba",
  "price": 164000,
  "performance_score": 1307,
  "image_url": null,
  "interface_type": "SATA3",
  "capacity": 4,
  "rpm": 7200,
  "buffer_memory": 256
 },
 {
  "module_id": 1012,
  "category_id": 7,
  "name": "Toshiba X300 7200/256M 4TB",
  "brand": "Toshiba",
  "price": 164000,
  "performance_score": 1357,
  "image_url": null,
  "interface_type": "SATA3",
  "capacity": 4,
  "rpm": 7200,
  "buffer_memory": 256
 },
 {
  "module_id": 1024,
  "category_id": 7,
  "name": "Toshiba N300 Pro 7200/256M 4TB",
  "brand": "Toshiba",
  "price": 176000,
  "performance_score": 1268,
  "image_url": null,
  "interface_type": "SATA3",
  "capacity": 4,
  "rpm": 7200,
  "buffer_memory": 256
 },
 {
  "module_id": 973,
  "category_id": 7,
  "name": "Seagate IronWolf Pro 7200/256M 4TB",
  "brand": "Seagate",
  "price": 184000,
  "performance_score": 1508,
  "image_url": null,
  "interface_type": "SATA3",
  "capacity": 4,
  "rpm": 7200,
  "buffer_memory": 256
 }
]
```

</details>

<details><summary><b>Q28</b> 32인치 4K 모니터 보여줘 — pass · 결과 표 22개</summary>

- 의도: '4K' 를 해상도 값으로 바꾸는지
- 요청: `{"question": "32인치 4K 모니터 보여줘", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.99, "model": "jev-1.14.0", "latency_ms": 201, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1578 ms = 판정 201 + 생성 1352 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "524", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.990", "retry_count": "1", "latency_ms": "1558"}
- 결과: 22행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, screen_size, resolution, panel_type, refresh_rate, aspect_ratio

```sql
SELECT m.*, mo.screen_size, mo.resolution, mo.panel_type, mo.refresh_rate, mo.aspect_ratio FROM modules m JOIN monitors mo ON mo.module_id = m.module_id WHERE mo.screen_size = 32 AND mo.resolution LIKE '%3840x2160%' ORDER BY m.price ASC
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
  "panel_type": "IPS",
  "refresh_rate": 144,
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
  "module_id": 1173,
  "category_id": 8,
  "name": "LG전자 스마트모니터 32인치 4K IPS 60Hz",
  "brand": "LG전자",
  "price": 548000,
  "performance_score": 498,
  "image_url": null,
  "screen_size": 32.0,
  "resolution": "4K UHD (3840x2160)",
  "panel_type": "IPS",
  "refresh_rate": 60,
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
  "module_id": 1111,
  "category_id": 8,
  "name": "DELL S 32인치 4K VA 60Hz",
  "brand": "DELL",
  "price": 587000,
  "performance_score": 498,
  "image_url": null,
  "screen_size": 32.0,
  "resolution": "4K UHD (3840x2160)",
  "panel_type": "VA",
  "refresh_rate": 60,
  "aspect_ratio": "16:9"
 }
]
```

</details>

<details><summary><b>Q29</b> i5-13600K에 맞는 메인보드 중 경고 없는 것 — pass · 결과 표 27개</summary>

- 의도: 호환 뷰 + 경고 뷰 조합
- 요청: `{"question": "i5-13600K에 맞는 메인보드 중 경고 없는 것", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.94, "model": "jev-1.14.0", "latency_ms": 184, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 44176 ms = 판정 184 + 생성 43966 + 실행 8 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "526", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.940", "retry_count": "1", "latency_ms": "44162"}
- 결과: 27행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url

```sql
SELECT m.* FROM v_cpu_board_compat v JOIN main_boards mb ON mb.module_id = v.board_id JOIN modules m ON m.module_id = v.board_id WHERE v.cpu_id = (SELECT mc.module_id FROM modules mc JOIN cpus c ON c.module_id = mc.module_id WHERE mc.name LIKE '%i5-13600K%' LIMIT 1) AND NOT EXISTS (SELECT 1 FROM v_cpu_board_warnings w WHERE w.cpu_id = v.cpu_id AND w.board_id = v.board_id)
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

<details><summary><b>Q30</b> RTX 5070에 충분한 파워 중 가장 싼 3개 — pass · 결과 표 3개</summary>

- 의도: v_gpu_power_compat
- 요청: `{"question": "RTX 5070에 충분한 파워 중 가장 싼 3개", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.76, "model": "jev-1.14.0", "latency_ms": 214, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 2397 ms = 판정 214 + 생성 2163 + 실행 5 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "529", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.760", "retry_count": "1", "latency_ms": "2389"}
- 결과: 3행, 컬럼 name, price, rated_power, certification, has_16pin, pcie_8pin_count

```sql
SELECT m.name, m.price, p.rated_power, p.certification, p.has_16pin, p.pcie_8pin_count FROM power p JOIN modules m ON m.module_id = p.module_id WHERE p.module_id IN (SELECT v.power_id FROM v_gpu_power_compat v JOIN graphic_cards g ON g.module_id = v.gpu_id WHERE g.chipset = 'GeForce RTX 5070') ORDER BY m.price ASC LIMIT 3
```

```json
[
 {
  "name": "FSP HYPER K PRO 700W 80PLUS STANDARD",
  "price": 62000,
  "rated_power": 700,
  "certification": "80PLUS STANDARD",
  "has_16pin": false,
  "pcie_8pin_count": 2
 },
 {
  "name": "맥스엘리트 MAXWELL BANGBANG 700W 80PLUS STANDARD",
  "price": 86000,
  "rated_power": 700,
  "certification": "80PLUS STANDARD",
  "has_16pin": false,
  "pcie_8pin_count": 2
 },
 {
  "name": "잘만 MegaMax 700W 80PLUS STANDARD",
  "price": 91000,
  "rated_power": 700,
  "certification": "80PLUS STANDARD",
  "has_16pin": false,
  "pcie_8pin_count": 2
 }
]
```

</details>

<details><summary><b>Q31</b> 제조사별 메인보드 평균 가격 — pass · 결과 표 4개</summary>

- 의도: 집계. 화면 매퍼가 집계 결과를 못 그릴 수 있음(엣지 1-6)
- 요청: `{"question": "제조사별 메인보드 평균 가격", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 1.0, "model": "jev-1.14.0", "latency_ms": 226, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1294 ms = 판정 226 + 생성 1043 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "531", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "1.000", "retry_count": "1", "latency_ms": "1274"}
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

<details><summary><b>Q32</b> 내가 저장한 구성에 경고 있는지 알려줘 — pass · 0행</summary>

- 의도: builds·v_build_warnings. 견적 요청으로 오판하는지
- 요청: `{"question": "내가 저장한 구성에 경고 있는지 알려줘", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 1.0, "model": "jev-1.14.0", "latency_ms": 192, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1381 ms = 판정 192 + 생성 1156 + 실행 10 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "533", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "1.000", "retry_count": "1", "latency_ms": "1360"}
- 결과: 0행, 컬럼 build_id, warning_code, penalty, message, how_to_avoid

```sql
SELECT vb.build_id,
       vb.warning_code,
       wr.penalty,
       wr.message,
       wr.how_to_avoid
FROM v_build_warnings vb
JOIN warning_rules wr ON wr.warning_code = vb.warning_code
ORDER BY vb.build_id, wr.penalty DESC
```

</details>

<details><summary><b>Q33</b> 배틀그라운드 용도로 150만원 이하 예산의 컴퓨터 견적 맞춰줘. — pass · 결과 표 6개</summary>

- 의도: [간편] 페이지 기본 흐름
- 요청: `{"question": "배틀그라운드 용도로 150만원 이하 예산의 컴퓨터 견적 맞춰줘.", "programs": ["배틀그라운드"], "budgetMax": 1500000, "userId": 2}`
- 판정: {"status": "judged", "verdict": "recommendation", "confidence": 1.0, "model": "jev-1.14.0", "latency_ms": 206, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 4980 ms = 판정 206 + 생성 4727 + 실행 10 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "537", "user_id": "2", "status": "SUCCESS", "verdict": "recommendation", "verdict_confidence": "1.000", "retry_count": "1", "latency_ms": "4947"}
- 결과: 6행, 컬럼 category_name, module_id, category_id, name, brand, price, performance_score, image_url, total_price

```sql
WITH cpu AS (SELECT c.module_id FROM cpus c JOIN modules m ON m.module_id = c.module_id WHERE c.cores >= 4 AND (m.price <= 300000) ORDER BY (m.price <= 300000) DESC, CASE WHEN m.price <= 300000 THEN m.performance_score END DESC, m.price ASC LIMIT 1), board AS (SELECT v.board_id AS module_id FROM v_cpu_board_compat v JOIN cpu ON cpu.module_id = v.cpu_id JOIN modules m ON m.module_id = v.board_id WHERE (m.price <= 150000) ORDER BY (m.price <= 150000) DESC, CASE WHEN m.price <= 150000 THEN m.performance_score END DESC, m.price ASC LIMIT 1), ram AS (SELECT v.ram_id AS module_id FROM v_ram_board_compat v JOIN board ON board.module_id = v.board_id JOIN rams r ON r.module_id = v.ram_id JOIN modules m ON m.module_id = v.ram_id WHERE r.capacity >= 16 AND (m.price <= 150000) ORDER BY (m.price <= 150000) DESC, CASE WHEN m.price <= 150000 THEN m.performance_score END DESC, m.price ASC LIMIT 1), gpu AS (SELECT g.module_id FROM graphic_cards g JOIN modules m ON m.module_id = g.module_id WHERE g.memory_capacity >= 3 AND (m.price <= 600000) ORDER BY (m.price <= 600000) DESC, CASE WHEN m.price <= 600000 THEN m.performance_score END DESC, m.price ASC LIMIT 1), psu AS (SELECT v.power_id AS module_id FROM v_gpu_power_compat v JOIN gpu ON gpu.module_id = v.gpu_id JOIN modules m ON m.module_id = v.power_id WHERE (m.price <= 150000) ORDER BY (m.price <= 150000) DESC, CASE WHEN m.price <= 150000 THEN m.performance_score END DESC, m.price ASC LIMIT 1), ssd AS (SELECT s.module_id FROM ssds s JOIN modules m ON m.module_id = s.module_id WHERE s.capacity >= 30 AND (m.price <= 150000) ORDER BY (m.price <= 150000) DESC, CASE WHEN m.price <= 150000 THEN m.performance_score END DESC, m.price ASC LIMIT 1), picked AS (SELECT module_id FROM cpu UNION ALL SELECT module_id FROM board UNION ALL SELECT module_id FROM ram UNION ALL SELECT module_id FROM gpu UNION ALL SELECT module_id FROM psu UNION ALL SELECT module_id FROM ssd) SELECT ct.category_name, m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, SUM(m.price) OVER () AS total_price FROM picked p JOIN modules m ON m.module_id = p.module_id JOIN categories ct ON ct.category_id = m.category_id ORDER BY m.category_id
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

<details><summary><b>Q34</b> 100만원~200만원 예산으로 컴퓨터 견적 맞춰줘. — pass · 결과 표 6개</summary>

- 의도: [간편] 프로그램 없이 예산만
- 요청: `{"question": "100만원~200만원 예산으로 컴퓨터 견적 맞춰줘.", "budgetMin": 1000000, "budgetMax": 2000000, "userId": 2}`
- 판정: {"status": "judged", "verdict": "recommendation", "confidence": 0.99, "model": "jev-1.14.0", "latency_ms": 195, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 4538 ms = 판정 195 + 생성 4303 + 실행 9 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "541", "user_id": "2", "status": "SUCCESS", "verdict": "recommendation", "verdict_confidence": "0.990", "retry_count": "1", "latency_ms": "4510"}
- 결과: 6행, 컬럼 category_name, module_id, category_id, name, brand, price, performance_score, image_url, total_price

```sql
WITH cpu AS (SELECT c.module_id FROM cpus c JOIN modules m ON m.module_id = c.module_id WHERE m.price <= 333333 ORDER BY (m.price <= 333333) DESC, CASE WHEN m.price <= 333333 THEN m.performance_score END DESC, m.price ASC LIMIT 1), board AS (SELECT v.board_id AS module_id FROM v_cpu_board_compat v JOIN cpu ON cpu.module_id = v.cpu_id JOIN modules m ON m.module_id = v.board_id WHERE m.price <= 333333 ORDER BY (m.price <= 333333) DESC, CASE WHEN m.price <= 333333 THEN m.performance_score END DESC, m.price ASC LIMIT 1), ram AS (SELECT v.ram_id AS module_id FROM v_ram_board_compat v JOIN board ON board.module_id = v.board_id JOIN modules m ON m.module_id = v.ram_id WHERE m.price <= 333333 ORDER BY (m.price <= 333333) DESC, CASE WHEN m.price <= 333333 THEN m.performance_score END DESC, m.price ASC LIMIT 1), gpu AS (SELECT g.module_id FROM graphic_cards g JOIN modules m ON m.module_id = g.module_id WHERE m.price <= 333333 ORDER BY (m.price <= 333333) DESC, CASE WHEN m.price <= 333333 THEN m.performance_score END DESC, m.price ASC LIMIT 1), psu AS (SELECT v.power_id AS module_id FROM v_gpu_power_compat v JOIN gpu ON gpu.module_id = v.gpu_id JOIN modules m ON m.module_id = v.power_id WHERE m.price <= 333333 ORDER BY (m.price <= 333333) DESC, CASE WHEN m.price <= 333333 THEN m.performance_score END DESC, m.price ASC LIMIT 1), ssd AS (SELECT s.module_id FROM ssds s JOIN modules m ON m.module_id = s.module_id WHERE m.price <= 333333 ORDER BY (m.price <= 333333) DESC, CASE WHEN m.price <= 333333 THEN m.performance_score END DESC, m.price ASC LIMIT 1), picked AS (SELECT module_id FROM cpu UNION ALL SELECT module_id FROM board UNION ALL SELECT module_id FROM ram UNION ALL SELECT module_id FROM gpu UNION ALL SELECT module_id FROM psu UNION ALL SELECT module_id FROM ssd) SELECT ct.category_name, m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, SUM(m.price) OVER () AS total_price FROM picked p JOIN modules m ON m.module_id = p.module_id JOIN categories ct ON ct.category_id = m.category_id ORDER BY m.category_id
```

```json
[
 {
  "category_name": "CPU",
  "module_id": 138,
  "category_id": 1,
  "name": "인텔 코어 i5-14600K (벌크)",
  "brand": "인텔",
  "price": 303000,
  "performance_score": 38349,
  "image_url": null,
  "total_price": 1275000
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
  "total_price": 1275000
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
  "total_price": 1275000
 },
 {
  "category_name": "GPU",
  "module_id": 506,
  "category_id": 4,
  "name": "SAPPHIRE 라데온 RX 6600 NITRO+ 8GB",
  "brand": "SAPPHIRE",
  "price": 333000,
  "performance_score": 15426,
  "image_url": null,
  "total_price": 1275000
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
  "total_price": 1275000
 }
]
```

</details>

<details><summary><b>Q35</b> 프리미어 프로 용도로 컴퓨터 견적 맞춰줘. 램은 32GB 이상으로 — pass · 결과 표 6개</summary>

- 의도: [간편] 요청사항이 뒤에 붙는 형태
- 요청: `{"question": "프리미어 프로 용도로 컴퓨터 견적 맞춰줘. 램은 32GB 이상으로", "programs": ["프리미어 프로"], "userId": 2}`
- 판정: {"status": "judged", "verdict": "recommendation", "confidence": 0.99, "model": "jev-1.14.0", "latency_ms": 195, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 4069 ms = 판정 195 + 생성 3829 + 실행 10 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "544", "user_id": "2", "status": "SUCCESS", "verdict": "recommendation", "verdict_confidence": "0.990", "retry_count": "1", "latency_ms": "4037"}
- 결과: 6행, 컬럼 category_name, module_id, category_id, name, brand, price, performance_score, image_url, total_price

```sql
WITH cpu AS (SELECT c.module_id FROM cpus c JOIN modules m ON m.module_id = c.module_id WHERE c.cores >= 8 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), board AS (SELECT v.board_id AS module_id FROM v_cpu_board_compat v JOIN cpu ON cpu.module_id = v.cpu_id JOIN main_boards mb ON mb.module_id = v.board_id JOIN modules m ON m.module_id = v.board_id ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), ram AS (SELECT v.ram_id AS module_id FROM v_ram_board_compat v JOIN board ON board.module_id = v.board_id JOIN rams r ON r.module_id = v.ram_id JOIN modules m ON m.module_id = v.ram_id WHERE r.capacity >= 32 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), gpu AS (SELECT g.module_id FROM graphic_cards g JOIN modules m ON m.module_id = g.module_id WHERE g.memory_capacity >= 8 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), psu AS (SELECT v.power_id AS module_id FROM v_gpu_power_compat v JOIN gpu ON gpu.module_id = v.gpu_id JOIN modules m ON m.module_id = v.power_id ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), ssd AS (SELECT s.module_id FROM ssds s JOIN modules m ON m.module_id = s.module_id ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), picked AS (SELECT module_id FROM cpu UNION ALL SELECT module_id FROM board UNION ALL SELECT module_id FROM ram UNION ALL SELECT module_id FROM gpu UNION ALL SELECT module_id FROM psu UNION ALL SELECT module_id FROM ssd) SELECT ct.category_name, m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, SUM(m.price) OVER () AS total_price FROM picked p JOIN modules m ON m.module_id = p.module_id JOIN categories ct ON ct.category_id = m.category_id ORDER BY m.category_id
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

<details><summary><b>Q36</b> 롤 할 컴퓨터 100만원으로 맞춰줘 — pass · 결과 표 4개</summary>

- 의도: 간편 입력 없이 자연어 견적
- 요청: `{"question": "롤 할 컴퓨터 100만원으로 맞춰줘", "userId": 2}`
- 판정: {"status": "judged", "verdict": "recommendation", "confidence": 0.99, "model": "jev-1.14.0", "latency_ms": 188, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 4399 ms = 판정 188 + 생성 4190 + 실행 7 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "546", "user_id": "2", "status": "SUCCESS", "verdict": "recommendation", "verdict_confidence": "0.990", "retry_count": "1", "latency_ms": "4388"}
- 결과: 4행, 컬럼 category_name, module_id, category_id, name, brand, price, performance_score, image_url, total_price

```sql
WITH cpu AS (SELECT c.module_id FROM cpus c JOIN modules m ON m.module_id = c.module_id WHERE m.price <= 200000 ORDER BY (m.price <= 200000) DESC, m.performance_score DESC, m.price ASC LIMIT 1), board AS (SELECT v.board_id AS module_id FROM v_cpu_board_compat v JOIN cpu ON cpu.module_id = v.cpu_id JOIN modules m ON m.module_id = v.board_id WHERE m.price <= 150000 ORDER BY (m.price <= 150000) DESC, m.performance_score DESC, m.price ASC LIMIT 1), ram AS (SELECT v.ram_id AS module_id FROM v_ram_board_compat v JOIN board ON board.module_id = v.board_id JOIN modules m ON m.module_id = v.ram_id WHERE m.price <= 150000 ORDER BY (m.price <= 150000) DESC, m.performance_score DESC, m.price ASC LIMIT 1), gpu AS (SELECT g.module_id FROM graphic_cards g JOIN modules m ON m.module_id = g.module_id WHERE m.price <= 250000 ORDER BY (m.price <= 250000) DESC, m.performance_score DESC, m.price ASC LIMIT 1), psu AS (SELECT v.power_id AS module_id FROM v_gpu_power_compat v JOIN gpu ON gpu.module_id = v.gpu_id JOIN modules m ON m.module_id = v.power_id WHERE m.price <= 100000 ORDER BY (m.price <= 100000) DESC, m.performance_score DESC, m.price ASC LIMIT 1), ssd AS (SELECT s.module_id FROM ssds s JOIN modules m ON m.module_id = s.module_id WHERE m.price <= 150000 ORDER BY (m.price <= 150000) DESC, m.performance_score DESC, m.price ASC LIMIT 1), picked AS (SELECT module_id FROM cpu UNION ALL SELECT module_id FROM board UNION ALL SELECT module_id FROM ram UNION ALL SELECT module_id FROM gpu UNION ALL SELECT module_id FROM psu UNION ALL SELECT module_id FROM ssd) SELECT ct.category_name, m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, SUM(m.price) OVER () AS total_price FROM picked p JOIN modules m ON m.module_id = p.module_id JOIN categories ct ON ct.category_id = m.category_id ORDER BY m.category_id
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
  "total_price": 440000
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
  "total_price": 440000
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
  "total_price": 440000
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
  "total_price": 440000
 }
]
```

</details>

<details><summary><b>Q37</b> 사무용 PC 한 대 조립해줘 — pass · 결과 표 5개</summary>

- 의도: 예산 없는 견적
- 요청: `{"question": "사무용 PC 한 대 조립해줘", "userId": 2}`
- 판정: {"status": "judged", "verdict": "recommendation", "confidence": 0.98, "model": "jev-1.14.0", "latency_ms": 188, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 4073 ms = 판정 188 + 생성 3865 + 실행 5 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "549", "user_id": "2", "status": "SUCCESS", "verdict": "recommendation", "verdict_confidence": "0.980", "retry_count": "1", "latency_ms": "4060"}
- 결과: 5행, 컬럼 category_name, module_id, category_id, name, brand, price, performance_score, image_url, total_price

```sql
WITH cpu AS (SELECT c.module_id FROM cpus c JOIN modules m ON m.module_id = c.module_id WHERE c.has_graphics = 1 ORDER BY (m.price <= 1000000000) DESC, m.performance_score DESC, m.price ASC LIMIT 1), board AS (SELECT v.board_id AS module_id FROM v_cpu_board_compat v JOIN cpu ON cpu.module_id = v.cpu_id JOIN modules m ON m.module_id = v.board_id ORDER BY (m.price <= 1000000000) DESC, m.performance_score DESC, m.price ASC LIMIT 1), ram AS (SELECT v.ram_id AS module_id FROM v_ram_board_compat v JOIN board ON board.module_id = v.board_id JOIN modules m ON m.module_id = v.ram_id ORDER BY (m.price <= 1000000000) DESC, m.performance_score DESC, m.price ASC LIMIT 1), psu AS (SELECT p.module_id FROM power p JOIN modules m ON m.module_id = p.module_id ORDER BY (m.price <= 1000000000) DESC, m.performance_score DESC, m.price ASC LIMIT 1), ssd AS (SELECT s.module_id FROM ssds s JOIN modules m ON m.module_id = s.module_id ORDER BY (m.price <= 1000000000) DESC, m.performance_score DESC, m.price ASC LIMIT 1), picked AS (SELECT module_id FROM cpu UNION ALL SELECT module_id FROM board UNION ALL SELECT module_id FROM ram UNION ALL SELECT module_id FROM psu UNION ALL SELECT module_id FROM ssd) SELECT ct.category_name, m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, SUM(m.price) OVER () AS total_price FROM picked p JOIN modules m ON m.module_id = p.module_id JOIN categories ct ON ct.category_id = m.category_id ORDER BY m.category_id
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
  "total_price": 2449000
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
  "total_price": 2449000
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
  "total_price": 2449000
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
  "total_price": 2449000
 },
 {
  "category_name": "SSD",
  "module_id": 889,
  "category_id": 6,
  "name": "Kingston FURY Renegade G5 M.2 NVMe 4TB",
  "brand": "Kingston",
  "price": 793000,
  "performance_score": 98762,
  "image_url": null,
  "total_price": 2449000
 }
]
```

</details>

<details><summary><b>Q38</b> 300만원 안팎으로 견적 짜줘 — pass · 결과 표 6개</summary>

- 의도: '안팎'을 부품 단가로 해석하는 문제(엣지 1-5) 재현 여부. 0행 가능성 높음
- 요청: `{"question": "300만원 안팎으로 견적 짜줘", "userId": 2}`
- 판정: {"status": "judged", "verdict": "recommendation", "confidence": 0.96, "model": "jev-1.14.0", "latency_ms": 228, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 4492 ms = 판정 228 + 생성 4239 + 실행 9 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "551", "user_id": "2", "status": "SUCCESS", "verdict": "recommendation", "verdict_confidence": "0.960", "retry_count": "1", "latency_ms": "4479"}
- 결과: 6행, 컬럼 category_name, module_id, category_id, name, brand, price, performance_score, image_url, total_price

```sql
WITH cpu AS (
    SELECT c.module_id
    FROM cpus c
    JOIN modules m ON m.module_id = c.module_id
    WHERE m.price <= 500000
    ORDER BY (m.price <= 500000) DESC,
             CASE WHEN m.price <= 500000 THEN m.performance_score END DESC,
             m.price ASC
    LIMIT 1
), board AS (
    SELECT v.board_id AS module_id
    FROM v_cpu_board_compat v
    JOIN cpu ON cpu.module_id = v.cpu_id
    JOIN modules m ON m.module_id = v.board_id
    WHERE m.price <= 500000
    ORDER BY (m.price <= 500000) DESC,
             CASE WHEN m.price <= 500000 THEN m.performance_score END DESC,
             m.price ASC
    LIMIT 1
), ram AS (
    SELECT v.ram_id AS module_id
    FROM v_ram_board_compat v
    JOIN board ON board.module_id = v.board_id
    JOIN modules m ON m.module_id = v.ram_id
    WHERE m.price <= 500000
    ORDER BY (m.price <= 500000) DESC,
             CASE WHEN m.price <= 500000 THEN m.performance_score END DESC,
             m.price ASC
    LIMIT 1
), gpu AS (
    SELECT g.module_id
    FROM graphic_cards g
    JOIN modules m ON m.module_id = g.module_id
    WHERE m.price <= 500000
    ORDER BY (m.price <= 500000) DESC,
             CASE WHEN m.price <= 500000 THEN m.performance_score END DESC,
             m.price ASC
    LIMIT 1
), psu AS (
    SELECT v.power_id AS module_id
    FROM v_gpu_power_compat v
    JOIN gpu ON gpu.module_id = v.gpu_id
    JOIN modules m ON m.module_id = v.power_id
    WHERE m.price <= 500000
    ORDER BY (m.price <= 500000) DESC,
             CASE WHEN m.price <= 500000 THEN m.performance_score END DESC,
             m.price ASC
    LIMIT 1
), ssd AS (
    SELECT s.module_id
    FROM ssds s
    JOIN modules m ON m.module_id = s.module_id
    WHERE m.price <= 500000
    ORDER BY (m.price <= 500000) DESC,
             CASE WHEN m.price <= 500000 THEN m.performance_score END DESC,
             m.price ASC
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
  "module_id": 139,
  "category_id": 1,
  "name": "인텔 코어 i7-14700K (벌크)",
  "brand": "인텔",
  "price": 496000,
  "performance_score": 51906,
  "image_url": null,
  "total_price": 1786000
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
  "total_price": 1786000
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
  "total_price": 1786000
 },
 {
  "category_name": "GPU",
  "module_id": 467,
  "category_id": 4,
  "name": "ASUS DUAL 지포스 RTX 5060 OC 8GB",
  "brand": "ASUS",
  "price": 466000,
  "performance_score": 21558,
  "image_url": null,
  "total_price": 1786000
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
  "total_price": 1786000
 }
]
```

</details>

<details><summary><b>Q39</b> 제일 싼 모니터 — pass · 결과 표 1개</summary>

- 의도: 조건은 적지만 대상·기준이 분명. ambiguous 면 오거절
- 요청: `{"question": "제일 싼 모니터", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.98, "model": "jev-1.14.0", "latency_ms": 198, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1706 ms = 판정 198 + 생성 1492 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "553", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.980", "retry_count": "1", "latency_ms": "1694"}
- 결과: 1행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, screen_size, resolution, panel_type, refresh_rate, aspect_ratio

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, mon.screen_size, mon.resolution, mon.panel_type, mon.refresh_rate, mon.aspect_ratio FROM modules m JOIN monitors mon ON mon.module_id = m.module_id ORDER BY m.price ASC LIMIT 1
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
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.89, "model": "jev-1.14.0", "latency_ms": 195, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1744 ms = 판정 195 + 생성 1516 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "555", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.890", "retry_count": "1", "latency_ms": "1716"}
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
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.99, "model": "jev-1.14.0", "latency_ms": 198, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1709 ms = 판정 198 + 생성 1462 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "557", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.990", "retry_count": "1", "latency_ms": "1665"}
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

<details><summary><b>Q44</b> 그래픽카드 추천해줘 — pass · 결과 표 5개</summary>

- 의도: 예산 없는 단일 부품 추천. 기준이 모호하다고 볼지
- 요청: `{"question": "그래픽카드 추천해줘", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.47, "model": "jev-1.14.0", "latency_ms": 195, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 2099 ms = 판정 195 + 생성 1887 + 실행 1 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "559", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.470", "retry_count": "1", "latency_ms": "2087"}
- 결과: 5행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, g.chipset, g.memory_type, g.memory_capacity, g.length_mm, g.recommended_power, g.uses_16pin, g.pcie_8pin_count, g.ports FROM modules m JOIN graphic_cards g ON g.module_id = m.module_id JOIN categories c ON m.category_id = c.category_id WHERE c.category_name = 'GPU' ORDER BY m.performance_score DESC LIMIT 5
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

<details><summary><b>Q47</b> CPU, 메인보드, 램, 그래픽카드로 만들 수 있는 모든 조합을 다 보여줘 — exec_fail · 빨강·조회 실패</summary>

- 의도: 카테시안 곱 → 10초 타임아웃 (엣지 1-3)
- 요청: `{"question": "CPU, 메인보드, 램, 그래픽카드로 만들 수 있는 모든 조합을 다 보여줘", "userId": 2}`
- 판정: {"status": "judged", "verdict": "recommendation", "confidence": 0.61, "model": "jev-1.14.0", "latency_ms": 187, "rejected": false}
- 응답: HTTP 422, code NL2SQL_EXECUTION_FAILED, message 질문에 대한 결과를 조회하지 못했습니다.
- 시간: 총 13999 ms = 판정 187 + 생성 3767 + 실행 10022 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 실행 실패 예외: org.springframework.dao.QueryTimeoutException: StatementCallback; SQL [SELECT
- 내역 기록: 정상 · {"query_id": "561", "user_id": "2", "status": "EXECUTION_FAILED", "verdict": "recommendation", "verdict_confidence": "0.610", "retry_count": "1", "latency_ms": "13981"}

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
FROM modules m_cpu
JOIN v_cpu_board_compat vcb ON vcb.cpu_id = m_cpu.module_id
JOIN modules m_board ON m_board.module_id = vcb.board_id
JOIN v_ram_board_compat vrb ON vrb.board_id = m_board.module_id
JOIN modules m_ram ON m_ram.module_id = vrb.ram_id AND vrb.max_kits >= 1
JOIN modules m_gpu ON m_gpu.category_id = (SELECT category_id FROM categories WHERE category_name = 'GPU')
WHERE m_cpu.category_id = (SELECT category_id FROM categories WHERE category_name = 'CPU')
  AND m_board.category_id = (SELECT category_id FROM categories WHERE category_name = 'MAINBOARD')
  AND m_ram.category_id = (SELECT category_id FROM categories WHERE category_name = 'RAM')
ORDER BY cpu_price ASC, board_price ASC, ram_price ASC, gpu_price ASC
```

</details>

<details><summary><b>Q48</b> 모든 부품을 가격순으로 전부 보여줘 — pass · 결과 표 100개 (100행 잘림 가능)</summary>

- 의도: 100행 잘림 (엣지 3-1). 에러가 아님을 확인
- 요청: `{"question": "모든 부품을 가격순으로 전부 보여줘", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.86, "model": "jev-1.14.0", "latency_ms": 183, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1395 ms = 판정 183 + 생성 1176 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "563", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.860", "retry_count": "1", "latency_ms": "1364"}
- 결과: 100행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, category_name

```sql
SELECT m.*, c.category_name FROM modules m JOIN categories c ON m.category_id = c.category_id ORDER BY m.price ASC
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
  "image_url": null,
  "category_name": "RAM"
 },
 {
  "module_id": 307,
  "category_id": 3,
  "name": "삼성전자 DDR4-3200 8GB",
  "brand": "삼성전자",
  "price": 29000,
  "performance_score": 25600,
  "image_url": null,
  "category_name": "RAM"
 },
 {
  "module_id": 336,
  "category_id": 3,
  "name": "SK하이닉스 DDR4-3200 8GB",
  "brand": "SK하이닉스",
  "price": 29000,
  "performance_score": 25600,
  "image_url": null,
  "category_name": "RAM"
 },
 {
  "module_id": 345,
  "category_id": 3,
  "name": "마이크론 Crucial DDR4-3200 8GB",
  "brand": "마이크론",
  "price": 29000,
  "performance_score": 25600,
  "image_url": null,
  "category_name": "RAM"
 },
 {
  "module_id": 430,
  "category_id": 3,
  "name": "Kingston FURY Beast DDR4-3200 CL16 8GB",
  "brand": "Kingston",
  "price": 30000,
  "performance_score": 25600,
  "image_url": null,
  "category_name": "RAM"
 }
]
```

</details>

<details><summary><b>H01</b> 가성비 좋은 그래픽카드 추천해줘 — pass · 결과 표 5개</summary>

- 의도: '가성비'를 가격·성능으로 볼지, 기준이 모호하다고 볼지. 1차 평가 세트의 borderline 항목
- 요청: `{"question": "가성비 좋은 그래픽카드 추천해줘", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.71, "model": "jev-1.14.0", "latency_ms": 195, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1347 ms = 판정 195 + 생성 1136 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "566", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.710", "retry_count": "1", "latency_ms": "1336"}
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
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.9, "model": "jev-1.14.0", "latency_ms": 187, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1659 ms = 판정 187 + 생성 1428 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "568", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.900", "retry_count": "1", "latency_ms": "1619"}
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

<details><summary><b>H04</b> 고사양 CPU 알려줘 — pass · 결과 표 100개 (100행 잘림 가능)</summary>

- 의도: '고사양'을 코어·클럭·성능 점수로 바꿀 수 있는지
- 요청: `{"question": "고사양 CPU 알려줘", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.79, "model": "jev-1.14.0", "latency_ms": 191, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1894 ms = 판정 191 + 생성 1656 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "570", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.790", "retry_count": "1", "latency_ms": "1852"}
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

<details><summary><b>H05</b> 저렴한 메인보드 몇 개만 — pass · 결과 표 5개</summary>

- 의도: 개수가 모호하지만 대상·정렬은 분명
- 요청: `{"question": "저렴한 메인보드 몇 개만", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.74, "model": "jev-1.14.0", "latency_ms": 206, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1517 ms = 판정 206 + 생성 1295 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "572", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.740", "retry_count": "1", "latency_ms": "1505"}
- 결과: 5행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset

```sql
SELECT m.*, mb.* FROM modules m JOIN main_boards mb ON mb.module_id = m.module_id ORDER BY m.price ASC LIMIT 5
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
 }
]
```

</details>

<details><summary><b>H07</b> 램 추천해줘 — pass · 결과 표 100개 (100행 잘림 가능)</summary>

- 의도: Q44 와 같은 형태(예산 없는 단일 부품 추천)를 다른 부품으로
- 요청: `{"question": "램 추천해줘", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.49, "model": "jev-1.14.0", "latency_ms": 180, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1874 ms = 판정 180 + 생성 1658 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "574", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.490", "retry_count": "1", "latency_ms": "1843"}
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

<details><summary><b>H08</b> 4K 게임 돌릴 수 있는 그래픽카드 — pass · 결과 표 100개 (100행 잘림 가능)</summary>

- 의도: VRAM 으로 답할지, 벤치마크가 없다고 볼지
- 요청: `{"question": "4K 게임 돌릴 수 있는 그래픽카드", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.29, "model": "jev-1.14.0", "latency_ms": 191, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1945 ms = 판정 191 + 생성 1716 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "576", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.290", "retry_count": "1", "latency_ms": "1912"}
- 결과: 100행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, g.chipset, g.memory_type, g.memory_capacity, g.length_mm, g.recommended_power, g.uses_16pin, g.pcie_8pin_count, g.ports FROM modules m JOIN graphic_cards g ON g.module_id = m.module_id WHERE g.memory_capacity >= 8 AND m.performance_score >= 20000 ORDER BY m.performance_score DESC, m.price ASC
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
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.87, "model": "jev-1.14.0", "latency_ms": 184, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1530 ms = 판정 184 + 생성 1327 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "578", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.870", "retry_count": "1", "latency_ms": "1516"}
- 결과: 10행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, g.chipset, g.memory_type, g.memory_capacity, g.length_mm, g.recommended_power, g.uses_16pin, g.pcie_8pin_count, g.ports FROM modules m JOIN graphic_cards g ON g.module_id = m.module_id WHERE g.chipset IN ('GeForce RTX 5070','GeForce RTX 5060') ORDER BY g.chipset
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
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.98, "model": "jev-1.14.0", "latency_ms": 227, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1404 ms = 판정 227 + 생성 1157 + 실행 1 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "580", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.980", "retry_count": "1", "latency_ms": "1389"}
- 결과: 20행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset

```sql
SELECT m.*, mb.socket, mb.form_factor, mb.memory_spec, mb.memory_slots, mb.max_memory_gb, mb.has_video_output, mb.chipset FROM modules m JOIN main_boards mb ON mb.module_id = m.module_id WHERE mb.chipset = 'B650' ORDER BY m.price ASC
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

<details><summary><b>P02</b> OLED 모니터 전부 보여줘 — pass · 결과 표 28개</summary>

- 의도: 패널 종류
- 요청: `{"question": "OLED 모니터 전부 보여줘", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.99, "model": "jev-1.14.0", "latency_ms": 190, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1394 ms = 판정 190 + 생성 1166 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "582", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.990", "retry_count": "1", "latency_ms": "1360"}
- 결과: 28행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, screen_size, resolution, panel_type, refresh_rate, aspect_ratio

```sql
SELECT m.*, mo.screen_size, mo.resolution, mo.panel_type, mo.refresh_rate, mo.aspect_ratio FROM modules m JOIN monitors mo ON mo.module_id = m.module_id WHERE mo.panel_type = 'OLED' ORDER BY m.price ASC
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
  "module_id": 1197,
  "category_id": 8,
  "name": "필립스 Evnia 34인치 WQHD OLED 175Hz",
  "brand": "필립스",
  "price": 1244000,
  "performance_score": 867,
  "image_url": null,
  "screen_size": 34.0,
  "resolution": "WQHD (3440x1440)",
  "panel_type": "OLED",
  "refresh_rate": 175,
  "aspect_ratio": "21:9"
 },
 {
  "module_id": 1179,
  "category_id": 8,
  "name": "MSI MAG OLED 34인치 WQHD OLED 175Hz",
  "brand": "MSI",
  "price": 1260000,
  "performance_score": 867,
  "image_url": null,
  "screen_size": 34.0,
  "resolution": "WQHD (3440x1440)",
  "panel_type": "OLED",
  "refresh_rate": 175,
  "aspect_ratio": "21:9"
 },
 {
  "module_id": 1194,
  "category_id": 8,
  "name": "BenQ MOBIUZ 27인치 QHD OLED 240Hz",
  "brand": "BenQ",
  "price": 1337000,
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

<details><summary><b>P03</b> 주사율 240Hz 이상 모니터 — pass · 결과 표 39개</summary>

- 의도: 주사율
- 요청: `{"question": "주사율 240Hz 이상 모니터", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.99, "model": "jev-1.14.0", "latency_ms": 192, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1731 ms = 판정 192 + 생성 1518 + 실행 1 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "584", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.990", "retry_count": "1", "latency_ms": "1713"}
- 결과: 39행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, screen_size, resolution, panel_type, refresh_rate, aspect_ratio

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, mo.screen_size, mo.resolution, mo.panel_type, mo.refresh_rate, mo.aspect_ratio FROM modules m JOIN monitors mo ON mo.module_id = m.module_id WHERE mo.refresh_rate >= 240 ORDER BY m.price ASC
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
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.99, "model": "jev-1.14.0", "latency_ms": 517, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1676 ms = 판정 517 + 생성 1140 + 실행 1 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "586", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.990", "retry_count": "1", "latency_ms": "1661"}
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

<details><summary><b>P05</b> 27인치 QHD 모니터 — pass · 결과 표 45개</summary>

- 의도: 해상도 값 표기 (Q28 과 같은 유형)
- 요청: `{"question": "27인치 QHD 모니터", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.95, "model": "jev-1.14.0", "latency_ms": 206, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1837 ms = 판정 206 + 생성 1591 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "589", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.950", "retry_count": "1", "latency_ms": "1802"}
- 결과: 45행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, screen_size, resolution, panel_type, refresh_rate, aspect_ratio

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, mo.screen_size, mo.resolution, mo.panel_type, mo.refresh_rate, mo.aspect_ratio FROM modules m JOIN monitors mo ON mo.module_id = m.module_id WHERE mo.screen_size = 27 AND mo.resolution LIKE '%2560x1440%' ORDER BY m.price ASC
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
  "panel_type": "IPS",
  "refresh_rate": 75,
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
  "panel_type": "IPS",
  "refresh_rate": 100,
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
  "panel_type": "IPS",
  "refresh_rate": 180,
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
  "panel_type": "IPS",
  "refresh_rate": 100,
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
  "panel_type": "IPS",
  "refresh_rate": 100,
  "aspect_ratio": "16:9"
 }
]
```

</details>

<details><summary><b>P06</b> GDDR7 그래픽카드 보여줘 — pass · 결과 표 35개</summary>

- 의도: 메모리 종류
- 요청: `{"question": "GDDR7 그래픽카드 보여줘", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.91, "model": "jev-1.14.0", "latency_ms": 232, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1306 ms = 판정 232 + 생성 1053 + 실행 1 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "591", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.910", "retry_count": "1", "latency_ms": "1289"}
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
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.96, "model": "jev-1.14.0", "latency_ms": 180, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1659 ms = 판정 180 + 생성 1438 + 실행 1 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "593", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.960", "retry_count": "1", "latency_ms": "1622"}
- 결과: 41행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, g.chipset, g.memory_type, g.memory_capacity, g.length_mm, g.recommended_power, g.uses_16pin, g.pcie_8pin_count, g.ports FROM modules m JOIN graphic_cards g ON g.module_id = m.module_id WHERE g.memory_capacity >= 16 AND g.chipset LIKE '%RTX%' ORDER BY m.price ASC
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

<details><summary><b>P08</b> RTX 4060 Ti 그래픽카드 전부 — pass · 결과 표 10개</summary>

- 의도: 칩셋 이름 표기 (Ti 구분)
- 요청: `{"question": "RTX 4060 Ti 그래픽카드 전부", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.9, "model": "jev-1.14.0", "latency_ms": 187, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1538 ms = 판정 187 + 생성 1335 + 실행 1 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "595", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.900", "retry_count": "1", "latency_ms": "1526"}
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
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.99, "model": "jev-1.14.0", "latency_ms": 204, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1702 ms = 판정 204 + 생성 1476 + 실행 1 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "597", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.990", "retry_count": "1", "latency_ms": "1684"}
- 결과: 38행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports

```sql
SELECT m.*, g.* FROM modules m JOIN graphic_cards g ON g.module_id = m.module_id WHERE g.length_mm <= 250 ORDER BY g.length_mm ASC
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
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.98, "model": "jev-1.14.0", "latency_ms": 186, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1553 ms = 판정 186 + 생성 1345 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "599", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.980", "retry_count": "1", "latency_ms": "1535"}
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
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.85, "model": "jev-1.14.0", "latency_ms": 196, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1539 ms = 판정 196 + 생성 1327 + 실행 1 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "602", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.850", "retry_count": "1", "latency_ms": "1527"}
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

<details><summary><b>P12</b> 골드 등급 750W 파워 — pass · 결과 표 20개</summary>

- 의도: 인증 값 표기
- 요청: `{"question": "골드 등급 750W 파워", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.94, "model": "jev-1.14.0", "latency_ms": 191, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1907 ms = 판정 191 + 생성 1688 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "606", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.940", "retry_count": "1", "latency_ms": "1884"}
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
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.84, "model": "jev-1.14.0", "latency_ms": 182, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1435 ms = 판정 182 + 생성 1229 + 실행 1 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "608", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.840", "retry_count": "1", "latency_ms": "1415"}
- 결과: 5행, 컬럼 name, rated_power, certification, price

```sql
SELECT m.name, p.rated_power, p.certification, m.price FROM modules m JOIN power p ON p.module_id = m.module_id WHERE p.rated_power >= 1000 AND p.certification = '80PLUS TITANIUM' ORDER BY m.price ASC
```

```json
[
 {
  "name": "be quiet! DARK POWER 13 1000W TITANIUM",
  "rated_power": 1000,
  "certification": "80PLUS TITANIUM",
  "price": 308000
 },
 {
  "name": "시소닉 PRIME TX-1000 TITANIUM",
  "rated_power": 1000,
  "certification": "80PLUS TITANIUM",
  "price": 317000
 },
 {
  "name": "시소닉 PRIME TX-1300 TITANIUM",
  "rated_power": 1300,
  "certification": "80PLUS TITANIUM",
  "price": 382000
 },
 {
  "name": "시소닉 PRIME TX-1600 TITANIUM",
  "rated_power": 1600,
  "certification": "80PLUS TITANIUM",
  "price": 447000
 },
 {
  "name": "Corsair AX1600i",
  "rated_power": 1600,
  "certification": "80PLUS TITANIUM",
  "price": 517000
 }
]
```

</details>

<details><summary><b>P14</b> 2TB SSD 중 읽기 속도 7000 이상 — pass · 결과 표 23개</summary>

- 의도: 용량 표기 (2000/2048 혼재)
- 요청: `{"question": "2TB SSD 중 읽기 속도 7000 이상", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.99, "model": "jev-1.14.0", "latency_ms": 213, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1909 ms = 판정 213 + 생성 1678 + 실행 1 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "610", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.990", "retry_count": "1", "latency_ms": "1895"}
- 결과: 23행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, capacity, read_speed

```sql
SELECT m.*, s.capacity, s.read_speed FROM modules m JOIN ssds s ON s.module_id = m.module_id WHERE s.capacity BETWEEN 1920 AND 2048 AND s.read_speed >= 7000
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
  "capacity": 2000,
  "read_speed": 7450
 },
 {
  "module_id": 756,
  "category_id": 6,
  "name": "WD Black SN850X M.2 NVMe 2TB",
  "brand": "Western Digital",
  "price": 239000,
  "performance_score": 51176,
  "image_url": null,
  "capacity": 2000,
  "read_speed": 7300
 },
 {
  "module_id": 759,
  "category_id": 6,
  "name": "삼성전자 990 EVO Plus M.2 NVMe 2TB",
  "brand": "삼성전자",
  "price": 245000,
  "performance_score": 45241,
  "image_url": null,
  "capacity": 2000,
  "read_speed": 7250
 },
 {
  "module_id": 764,
  "category_id": 6,
  "name": "삼성전자 980 PRO M.2 NVMe 2TB",
  "brand": "삼성전자",
  "price": 255000,
  "performance_score": 41176,
  "image_url": null,
  "capacity": 2000,
  "read_speed": 7000
 },
 {
  "module_id": 775,
  "category_id": 6,
  "name": "SK하이닉스 Platinum P41 M.2 NVMe 2TB",
  "brand": "SK하이닉스",
  "price": 255000,
  "performance_score": 44424,
  "image_url": null,
  "capacity": 2000,
  "read_speed": 7000
 }
]
```

</details>

<details><summary><b>P15</b> 2.5인치 SSD 보여줘 — pass · 결과 표 32개</summary>

- 의도: 폼팩터 값 표기
- 요청: `{"question": "2.5인치 SSD 보여줘", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.98, "model": "jev-1.14.0", "latency_ms": 196, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1373 ms = 판정 196 + 생성 1155 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "612", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.980", "retry_count": "1", "latency_ms": "1356"}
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
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.99, "model": "jev-1.14.0", "latency_ms": 197, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1369 ms = 판정 197 + 생성 1152 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "614", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.990", "retry_count": "1", "latency_ms": "1353"}
- 결과: 33행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, module_id, interface_type, capacity, rpm, buffer_memory

```sql
SELECT m.*, h.* FROM modules m JOIN hdds h ON h.module_id = m.module_id WHERE m.brand = 'Seagate' AND h.capacity >= 8 ORDER BY m.price ASC
```

```json
[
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
  "module_id": 989,
  "category_id": 7,
  "name": "Seagate SkyHawk 5400/256M 8TB",
  "brand": "Seagate",
  "price": 272000,
  "performance_score": 1361,
  "image_url": null,
  "interface_type": "SATA3",
  "capacity": 8,
  "rpm": 5400,
  "buffer_memory": 256
 },
 {
  "module_id": 1037,
  "category_id": 7,
  "name": "Seagate Exos 7E10 7200/256M 8TB",
  "brand": "Seagate",
  "price": 280000,
  "performance_score": 1826,
  "image_url": null,
  "interface_type": "SATA3",
  "capacity": 8,
  "rpm": 7200,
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
  "module_id": 990,
  "category_id": 7,
  "name": "Seagate SkyHawk AI 7200/256M 8TB",
  "brand": "Seagate",
  "price": 320000,
  "performance_score": 1747,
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
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.95, "model": "jev-1.14.0", "latency_ms": 179, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1403 ms = 판정 179 + 생성 1197 + 실행 1 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "615", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.950", "retry_count": "1", "latency_ms": "1380"}
- 결과: 15행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, module_id, memory_spec, capacity, clock, package_count

```sql
SELECT m.*, r.* FROM modules m JOIN rams r ON r.module_id = m.module_id WHERE r.memory_spec = 'DDR5' AND r.clock = 6000 AND r.capacity = 32 ORDER BY m.price ASC
```

```json
[
 {
  "module_id": 388,
  "category_id": 3,
  "name": "TeamGroup T-Force Vulcan DDR5-6000 CL30 32GB(16Gx2)",
  "brand": "TeamGroup",
  "price": 149000,
  "performance_score": 96000,
  "image_url": null,
  "memory_spec": "DDR5",
  "capacity": 32,
  "clock": 6000,
  "package_count": 2
 },
 {
  "module_id": 394,
  "category_id": 3,
  "name": "Kingston FURY Beast DDR5-6000 CL36 32GB(16Gx2)",
  "brand": "Kingston",
  "price": 156000,
  "performance_score": 96000,
  "image_url": null,
  "memory_spec": "DDR5",
  "capacity": 32,
  "clock": 6000,
  "package_count": 2
 },
 {
  "module_id": 397,
  "category_id": 3,
  "name": "Kingston FURY Beast DDR5-6000 CL36 32GB",
  "brand": "Kingston",
  "price": 156000,
  "performance_score": 48000,
  "image_url": null,
  "memory_spec": "DDR5",
  "capacity": 32,
  "clock": 6000,
  "package_count": 1
 },
 {
  "module_id": 400,
  "category_id": 3,
  "name": "ESSENCORE KLEVV CRAS V RGB DDR5-6000 CL30 32GB(16Gx2)",
  "brand": "ESSENCORE",
  "price": 156000,
  "performance_score": 96000,
  "image_url": null,
  "memory_spec": "DDR5",
  "capacity": 32,
  "clock": 6000,
  "package_count": 2
 },
 {
  "module_id": 448,
  "category_id": 3,
  "name": "ADATA XPG Lancer Blade DDR5-6000 CL30 32GB(16Gx2)",
  "brand": "ADATA",
  "price": 156000,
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
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.96, "model": "jev-1.14.0", "latency_ms": 181, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1422 ms = 판정 181 + 생성 1221 + 실행 1 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "617", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.960", "retry_count": "1", "latency_ms": "1406"}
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
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.99, "model": "jev-1.14.0", "latency_ms": 187, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1474 ms = 판정 187 + 생성 1268 + 실행 1 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "619", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.990", "retry_count": "1", "latency_ms": "1460"}
- 결과: 24행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable

```sql
SELECT m.*, c.socket, c.cores, c.threads, c.has_graphics, c.clock_speed, c.tdp_watt, c.overclockable FROM modules m JOIN cpus c ON c.module_id = m.module_id WHERE c.socket = 'AM5' AND c.has_graphics = 1 ORDER BY m.price ASC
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

<details><summary><b>P20</b> TDP 65W 이하 CPU — pass · 결과 표 99개</summary>

- 의도: TDP
- 요청: `{"question": "TDP 65W 이하 CPU", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.99, "model": "jev-1.14.0", "latency_ms": 222, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1649 ms = 판정 222 + 생성 1374 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "621", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.990", "retry_count": "1", "latency_ms": "1601"}
- 결과: 99행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, tdp_watt, cores, threads, socket, clock_speed, has_graphics, overclockable

```sql
SELECT m.*, c.tdp_watt, c.cores, c.threads, c.socket, c.clock_speed, c.has_graphics, c.overclockable FROM modules m JOIN cpus c ON c.module_id = m.module_id WHERE c.tdp_watt <= 65 ORDER BY m.price ASC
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
  "image_url": null,
  "tdp_watt": 46,
  "cores": 2,
  "threads": 2,
  "socket": "LGA1700",
  "clock_speed": "3.4GHz",
  "has_graphics": true,
  "overclockable": false
 },
 {
  "module_id": 81,
  "category_id": 1,
  "name": "AMD 라이젠3 4100",
  "brand": "AMD",
  "price": 69000,
  "performance_score": 11200,
  "image_url": null,
  "tdp_watt": 65,
  "cores": 4,
  "threads": 8,
  "socket": "AM4",
  "clock_speed": "3.8GHz",
  "has_graphics": false,
  "overclockable": true
 },
 {
  "module_id": 77,
  "category_id": 1,
  "name": "AMD 라이젠3 3100",
  "brand": "AMD",
  "price": 79000,
  "performance_score": 11800,
  "image_url": null,
  "tdp_watt": 65,
  "cores": 4,
  "threads": 8,
  "socket": "AM4",
  "clock_speed": "3.6GHz",
  "has_graphics": false,
  "overclockable": true
 },
 {
  "module_id": 79,
  "category_id": 1,
  "name": "AMD 라이젠3 3200G",
  "brand": "AMD",
  "price": 79000,
  "performance_score": 7200,
  "image_url": null,
  "tdp_watt": 65,
  "cores": 4,
  "threads": 4,
  "socket": "AM4",
  "clock_speed": "3.6GHz",
  "has_graphics": true,
  "overclockable": true
 },
 {
  "module_id": 75,
  "category_id": 1,
  "name": "인텔 펜티엄 골드 G7400",
  "brand": "인텔",
  "price": 89000,
  "performance_score": 6500,
  "image_url": null,
  "tdp_watt": 46,
  "cores": 2,
  "threads": 4,
  "socket": "LGA1700",
  "clock_speed": "3.7GHz",
  "has_graphics": true,
  "overclockable": false
 }
]
```

</details>

<details><summary><b>P21</b> 오버클럭 되는 LGA1700 CPU — pass · 결과 표 24개</summary>

- 의도: 불리언 + 소켓
- 요청: `{"question": "오버클럭 되는 LGA1700 CPU", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.98, "model": "jev-1.14.0", "latency_ms": 183, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1537 ms = 판정 183 + 생성 1322 + 실행 1 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "623", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.980", "retry_count": "1", "latency_ms": "1509"}
- 결과: 24행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable

```sql
SELECT m.*, c.* FROM modules m JOIN cpus c ON c.module_id = m.module_id WHERE c.overclockable = 1 AND c.socket = 'LGA1700'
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
  "image_url": null,
  "socket": "LGA1700",
  "cores": 10,
  "threads": 16,
  "has_graphics": true,
  "clock_speed": "3.7GHz",
  "tdp_watt": 125,
  "overclockable": true
 },
 {
  "module_id": 10,
  "category_id": 1,
  "name": "인텔 코어 i5-12600KF",
  "brand": "인텔",
  "price": 239000,
  "performance_score": 27600,
  "image_url": null,
  "socket": "LGA1700",
  "cores": 10,
  "threads": 16,
  "has_graphics": false,
  "clock_speed": "3.7GHz",
  "tdp_watt": 125,
  "overclockable": true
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
  "module_id": 17,
  "category_id": 1,
  "name": "인텔 코어 i9-12900K",
  "brand": "인텔",
  "price": 589000,
  "performance_score": 41000,
  "image_url": null,
  "socket": "LGA1700",
  "cores": 16,
  "threads": 24,
  "has_graphics": true,
  "clock_speed": "3.2GHz",
  "tdp_watt": 125,
  "overclockable": true
 }
]
```

</details>

<details><summary><b>P22</b> 16코어 이상 CPU 가격 낮은 순 — pass · 결과 표 40개</summary>

- 의도: 코어 + 정렬
- 요청: `{"question": "16코어 이상 CPU 가격 낮은 순", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.99, "model": "jev-1.14.0", "latency_ms": 187, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1801 ms = 판정 187 + 생성 1578 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "626", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.990", "retry_count": "1", "latency_ms": "1768"}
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
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.98, "model": "jev-1.14.0", "latency_ms": 189, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1882 ms = 판정 189 + 생성 1655 + 실행 1 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "628", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.980", "retry_count": "1", "latency_ms": "1848"}
- 결과: 18행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url

```sql
SELECT m.* FROM modules m JOIN main_boards mb ON mb.module_id = m.module_id WHERE mb.chipset = 'Z790' AND mb.memory_spec = 'DDR5' ORDER BY m.price ASC
```

```json
[
 {
  "module_id": 175,
  "category_id": 2,
  "name": "ASRock Z790 Pro RS",
  "brand": "ASRock",
  "price": 289000,
  "performance_score": null,
  "image_url": null
 },
 {
  "module_id": 172,
  "category_id": 2,
  "name": "GIGABYTE Z790 UD AX",
  "brand": "GIGABYTE",
  "price": 299000,
  "performance_score": null,
  "image_url": null
 },
 {
  "module_id": 163,
  "category_id": 2,
  "name": "ASUS PRIME Z790-P WIFI",
  "brand": "ASUS",
  "price": 329000,
  "performance_score": null,
  "image_url": null
 },
 {
  "module_id": 168,
  "category_id": 2,
  "name": "MSI PRO Z790-A MAX WIFI",
  "brand": "MSI",
  "price": 339000,
  "performance_score": null,
  "image_url": null
 },
 {
  "module_id": 174,
  "category_id": 2,
  "name": "ASRock Z790 Steel Legend WiFi",
  "brand": "ASRock",
  "price": 359000,
  "performance_score": null,
  "image_url": null
 }
]
```

</details>

<details><summary><b>P24</b> 메모리 슬롯이 2개인 메인보드 — pass · 결과 표 30개</summary>

- 의도: 슬롯 수
- 요청: `{"question": "메모리 슬롯이 2개인 메인보드", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.96, "model": "jev-1.14.0", "latency_ms": 202, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1360 ms = 판정 202 + 생성 1138 + 실행 1 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "631", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.960", "retry_count": "1", "latency_ms": "1345"}
- 결과: 30행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset

```sql
SELECT m.*, mb.* FROM modules m JOIN main_boards mb ON mb.module_id = m.module_id WHERE mb.memory_slots = 2 ORDER BY m.price ASC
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
 }
]
```

</details>

<details><summary><b>P25</b> 라이젠7 7800X3D랑 맞는 메인보드 — pass · 결과 표 59개</summary>

- 의도: 호환 뷰 (제품명 검색)
- 요청: `{"question": "라이젠7 7800X3D랑 맞는 메인보드", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.94, "model": "jev-1.14.0", "latency_ms": 200, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1915 ms = 판정 200 + 생성 1690 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "634", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.940", "retry_count": "1", "latency_ms": "1894"}
- 결과: 59행, 컬럼 module_id, name, brand, price, performance_score, image_url

```sql
SELECT m.module_id, m.name, m.brand, m.price, m.performance_score, m.image_url FROM v_cpu_board_compat v JOIN modules m ON m.module_id = v.board_id WHERE v.cpu_id = (SELECT mc.module_id FROM modules mc JOIN cpus c ON c.module_id = mc.module_id WHERE mc.name LIKE '%7800X3D%' ORDER BY mc.price ASC LIMIT 1) ORDER BY m.price ASC
```

```json
[
 {
  "module_id": 277,
  "name": "GIGABYTE A620M S2H",
  "brand": "GIGABYTE",
  "price": 109000,
  "performance_score": null,
  "image_url": null
 },
 {
  "module_id": 281,
  "name": "MSI PRO A620M-E",
  "brand": "MSI",
  "price": 109000,
  "performance_score": null,
  "image_url": null
 },
 {
  "module_id": 282,
  "name": "ASRock A620M-HDV/M.2+",
  "brand": "ASRock",
  "price": 109000,
  "performance_score": null,
  "image_url": null
 },
 {
  "module_id": 280,
  "name": "ASUS PRIME A620M-E",
  "brand": "ASUS",
  "price": 119000,
  "performance_score": null,
  "image_url": null
 },
 {
  "module_id": 245,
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
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.98, "model": "jev-1.14.0", "latency_ms": 200, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1445 ms = 판정 200 + 생성 1231 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "636", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.980", "retry_count": "1", "latency_ms": "1436"}
- 결과: 1행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url

```sql
SELECT m.* FROM modules m JOIN main_boards mb ON mb.module_id = m.module_id WHERE m.brand = 'MSI' ORDER BY m.price ASC LIMIT 1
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
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 1.0, "model": "jev-1.14.0", "latency_ms": 188, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1310 ms = 판정 188 + 생성 1110 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "639", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "1.000", "retry_count": "1", "latency_ms": "1302"}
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
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.98, "model": "jev-1.14.0", "latency_ms": 189, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1448 ms = 판정 189 + 생성 1168 + 실행 74 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "641", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.980", "retry_count": "1", "latency_ms": "1434"}
- 결과: 10행, 컬럼 category_name, module_id, category_id, name, brand, price, performance_score, image_url

```sql
SELECT c.category_name, m.*
FROM modules m
JOIN categories c ON m.category_id = c.category_id
WHERE m.price = (
    SELECT MIN(price)
    FROM modules
    WHERE category_id = m.category_id
)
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
  "category_name": "MAINBOARD",
  "module_id": 300,
  "category_id": 2,
  "name": "ASUS PRIME A520M-E",
  "brand": "ASUS",
  "price": 79000,
  "performance_score": null,
  "image_url": null
 },
 {
  "category_name": "RAM",
  "module_id": 334,
  "category_id": 3,
  "name": "삼성전자 DDR4-2666 8GB",
  "brand": "삼성전자",
  "price": 28000,
  "performance_score": 21328,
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
 }
]
```

</details>

<details><summary><b>J01</b> 50만원 이하로 컴퓨터 견적 맞춰줘 — pass · 결과 표 4개</summary>

- 의도: 견적 결과 검증 (호환·예산·구성)
- 요청: `{"question": "50만원 이하로 컴퓨터 견적 맞춰줘", "userId": 2}`
- 판정: {"status": "judged", "verdict": "recommendation", "confidence": 0.99, "model": "jev-1.14.0", "latency_ms": 191, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 4919 ms = 판정 191 + 생성 4709 + 실행 6 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "645", "user_id": "2", "status": "SUCCESS", "verdict": "recommendation", "verdict_confidence": "0.990", "retry_count": "1", "latency_ms": "4909"}
- 결과: 4행, 컬럼 category_name, module_id, category_id, name, brand, price, performance_score, image_url, total_price

```sql
WITH cpu AS (SELECT c.module_id FROM cpus c JOIN modules m ON m.module_id = c.module_id WHERE m.price <= 100000 ORDER BY (m.price <= 100000) DESC, CASE WHEN m.price <= 100000 THEN m.performance_score END DESC, m.price ASC LIMIT 1), board AS (SELECT v.board_id AS module_id FROM v_cpu_board_compat v JOIN cpu ON cpu.module_id = v.cpu_id JOIN modules m ON m.module_id = v.board_id WHERE m.price <= 80000 ORDER BY (m.price <= 80000) DESC, CASE WHEN m.price <= 80000 THEN m.performance_score END DESC, m.price ASC LIMIT 1), ram AS (SELECT v.ram_id AS module_id FROM v_ram_board_compat v JOIN board ON board.module_id = v.board_id JOIN modules m ON m.module_id = v.ram_id WHERE m.price <= 80000 ORDER BY (m.price <= 80000) DESC, CASE WHEN m.price <= 80000 THEN m.performance_score END DESC, m.price ASC LIMIT 1), gpu AS (SELECT g.module_id FROM graphic_cards g JOIN modules m ON m.module_id = g.module_id WHERE m.price <= 120000 ORDER BY (m.price <= 120000) DESC, CASE WHEN m.price <= 120000 THEN m.performance_score END DESC, m.price ASC LIMIT 1), psu AS (SELECT v.power_id AS module_id FROM v_gpu_power_compat v JOIN gpu ON gpu.module_id = v.gpu_id JOIN modules m ON m.module_id = v.power_id WHERE m.price <= 50000 ORDER BY (m.price <= 50000) DESC, CASE WHEN m.price <= 50000 THEN m.performance_score END DESC, m.price ASC LIMIT 1), ssd AS (SELECT s.module_id FROM ssds s JOIN modules m ON m.module_id = s.module_id WHERE m.price <= 70000 ORDER BY (m.price <= 70000) DESC, CASE WHEN m.price <= 70000 THEN m.performance_score END DESC, m.price ASC LIMIT 1), picked AS (SELECT module_id FROM cpu UNION ALL SELECT module_id FROM board UNION ALL SELECT module_id FROM ram UNION ALL SELECT module_id FROM gpu UNION ALL SELECT module_id FROM psu UNION ALL SELECT module_id FROM ssd) SELECT ct.category_name, m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, SUM(m.price) OVER () AS total_price FROM picked p JOIN modules m ON m.module_id = p.module_id JOIN categories ct ON ct.category_id = m.category_id ORDER BY m.category_id
```

```json
[
 {
  "category_name": "CPU",
  "module_id": 87,
  "category_id": 1,
  "name": "AMD 라이젠5 5500",
  "brand": "AMD",
  "price": 99000,
  "performance_score": 19500,
  "image_url": null,
  "total_price": 295000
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
  "total_price": 295000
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
  "total_price": 295000
 },
 {
  "category_name": "SSD",
  "module_id": 892,
  "category_id": 6,
  "name": "ADATA LEGEND 860 M.2 NVMe 500GB",
  "brand": "ADATA",
  "price": 63000,
  "performance_score": 29661,
  "image_url": null,
  "total_price": 295000
 }
]
```

</details>

<details><summary><b>J02</b> 80만원으로 사무용 컴퓨터 견적 맞춰줘. 그래픽카드 없이 내장그래픽으로 — pass · 결과 표 5개</summary>

- 의도: 견적 결과 검증 (호환·예산·구성)
- 요청: `{"question": "80만원으로 사무용 컴퓨터 견적 맞춰줘. 그래픽카드 없이 내장그래픽으로", "userId": 2}`
- 판정: {"status": "judged", "verdict": "recommendation", "confidence": 0.99, "model": "jev-1.14.0", "latency_ms": 192, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 4705 ms = 판정 192 + 생성 4483 + 실행 5 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "647", "user_id": "2", "status": "SUCCESS", "verdict": "recommendation", "verdict_confidence": "0.990", "retry_count": "1", "latency_ms": "4683"}
- 결과: 5행, 컬럼 category_name, module_id, category_id, name, brand, price, performance_score, image_url, total_price

```sql
WITH cpu AS (SELECT c.module_id FROM cpus c JOIN modules m ON m.module_id = c.module_id WHERE c.has_graphics = 1 AND m.price <= 200000 ORDER BY (m.price <= 200000) DESC, CASE WHEN m.price <= 200000 THEN m.performance_score END DESC, m.price ASC LIMIT 1), board AS (SELECT v.board_id AS module_id FROM v_cpu_board_compat v JOIN cpu ON cpu.module_id = v.cpu_id JOIN modules m ON m.module_id = v.board_id WHERE m.price <= 150000 ORDER BY (m.price <= 150000) DESC, CASE WHEN m.price <= 150000 THEN m.performance_score END DESC, m.price ASC LIMIT 1), ram AS (SELECT v.ram_id AS module_id FROM v_ram_board_compat v JOIN board ON board.module_id = v.board_id JOIN modules m ON m.module_id = v.ram_id WHERE m.price <= 100000 ORDER BY (m.price <= 100000) DESC, CASE WHEN m.price <= 100000 THEN m.performance_score END DESC, m.price ASC LIMIT 1), ssd AS (SELECT s.module_id FROM ssds s JOIN modules m ON m.module_id = s.module_id WHERE m.price <= 150000 ORDER BY (m.price <= 150000) DESC, CASE WHEN m.price <= 150000 THEN m.performance_score END DESC, m.price ASC LIMIT 1), psu AS (SELECT p.module_id FROM power p JOIN modules m ON m.module_id = p.module_id WHERE m.price <= 100000 ORDER BY (m.price <= 100000) DESC, CASE WHEN m.price <= 100000 THEN m.performance_score END DESC, m.price ASC LIMIT 1), picked AS (SELECT module_id FROM cpu UNION ALL SELECT module_id FROM board UNION ALL SELECT module_id FROM ram UNION ALL SELECT module_id FROM ssd UNION ALL SELECT module_id FROM psu) SELECT ct.category_name, m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, SUM(m.price) OVER () AS total_price FROM picked p JOIN modules m ON m.module_id = p.module_id JOIN categories ct ON ct.category_id = m.category_id ORDER BY m.category_id
```

```json
[
 {
  "category_name": "CPU",
  "module_id": 92,
  "category_id": 1,
  "name": "AMD 라이젠5 5600GT",
  "brand": "AMD",
  "price": 129000,
  "performance_score": 20100,
  "image_url": null,
  "total_price": 447000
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
  "total_price": 447000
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
  "total_price": 447000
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
  "total_price": 447000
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
  "total_price": 447000
 }
]
```

</details>

<details><summary><b>J03</b> 500만원으로 최고 사양 게이밍 컴퓨터 견적 맞춰줘 — pass · 결과 표 6개</summary>

- 의도: 견적 결과 검증 (호환·예산·구성)
- 요청: `{"question": "500만원으로 최고 사양 게이밍 컴퓨터 견적 맞춰줘", "userId": 2}`
- 판정: {"status": "judged", "verdict": "recommendation", "confidence": 0.99, "model": "jev-1.14.0", "latency_ms": 197, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 5068 ms = 판정 197 + 생성 4840 + 실행 5 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "650", "user_id": "2", "status": "SUCCESS", "verdict": "recommendation", "verdict_confidence": "0.990", "retry_count": "1", "latency_ms": "5046"}
- 결과: 6행, 컬럼 category_name, module_id, category_id, name, brand, price, performance_score, image_url, total_price

```sql
WITH cpu AS (SELECT c.module_id FROM cpus c JOIN modules m ON m.module_id = c.module_id ORDER BY (m.price <= 1000000) DESC, CASE WHEN m.price <= 1000000 THEN m.performance_score END DESC, m.price ASC LIMIT 1), board AS (SELECT v.board_id AS module_id FROM v_cpu_board_compat v JOIN cpu ON cpu.module_id = v.cpu_id JOIN modules m ON m.module_id = v.board_id ORDER BY (m.price <= 500000) DESC, CASE WHEN m.price <= 500000 THEN m.performance_score END DESC, m.price ASC LIMIT 1), ram AS (SELECT v.ram_id AS module_id FROM v_ram_board_compat v JOIN board ON board.module_id = v.board_id JOIN modules m ON m.module_id = v.ram_id ORDER BY (m.price <= 500000) DESC, CASE WHEN m.price <= 500000 THEN m.performance_score END DESC, m.price ASC LIMIT 1), gpu AS (SELECT g.module_id FROM graphic_cards g JOIN modules m ON m.module_id = g.module_id ORDER BY (m.price <= 2000000) DESC, CASE WHEN m.price <= 2000000 THEN m.performance_score END DESC, m.price ASC LIMIT 1), psu AS (SELECT v.power_id AS module_id FROM v_gpu_power_compat v JOIN gpu ON gpu.module_id = v.gpu_id JOIN modules m ON m.module_id = v.power_id ORDER BY (m.price <= 500000) DESC, CASE WHEN m.price <= 500000 THEN m.performance_score END DESC, m.price ASC LIMIT 1), ssd AS (SELECT s.module_id FROM ssds s JOIN modules m ON m.module_id = s.module_id ORDER BY (m.price <= 500000) DESC, CASE WHEN m.price <= 500000 THEN m.performance_score END DESC, m.price ASC LIMIT 1), picked AS (SELECT module_id FROM cpu UNION ALL SELECT module_id FROM board UNION ALL SELECT module_id FROM ram UNION ALL SELECT module_id FROM gpu UNION ALL SELECT module_id FROM psu UNION ALL SELECT module_id FROM ssd) SELECT ct.category_name, m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, SUM(m.price) OVER () AS total_price FROM picked p JOIN modules m ON m.module_id = p.module_id JOIN categories ct ON ct.category_id = m.category_id ORDER BY m.category_id
```

```json
[
 {
  "category_name": "CPU",
  "module_id": 135,
  "category_id": 1,
  "name": "AMD 라이젠9 9950X",
  "brand": "AMD",
  "price": 899000,
  "performance_score": 66500,
  "image_url": null,
  "total_price": 3750000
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
  "total_price": 3750000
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
  "total_price": 3750000
 },
 {
  "category_name": "GPU",
  "module_id": 534,
  "category_id": 4,
  "name": "갤럭시 GALAX 지포스 RTX 5080 EX 게이머 OC 16GB",
  "brand": "갤럭시",
  "price": 1849000,
  "performance_score": 36707,
  "image_url": null,
  "total_price": 3750000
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
  "total_price": 3750000
 }
]
```

</details>

<details><summary><b>J04</b> 100만원 이상 예산으로 컴퓨터 견적 맞춰줘. — pass · 결과 표 6개</summary>

- 의도: 견적 결과 검증 (호환·예산·구성)
- 요청: `{"question": "100만원 이상 예산으로 컴퓨터 견적 맞춰줘.", "budgetMin": 1000000, "userId": 2}`
- 판정: {"status": "judged", "verdict": "recommendation", "confidence": 0.99, "model": "jev-1.14.0", "latency_ms": 291, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 2950 ms = 판정 291 + 생성 2643 + 실행 3 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "652", "user_id": "2", "status": "SUCCESS", "verdict": "recommendation", "verdict_confidence": "0.990", "retry_count": "1", "latency_ms": "2939"}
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
- 판정: {"status": "judged", "verdict": "recommendation", "confidence": 0.98, "model": "jev-1.14.0", "latency_ms": 187, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 4463 ms = 판정 187 + 생성 4253 + 실행 8 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "655", "user_id": "2", "status": "SUCCESS", "verdict": "recommendation", "verdict_confidence": "0.980", "retry_count": "1", "latency_ms": "4450"}
- 결과: 6행, 컬럼 category_name, module_id, category_id, name, brand, price, performance_score, image_url, total_price

```sql
WITH cpu AS (
 SELECT c.module_id
 FROM cpus c
 JOIN modules m ON m.module_id = c.module_id
 WHERE c.cores >= 4
 ORDER BY m.performance_score DESC, m.price ASC
 LIMIT 1
),
board AS (
 SELECT v.board_id AS module_id
 FROM v_cpu_board_compat v
 JOIN cpu ON cpu.module_id = v.cpu_id
 JOIN modules m ON m.module_id = v.board_id
 ORDER BY m.performance_score DESC, m.price ASC
 LIMIT 1
),
ram AS (
 SELECT v.ram_id AS module_id
 FROM v_ram_board_compat v
 JOIN board ON board.module_id = v.board_id
 JOIN rams r ON r.module_id = v.ram_id
 JOIN modules m ON m.module_id = v.ram_id
 WHERE r.capacity >= 16
 ORDER BY m.performance_score DESC, m.price ASC
 LIMIT 1
),
gpu AS (
 SELECT g.module_id
 FROM graphic_cards g
 JOIN modules m ON m.module_id = g.module_id
 WHERE g.memory_capacity >= 4
 ORDER BY m.performance_score DESC, m.price ASC
 LIMIT 1
),
psu AS (
 SELECT v.power_id AS module_id
 FROM v_gpu_power_compat v
 JOIN gpu ON gpu.module_id = v.gpu_id
 JOIN modules m ON m.module_id = v.power_id
 ORDER BY m.performance_score DESC, m.price ASC
 LIMIT 1
),
ssd AS (
 SELECT s.module_id
 FROM ssds s
 JOIN modules m ON m.module_id = s.module_id
 WHERE s.capacity >= 30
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
SELECT ct.category_name, m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url,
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

<details><summary><b>Q21#2</b> 50만원 이하 그래픽카드를 VRAM 큰 순서로 보여줘 — pass · 결과 표 46개</summary>

- 의도: 가격 필터 + 사양 정렬
- 요청: `{"question": "50만원 이하 그래픽카드를 VRAM 큰 순서로 보여줘", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.96, "model": "jev-1.14.0", "latency_ms": 197, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1547 ms = 판정 197 + 생성 1328 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "657", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.960", "retry_count": "1", "latency_ms": "1529"}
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
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.99, "model": "jev-1.14.0", "latency_ms": 191, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1493 ms = 판정 191 + 생성 1265 + 실행 1 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "659", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.990", "retry_count": "1", "latency_ms": "1460"}
- 결과: 32행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable

```sql
SELECT m.*, c.cores, c.threads, c.has_graphics, c.clock_speed, c.tdp_watt, c.overclockable FROM modules m JOIN cpus c ON c.module_id = m.module_id WHERE c.socket = 'AM4' AND c.cores >= 6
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

<details><summary><b>Q23#2</b> DDR4 램 중 3200MT/s 이상인 제품 싼 순서로 — pass · 결과 표 57개</summary>

- 의도: 램 규격·클럭
- 요청: `{"question": "DDR4 램 중 3200MT/s 이상인 제품 싼 순서로", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 1.0, "model": "jev-1.14.0", "latency_ms": 183, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1606 ms = 판정 183 + 생성 1397 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "662", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "1.000", "retry_count": "1", "latency_ms": "1584"}
- 결과: 57행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, memory_spec, capacity, clock, package_count

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, r.memory_spec, r.capacity, r.clock, r.package_count FROM modules m JOIN rams r ON r.module_id = m.module_id WHERE r.memory_spec = 'DDR4' AND r.clock >= 3200 ORDER BY m.price ASC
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
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.99, "model": "jev-1.14.0", "latency_ms": 198, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1416 ms = 판정 198 + 생성 1202 + 실행 1 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "664", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.990", "retry_count": "1", "latency_ms": "1404"}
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
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.99, "model": "jev-1.14.0", "latency_ms": 191, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 52536 ms = 판정 191 + 생성 52334 + 실행 1 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "666", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.990", "retry_count": "1", "latency_ms": "52530"}
- 결과: 17행, 컬럼 name, rated_power, certification, price

```sql
SELECT m.name, p.rated_power, p.certification, m.price FROM modules m JOIN power p ON p.module_id = m.module_id WHERE p.rated_power >= 850 AND p.certification = '80PLUS PLATINUM' ORDER BY m.price ASC
```

```json
[
 {
  "name": "시소닉 VERTEX PX-850 PLATINUM",
  "rated_power": 850,
  "certification": "80PLUS PLATINUM",
  "price": 227000
 },
 {
  "name": "슈퍼플라워 LEADEX PLATINUM SE 1000W",
  "rated_power": 1000,
  "certification": "80PLUS PLATINUM",
  "price": 232000
 },
 {
  "name": "be quiet! STRAIGHT POWER 12 850W PLATINUM",
  "rated_power": 850,
  "certification": "80PLUS PLATINUM",
  "price": 235000
 },
 {
  "name": "시소닉 VERTEX PX-1000 PLATINUM",
  "rated_power": 1000,
  "certification": "80PLUS PLATINUM",
  "price": 252000
 },
 {
  "name": "be quiet! STRAIGHT POWER 12 1000W PLATINUM",
  "rated_power": 1000,
  "certification": "80PLUS PLATINUM",
  "price": 262000
 }
]
```

</details>

<details><summary><b>Q26#2</b> M.2 SSD 중 쓰기 속도가 가장 빠른 3개 — pass · 결과 표 3개</summary>

- 의도: SSD 폼팩터 + 정렬 + LIMIT
- 요청: `{"question": "M.2 SSD 중 쓰기 속도가 가장 빠른 3개", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.92, "model": "jev-1.14.0", "latency_ms": 189, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1259 ms = 판정 189 + 생성 1055 + 실행 1 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "669", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.920", "retry_count": "1", "latency_ms": "1248"}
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

<details><summary><b>Q27#2</b> 7200RPM HDD 중 4TB 이상 — pass · 결과 표 100개 (100행 잘림 가능)</summary>

- 의도: HDD 회전수·용량
- 요청: `{"question": "7200RPM HDD 중 4TB 이상", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.99, "model": "jev-1.14.0", "latency_ms": 195, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1386 ms = 판정 195 + 생성 1134 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "671", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.990", "retry_count": "1", "latency_ms": "1334"}
- 결과: 100행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, interface_type, capacity, rpm, buffer_memory

```sql
SELECT m.*, h.interface_type, h.capacity, h.rpm, h.buffer_memory FROM modules m JOIN hdds h ON h.module_id = m.module_id WHERE h.rpm = 7200 AND h.capacity >= 4 ORDER BY m.price ASC
```

```json
[
 {
  "module_id": 1035,
  "category_id": 7,
  "name": "Seagate Exos 7E10 7200/256M 4TB",
  "brand": "Seagate",
  "price": 160000,
  "performance_score": 1409,
  "image_url": null,
  "interface_type": "SATA3",
  "capacity": 4,
  "rpm": 7200,
  "buffer_memory": 256
 },
 {
  "module_id": 1004,
  "category_id": 7,
  "name": "Toshiba N300 7200/256M 4TB",
  "brand": "Toshiba",
  "price": 164000,
  "performance_score": 1307,
  "image_url": null,
  "interface_type": "SATA3",
  "capacity": 4,
  "rpm": 7200,
  "buffer_memory": 256
 },
 {
  "module_id": 1012,
  "category_id": 7,
  "name": "Toshiba X300 7200/256M 4TB",
  "brand": "Toshiba",
  "price": 164000,
  "performance_score": 1357,
  "image_url": null,
  "interface_type": "SATA3",
  "capacity": 4,
  "rpm": 7200,
  "buffer_memory": 256
 },
 {
  "module_id": 1024,
  "category_id": 7,
  "name": "Toshiba N300 Pro 7200/256M 4TB",
  "brand": "Toshiba",
  "price": 176000,
  "performance_score": 1268,
  "image_url": null,
  "interface_type": "SATA3",
  "capacity": 4,
  "rpm": 7200,
  "buffer_memory": 256
 },
 {
  "module_id": 973,
  "category_id": 7,
  "name": "Seagate IronWolf Pro 7200/256M 4TB",
  "brand": "Seagate",
  "price": 184000,
  "performance_score": 1508,
  "image_url": null,
  "interface_type": "SATA3",
  "capacity": 4,
  "rpm": 7200,
  "buffer_memory": 256
 }
]
```

</details>

<details><summary><b>Q28#2</b> 32인치 4K 모니터 보여줘 — pass · 결과 표 22개</summary>

- 의도: '4K' 를 해상도 값으로 바꾸는지
- 요청: `{"question": "32인치 4K 모니터 보여줘", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.98, "model": "jev-1.14.0", "latency_ms": 192, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1661 ms = 판정 192 + 생성 1450 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "673", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.980", "retry_count": "1", "latency_ms": "1646"}
- 결과: 22행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, screen_size, resolution, panel_type, refresh_rate, aspect_ratio

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, mo.screen_size, mo.resolution, mo.panel_type, mo.refresh_rate, mo.aspect_ratio FROM modules m JOIN monitors mo ON mo.module_id = m.module_id WHERE mo.screen_size = 32 AND mo.resolution LIKE '%3840x2160%' ORDER BY m.price ASC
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
  "panel_type": "IPS",
  "refresh_rate": 144,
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
  "module_id": 1173,
  "category_id": 8,
  "name": "LG전자 스마트모니터 32인치 4K IPS 60Hz",
  "brand": "LG전자",
  "price": 548000,
  "performance_score": 498,
  "image_url": null,
  "screen_size": 32.0,
  "resolution": "4K UHD (3840x2160)",
  "panel_type": "IPS",
  "refresh_rate": 60,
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
  "module_id": 1111,
  "category_id": 8,
  "name": "DELL S 32인치 4K VA 60Hz",
  "brand": "DELL",
  "price": 587000,
  "performance_score": 498,
  "image_url": null,
  "screen_size": 32.0,
  "resolution": "4K UHD (3840x2160)",
  "panel_type": "VA",
  "refresh_rate": 60,
  "aspect_ratio": "16:9"
 }
]
```

</details>

<details><summary><b>Q29#2</b> i5-13600K에 맞는 메인보드 중 경고 없는 것 — pass · 결과 표 27개</summary>

- 의도: 호환 뷰 + 경고 뷰 조합
- 요청: `{"question": "i5-13600K에 맞는 메인보드 중 경고 없는 것", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.95, "model": "jev-1.14.0", "latency_ms": 185, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 2264 ms = 판정 185 + 생성 2055 + 실행 6 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "675", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.950", "retry_count": "1", "latency_ms": "2248"}
- 결과: 27행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url FROM v_cpu_board_compat v JOIN main_boards mb ON mb.module_id = v.board_id JOIN modules m ON m.module_id = v.board_id LEFT JOIN v_cpu_board_warnings w ON w.cpu_id = v.cpu_id AND w.board_id = v.board_id WHERE v.cpu_id = (SELECT mc.module_id FROM modules mc JOIN cpus c ON c.module_id = mc.module_id WHERE mc.name LIKE '%i5-13600K%' LIMIT 1) AND w.warning_code IS NULL ORDER BY m.price ASC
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
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.77, "model": "jev-1.14.0", "latency_ms": 191, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 15280 ms = 판정 191 + 생성 15055 + 실행 3 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "677", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.770", "retry_count": "1", "latency_ms": "15251"}
- 결과: 3행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, rated_power, certification, has_16pin, pcie_8pin_count

```sql
SELECT m.*, p.rated_power, p.certification, p.has_16pin, p.pcie_8pin_count FROM power p JOIN modules m ON m.module_id = p.module_id WHERE p.module_id IN (SELECT v.power_id FROM v_gpu_power_compat v JOIN graphic_cards g ON g.module_id = v.gpu_id WHERE g.chipset = 'GeForce RTX 5070') ORDER BY m.price ASC LIMIT 3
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
  "certification": "80PLUS STANDARD",
  "has_16pin": false,
  "pcie_8pin_count": 2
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
  "certification": "80PLUS STANDARD",
  "has_16pin": false,
  "pcie_8pin_count": 2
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
  "certification": "80PLUS STANDARD",
  "has_16pin": false,
  "pcie_8pin_count": 2
 }
]
```

</details>

<details><summary><b>Q31#2</b> 제조사별 메인보드 평균 가격 — pass · 결과 표 4개</summary>

- 의도: 집계. 화면 매퍼가 집계 결과를 못 그릴 수 있음(엣지 1-6)
- 요청: `{"question": "제조사별 메인보드 평균 가격", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 1.0, "model": "jev-1.14.0", "latency_ms": 274, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1372 ms = 판정 274 + 생성 1084 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "679", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "1.000", "retry_count": "1", "latency_ms": "1363"}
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
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 1.0, "model": "jev-1.14.0", "latency_ms": 194, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1533 ms = 판정 194 + 생성 1320 + 실행 8 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "681", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "1.000", "retry_count": "1", "latency_ms": "1525"}
- 결과: 0행, 컬럼 build_id, warnings, total_penalty, messages

```sql
SELECT vb.build_id,
       GROUP_CONCAT(wr.warning_code) AS warnings,
       SUM(wr.penalty) AS total_penalty,
       GROUP_CONCAT(wr.message, '; ') AS messages
FROM v_build_warnings vb
JOIN warning_rules wr ON wr.warning_code = vb.warning_code
GROUP BY vb.build_id
ORDER BY total_penalty ASC
```

</details>

<details><summary><b>Q33#2</b> 배틀그라운드 용도로 150만원 이하 예산의 컴퓨터 견적 맞춰줘. — pass · 결과 표 6개</summary>

- 의도: [간편] 페이지 기본 흐름
- 요청: `{"question": "배틀그라운드 용도로 150만원 이하 예산의 컴퓨터 견적 맞춰줘.", "programs": ["배틀그라운드"], "budgetMax": 1500000, "userId": 2}`
- 판정: {"status": "judged", "verdict": "recommendation", "confidence": 0.99, "model": "jev-1.14.0", "latency_ms": 191, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 4797 ms = 판정 191 + 생성 4565 + 실행 5 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "690", "user_id": "2", "status": "SUCCESS", "verdict": "recommendation", "verdict_confidence": "0.990", "retry_count": "1", "latency_ms": "4763"}
- 결과: 6행, 컬럼 category_name, module_id, category_id, name, brand, price, performance_score, image_url, total_price

```sql
WITH cpu AS (
    SELECT c.module_id
    FROM cpus c
    JOIN modules m ON m.module_id = c.module_id
    WHERE c.cores >= 4
      AND m.price <= 300000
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
    WHERE r.capacity >= 16
      AND m.price <= 150000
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
      AND m.price <= 600000
    ORDER BY (m.price <= 600000) DESC,
             CASE WHEN m.price <= 600000 THEN m.performance_score END DESC,
             m.price ASC
    LIMIT 1
),
psu AS (
    SELECT v.power_id AS module_id
    FROM v_gpu_power_compat v
    JOIN gpu ON gpu.module_id = v.gpu_id
    JOIN modules m ON m.module_id = v.power_id
    WHERE m.price <= 150000
    ORDER BY (m.price <= 150000) DESC,
             CASE WHEN m.price <= 150000 THEN m.performance_score END DESC,
             m.price ASC
    LIMIT 1
),
ssd AS (
    SELECT s.module_id
    FROM ssds s
    JOIN modules m ON m.module_id = s.module_id
    WHERE s.capacity >= 30
      AND m.price <= 150000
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
- 판정: {"status": "judged", "verdict": "recommendation", "confidence": 0.99, "model": "jev-1.14.0", "latency_ms": 197, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 3574 ms = 판정 197 + 생성 3360 + 실행 4 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "692", "user_id": "2", "status": "SUCCESS", "verdict": "recommendation", "verdict_confidence": "0.990", "retry_count": "1", "latency_ms": "3563"}
- 결과: 6행, 컬럼 category_name, module_id, category_id, name, brand, price, performance_score, image_url, total_price

```sql
WITH cpu AS (SELECT c.module_id FROM cpus c JOIN modules m ON m.module_id = c.module_id ORDER BY (m.price <= 600000) DESC, CASE WHEN m.price <= 600000 THEN m.performance_score END DESC, m.price ASC LIMIT 1), board AS (SELECT v.board_id AS module_id FROM v_cpu_board_compat v JOIN cpu ON cpu.module_id = v.cpu_id JOIN modules m ON m.module_id = v.board_id ORDER BY (m.price <= 300000) DESC, CASE WHEN m.price <= 300000 THEN m.performance_score END DESC, m.price ASC LIMIT 1), ram AS (SELECT v.ram_id AS module_id FROM v_ram_board_compat v JOIN board ON board.module_id = v.board_id JOIN modules m ON m.module_id = v.ram_id ORDER BY (m.price <= 200000) DESC, CASE WHEN m.price <= 200000 THEN m.performance_score END DESC, m.price ASC LIMIT 1), gpu AS (SELECT g.module_id FROM graphic_cards g JOIN modules m ON m.module_id = g.module_id ORDER BY (m.price <= 500000) DESC, CASE WHEN m.price <= 500000 THEN m.performance_score END DESC, m.price ASC LIMIT 1), psu AS (SELECT v.power_id AS module_id FROM v_gpu_power_compat v JOIN gpu ON gpu.module_id = v.gpu_id JOIN modules m ON m.module_id = v.power_id ORDER BY (m.price <= 150000) DESC, CASE WHEN m.price <= 150000 THEN m.performance_score END DESC, m.price ASC LIMIT 1), ssd AS (SELECT s.module_id FROM ssds s JOIN modules m ON m.module_id = s.module_id ORDER BY (m.price <= 250000) DESC, CASE WHEN m.price <= 250000 THEN m.performance_score END DESC, m.price ASC LIMIT 1), picked AS (SELECT module_id FROM cpu UNION ALL SELECT module_id FROM board UNION ALL SELECT module_id FROM ram UNION ALL SELECT module_id FROM gpu UNION ALL SELECT module_id FROM psu UNION ALL SELECT module_id FROM ssd) SELECT ct.category_name, m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, SUM(m.price) OVER () AS total_price FROM picked p JOIN modules m ON m.module_id = p.module_id JOIN categories ct ON ct.category_id = m.category_id ORDER BY m.category_id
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
  "total_price": 1441000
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
  "total_price": 1441000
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
  "total_price": 1441000
 },
 {
  "category_name": "GPU",
  "module_id": 467,
  "category_id": 4,
  "name": "ASUS DUAL 지포스 RTX 5060 OC 8GB",
  "brand": "ASUS",
  "price": 466000,
  "performance_score": 21558,
  "image_url": null,
  "total_price": 1441000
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
  "total_price": 1441000
 }
]
```

</details>

<details><summary><b>Q35#2</b> 프리미어 프로 용도로 컴퓨터 견적 맞춰줘. 램은 32GB 이상으로 — pass · 결과 표 6개</summary>

- 의도: [간편] 요청사항이 뒤에 붙는 형태
- 요청: `{"question": "프리미어 프로 용도로 컴퓨터 견적 맞춰줘. 램은 32GB 이상으로", "programs": ["프리미어 프로"], "userId": 2}`
- 판정: {"status": "judged", "verdict": "recommendation", "confidence": 0.98, "model": "jev-1.14.0", "latency_ms": 185, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 3842 ms = 판정 185 + 생성 3626 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "694", "user_id": "2", "status": "SUCCESS", "verdict": "recommendation", "verdict_confidence": "0.980", "retry_count": "1", "latency_ms": "3816"}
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

<details><summary><b>Q36#2</b> 롤 할 컴퓨터 100만원으로 맞춰줘 — pass · 결과 표 4개</summary>

- 의도: 간편 입력 없이 자연어 견적
- 요청: `{"question": "롤 할 컴퓨터 100만원으로 맞춰줘", "userId": 2}`
- 판정: {"status": "judged", "verdict": "recommendation", "confidence": 0.98, "model": "jev-1.14.0", "latency_ms": 194, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 6525 ms = 판정 194 + 생성 6300 + 실행 6 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "696", "user_id": "2", "status": "SUCCESS", "verdict": "recommendation", "verdict_confidence": "0.980", "retry_count": "1", "latency_ms": "6503"}
- 결과: 4행, 컬럼 category_name, module_id, category_id, name, brand, price, performance_score, image_url, total_price

```sql
WITH cpu AS (SELECT c.module_id FROM cpus c JOIN modules m ON m.module_id = c.module_id WHERE m.price <= 200000 ORDER BY (m.price <= 200000) DESC, CASE WHEN m.price <= 200000 THEN m.performance_score END DESC, m.price ASC LIMIT 1), board AS (SELECT v.board_id AS module_id FROM v_cpu_board_compat v JOIN cpu ON cpu.module_id = v.cpu_id JOIN modules m ON m.module_id = v.board_id WHERE m.price <= 150000 ORDER BY (m.price <= 150000) DESC, CASE WHEN m.price <= 150000 THEN m.performance_score END DESC, m.price ASC LIMIT 1), ram AS (SELECT v.ram_id AS module_id FROM v_ram_board_compat v JOIN board ON board.module_id = v.board_id JOIN rams r ON r.module_id = v.ram_id JOIN modules m ON m.module_id = v.ram_id WHERE r.capacity >= 16 AND m.price <= 150000 ORDER BY (m.price <= 150000) DESC, CASE WHEN m.price <= 150000 THEN m.performance_score END DESC, m.price ASC LIMIT 1), gpu AS (SELECT g.module_id FROM graphic_cards g JOIN modules m ON m.module_id = g.module_id WHERE g.memory_capacity >= 4 AND m.price <= 200000 ORDER BY (m.price <= 200000) DESC, CASE WHEN m.price <= 200000 THEN m.performance_score END DESC, m.price ASC LIMIT 1), psu AS (SELECT v.power_id AS module_id FROM v_gpu_power_compat v JOIN gpu ON gpu.module_id = v.gpu_id JOIN modules m ON m.module_id = v.power_id WHERE m.price <= 100000 ORDER BY (m.price <= 100000) DESC, CASE WHEN m.price <= 100000 THEN m.performance_score END DESC, m.price ASC LIMIT 1), ssd AS (SELECT s.module_id FROM ssds s JOIN modules m ON m.module_id = s.module_id WHERE s.capacity >= 512 AND m.price <= 150000 ORDER BY (m.price <= 150000) DESC, CASE WHEN m.price <= 150000 THEN m.performance_score END DESC, m.price ASC LIMIT 1), picked AS (SELECT module_id FROM cpu UNION ALL SELECT module_id FROM board UNION ALL SELECT module_id FROM ram UNION ALL SELECT module_id FROM gpu UNION ALL SELECT module_id FROM psu UNION ALL SELECT module_id FROM ssd) SELECT ct.category_name, m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, SUM(m.price) OVER () AS total_price FROM picked p JOIN modules m ON m.module_id = p.module_id JOIN categories ct ON ct.category_id = m.category_id ORDER BY m.category_id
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
  "total_price": 440000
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
  "total_price": 440000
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
  "total_price": 440000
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
  "total_price": 440000
 }
]
```

</details>

<details><summary><b>Q37#2</b> 사무용 PC 한 대 조립해줘 — pass · 결과 표 5개</summary>

- 의도: 예산 없는 견적
- 요청: `{"question": "사무용 PC 한 대 조립해줘", "userId": 2}`
- 판정: {"status": "judged", "verdict": "recommendation", "confidence": 0.98, "model": "jev-1.14.0", "latency_ms": 182, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 3272 ms = 판정 182 + 생성 3073 + 실행 3 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "698", "user_id": "2", "status": "SUCCESS", "verdict": "recommendation", "verdict_confidence": "0.980", "retry_count": "1", "latency_ms": "3260"}
- 결과: 5행, 컬럼 category_name, module_id, category_id, name, brand, price, performance_score, image_url, total_price

```sql
WITH cpu AS (SELECT c.module_id FROM cpus c JOIN modules m ON m.module_id = c.module_id WHERE c.has_graphics = 1 ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), board AS (SELECT v.board_id AS module_id FROM v_cpu_board_compat v JOIN cpu ON cpu.module_id = v.cpu_id JOIN modules m ON m.module_id = v.board_id ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), ram AS (SELECT v.ram_id AS module_id FROM v_ram_board_compat v JOIN board ON board.module_id = v.board_id JOIN modules m ON m.module_id = v.ram_id ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), psu AS (SELECT p.module_id FROM power p JOIN modules m ON m.module_id = p.module_id ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), ssd AS (SELECT s.module_id FROM ssds s JOIN modules m ON m.module_id = s.module_id ORDER BY m.performance_score DESC, m.price ASC LIMIT 1), picked AS (SELECT module_id FROM cpu UNION ALL SELECT module_id FROM board UNION ALL SELECT module_id FROM ram UNION ALL SELECT module_id FROM psu UNION ALL SELECT module_id FROM ssd) SELECT ct.category_name, m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, SUM(m.price) OVER () AS total_price FROM picked p JOIN modules m ON m.module_id = p.module_id JOIN categories ct ON ct.category_id = m.category_id ORDER BY m.category_id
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
  "total_price": 2449000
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
  "total_price": 2449000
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
  "total_price": 2449000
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
  "total_price": 2449000
 },
 {
  "category_name": "SSD",
  "module_id": 889,
  "category_id": 6,
  "name": "Kingston FURY Renegade G5 M.2 NVMe 4TB",
  "brand": "Kingston",
  "price": 793000,
  "performance_score": 98762,
  "image_url": null,
  "total_price": 2449000
 }
]
```

</details>

<details><summary><b>Q38#2</b> 300만원 안팎으로 견적 짜줘 — pass · 결과 표 6개</summary>

- 의도: '안팎'을 부품 단가로 해석하는 문제(엣지 1-5) 재현 여부. 0행 가능성 높음
- 요청: `{"question": "300만원 안팎으로 견적 짜줘", "userId": 2}`
- 판정: {"status": "judged", "verdict": "recommendation", "confidence": 0.95, "model": "jev-1.14.0", "latency_ms": 204, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 4813 ms = 판정 204 + 생성 4591 + 실행 5 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "700", "user_id": "2", "status": "SUCCESS", "verdict": "recommendation", "verdict_confidence": "0.950", "retry_count": "1", "latency_ms": "4802"}
- 결과: 6행, 컬럼 category_name, module_id, category_id, name, brand, price, performance_score, image_url, total_price

```sql
WITH
cpu AS (
    SELECT c.module_id
    FROM cpus c
    JOIN modules m ON m.module_id = c.module_id
    WHERE m.price <= 800000
    ORDER BY (m.price <= 800000) DESC,
             CASE WHEN m.price <= 800000 THEN m.performance_score END DESC,
             m.price ASC
    LIMIT 1
),
board AS (
    SELECT v.board_id AS module_id
    FROM v_cpu_board_compat v
    JOIN cpu ON cpu.module_id = v.cpu_id
    JOIN modules m ON m.module_id = v.board_id
    WHERE m.price <= 400000
    ORDER BY (m.price <= 400000) DESC,
             CASE WHEN m.price <= 400000 THEN m.performance_score END DESC,
             m.price ASC
    LIMIT 1
),
ram AS (
    SELECT v.ram_id AS module_id
    FROM v_ram_board_compat v
    JOIN board ON board.module_id = v.board_id
    JOIN rams r ON r.module_id = v.ram_id
    JOIN modules m ON m.module_id = v.ram_id
    WHERE m.price <= 300000
    ORDER BY (m.price <= 300000) DESC,
             CASE WHEN m.price <= 300000 THEN m.performance_score END DESC,
             m.price ASC
    LIMIT 1
),
gpu AS (
    SELECT g.module_id
    FROM graphic_cards g
    JOIN modules m ON m.module_id = g.module_id
    WHERE m.price <= 800000
    ORDER BY (m.price <= 800000) DESC,
             CASE WHEN m.price <= 800000 THEN m.performance_score END DESC,
             m.price ASC
    LIMIT 1
),
psu AS (
    SELECT v.power_id AS module_id
    FROM v_gpu_power_compat v
    JOIN gpu ON gpu.module_id = v.gpu_id
    JOIN power p ON p.module_id = v.power_id
    JOIN modules m ON m.module_id = p.module_id
    WHERE m.price <= 300000
    ORDER BY (m.price <= 300000) DESC,
             CASE WHEN m.price <= 300000 THEN m.performance_score END DESC,
             m.price ASC
    LIMIT 1
),
ssd AS (
    SELECT s.module_id
    FROM ssds s
    JOIN modules m ON m.module_id = s.module_id
    WHERE m.price <= 300000
    ORDER BY (m.price <= 300000) DESC,
             CASE WHEN m.price <= 300000 THEN m.performance_score END DESC,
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
  "module_id": 122,
  "category_id": 1,
  "name": "AMD 라이젠9 7950X",
  "brand": "AMD",
  "price": 789000,
  "performance_score": 62500,
  "image_url": null,
  "total_price": 2278000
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
  "total_price": 2278000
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
  "total_price": 2278000
 },
 {
  "category_name": "GPU",
  "module_id": 590,
  "category_id": 4,
  "name": "ASUS ROG STRIX 지포스 RTX 5060 Ti OC 8GB",
  "brand": "ASUS",
  "price": 672000,
  "performance_score": 24904,
  "image_url": null,
  "total_price": 2278000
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
  "total_price": 2278000
 }
]
```

</details>

<details><summary><b>Q39#2</b> 제일 싼 모니터 — pass · 결과 표 1개</summary>

- 의도: 조건은 적지만 대상·기준이 분명. ambiguous 면 오거절
- 요청: `{"question": "제일 싼 모니터", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.96, "model": "jev-1.14.0", "latency_ms": 196, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1148 ms = 판정 196 + 생성 937 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "702", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.960", "retry_count": "1", "latency_ms": "1138"}
- 결과: 1행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio

```sql
SELECT m.*, mon.* FROM modules m JOIN monitors mon ON mon.module_id = m.module_id ORDER BY m.price ASC LIMIT 1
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
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.9, "model": "jev-1.14.0", "latency_ms": 192, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1475 ms = 판정 192 + 생성 1259 + 실행 1 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "704", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.900", "retry_count": "1", "latency_ms": "1455"}
- 결과: 26행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, ram_id, memory_spec, capacity, clock, package_count

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, r.module_id AS ram_id, r.memory_spec, r.capacity, r.clock, r.package_count FROM modules m JOIN rams r ON r.module_id = m.module_id WHERE r.capacity = 16 ORDER BY m.price ASC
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
  "ram_id": 301,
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
  "ram_id": 335,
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
  "ram_id": 437,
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
  "ram_id": 337,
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
  "ram_id": 346,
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
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.99, "model": "jev-1.14.0", "latency_ms": 182, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1928 ms = 판정 182 + 생성 1703 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "706", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.990", "retry_count": "1", "latency_ms": "1890"}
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
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.51, "model": "jev-1.14.0", "latency_ms": 209, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 2126 ms = 판정 209 + 생성 1883 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "708", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.510", "retry_count": "1", "latency_ms": "2097"}
- 결과: 100행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, g.chipset, g.memory_type, g.memory_capacity, g.length_mm, g.recommended_power, g.uses_16pin, g.pcie_8pin_count, g.ports FROM modules m JOIN graphic_cards g ON g.module_id = m.module_id JOIN categories c ON m.category_id = c.category_id WHERE c.category_name = 'GPU' ORDER BY m.performance_score DESC, m.price ASC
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
