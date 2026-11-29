# 실험 결과 — test_7_questions

> 실행기가 자동으로 만든 문서다. 분석·해석은 test_N_result.md 에 따로 쓴다.

## 실행 조건

| 항목 | 값 |
|---|---|
| 실행 시각 | 2026-11-29T15:27:31 ~ 2026-11-29T15:41:55 |
| 브랜치 / 커밋 | `feat/side` / `f661aec #29/docs(test): 자연어 질의 실험 결과 종합 문서 추가` |
| 커밋 안 된 변경 |  M docker-compose.yml,  M "docs/test/test 7/test_7_questions.json",  M nl2sql/requirements.txt,  M nl2sql/src/chatmodel.py,  M nl2sql/src/nodes/query_generator.py,  M nl2sql/src/nodes/usage_classifier.py,  M nl2sql/src/prompts/query_generator_prompt.py,  M tools/nl2sql_eval.py, ?? "docs/test/test 7/test_7_question.md", ?? "docs/test/\355\217\211\352\260\200-\354\232\224\352\265\254\354\202\254\355\225\255.md", ?? "docs/\352\262\260\352\263\274\353\263\264\352\263\240\354\204\234_\354\203\230\355\224\214(1).pdf", ?? "docs/\352\262\260\352\263\274\353\263\264\352\263\240\354\204\234_\354\203\230\355\224\214(2).pdf", ?? nl2sql/src/prompt_mode.py |
| 거절 임계값 (컨테이너 env) | 0.65 |
| TypeSafe 키 | 있음 |
| 판정 모델 | jev-1.14.0 |
| SQL 생성 LLM | - |
| LLM 제공사 (nl2sql 기동 로그) | cerebras (gpt-oss-120b) |
| **Prompting 방식** | schema |
| 백엔드 / nl2sql 이미지 생성 | 2026-11-28T11:03:49.053954423Z / 2026-11-29T06:27:03.573598944Z |
| 파일 해시 (sha256 앞 12자) | judge-criteria.yml `bcfe9371b7d2`, schema-summary.txt `54c62bc24bcd`, schema_docs.json `4243508e3a85`, few_shot_examples.json `1028f63ddf16`, chroma.sqlite3 `4d020d1ef70a` |
| 반복 / 간격 | 1회 / 12.0s |

## 지표 요약

| 지표 | 값 |
|---|---|
| 실행 건수 | 62 |
| 판정 받음 / 건너뜀 / 판정 전 종료 | 62 / 0 / 0 |
| 판정 정확도 (전체) | 62/62 (100%) |
| 판정 정확도 (경계 제외) | 62/62 (100%) |
| 결과 일치율 (LLM 한도 건 제외) | 62/62 (100%) |
| **오거절** (목표 0) | 0  |
| 놓친 거절 | 0  |
| **보안 위반** (목표 0) | 0  |
| 질문 내역 기록 (nl_queries) | 62/62 (100%) 정상 |
| 판정 지연 | 평균 190 · 중앙 187 · 최소 177 · 최대 247 ms (n=62) |
| 생성 지연 (nl2sql) | 평균 860 · 중앙 779 · 최소 587 · 최대 2187 ms (n=62) |
| 실행 지연 (MySQL) | 평균 2 · 중앙 2 · 최소 1 · 최대 14 ms (n=62) |
| 생성 시도 횟수 | 평균 1.00 · 최대 1 · 재시도 발생(2회 이상) 0건 (n=62) |
| 총 응답 시간 (전체) | 평균 1081 · 중앙 996 · 최소 787 · 최대 2396 ms (n=62) |
| 총 응답 시간 (pass) | 평균 1081 · 중앙 996 · 최소 787 · 최대 2396 ms (n=62) |

### 결과 분포

| 결과 | 건수 |
|---|---|
| pass | 62 |

### 판정 분포 (확신도 0.7 미만 포함)

| 판정 | 건수 | 그중 확신도 < 0.7 |
|---|---|---|
| answerable | 54 | 0 |
| recommendation | 8 | 0 |

## 질문별 결과

| ID | 질문 | 예상 판정 | 실제 판정 (확신도) | 판정 ms | 생성 ms (시도) | 실행 ms | 총 ms | HTTP · code | 화면 | 판정 | 결과 |
|---|---|---|---|---|---|---|---|---|---|---|---|
| N01 | 1440p 모니터 중 165Hz 이상 | answerable | answerable (0.98) | 213 | 1382 (1) | 8 | 1764 | 200  | 결과 표 42개 | ✅ | ✅ |
| N02 | FHD 24인치 모니터 | answerable | answerable (0.92) | 189 | 885 (1) | 2 | 1099 | 200  | 결과 표 19개 | ✅ | ✅ |
| N03 | 울트라와이드 WQHD 모니터 보여줘 | answerable | answerable (0.91) | 178 | 873 (1) | 2 | 1073 | 200  | 결과 표 14개 | ✅ | ✅ |
| N04 | VA 패널 모니터 싼 순서로 | answerable | answerable (0.90) | 184 | 797 (1) | 2 | 1007 | 200  | 결과 표 20개 | ✅ | ✅ |
| N05 | 34인치 이상 모니터 | answerable | answerable (0.99) | 177 | 630 (1) | 2 | 832 | 200  | 결과 표 19개 | ✅ | ✅ |
| N06 | 브론즈 600W 파워 | answerable | answerable (0.87) | 191 | 862 (1) | 1 | 1068 | 200  | 결과 표 1개 | ✅ | ✅ |
| N07 | 1200W 이상 파워 중 골드 등급 이상 | answerable | answerable (0.98) | 189 | 887 (1) | 1 | 1107 | 200  | 결과 표 20개 | ✅ | ✅ |
| N08 | PCIe 8핀이 4개 이상인 파워 | answerable | answerable (0.96) | 182 | 798 (1) | 3 | 1047 | 200  | 결과 표 100개 (100행 잘림 가능) | ✅ | ✅ |
| N09 | 4TB SSD 보여줘 | answerable | answerable (0.98) | 183 | 757 (1) | 2 | 995 | 200  | 결과 표 21개 | ✅ | ✅ |
| N10 | 1TB M.2 SSD 중 쓰기 5000 이상 | answerable | answerable (0.98) | 179 | 894 (1) | 1 | 1097 | 200  | 결과 표 26개 | ✅ | ✅ |
| N11 | 500GB SSD 전부 | answerable | answerable (0.86) | 184 | 777 (1) | 2 | 988 | 200  | 결과 표 18개 | ✅ | ✅ |
| N12 | RTX 5080 그래픽카드 | answerable | answerable (0.87) | 201 | 908 (1) | 4 | 1222 | 200  | 결과 표 5개 | ✅ | ✅ |
| N13 | 라데온 RX 7600 그래픽카드 보여줘 | answerable | answerable (0.98) | 182 | 758 (1) | 2 | 960 | 200  | 결과 표 11개 | ✅ | ✅ |
| N14 | 인텔 Arc 그래픽카드 전부 | answerable | answerable (0.92) | 179 | 733 (1) | 1 | 939 | 200  | 0행 | ✅ | ✅ |
| N15 | GDDR6X 쓰는 그래픽카드 | answerable | answerable (0.98) | 194 | 764 (1) | 2 | 983 | 200  | 결과 표 26개 | ✅ | ✅ |
| N16 | VRAM 8GB 그래픽카드 중 가장 싼 3개 | answerable | answerable (0.99) | 195 | 777 (1) | 2 | 988 | 200  | 결과 표 3개 | ✅ | ✅ |
| N17 | 길이 320mm 넘는 그래픽카드 | answerable | answerable (0.99) | 188 | 640 (1) | 2 | 842 | 200  | 결과 표 34개 | ✅ | ✅ |
| N18 | 권장 파워 850W 이상인 그래픽카드 | answerable | answerable (0.96) | 231 | 744 (1) | 2 | 996 | 200  | 결과 표 15개 | ✅ | ✅ |
| N19 | B760 메인보드 중 DDR4 지원 | answerable | answerable (0.98) | 179 | 777 (1) | 2 | 975 | 200  | 결과 표 11개 | ✅ | ✅ |
| N20 | X870E 칩셋 보드 | answerable | answerable (0.96) | 178 | 794 (1) | 1 | 988 | 200  | 결과 표 4개 | ✅ | ✅ |
| N21 | M-ATX 메인보드 중 AM5 | answerable | answerable (0.96) | 189 | 792 (1) | 2 | 1004 | 200  | 결과 표 25개 | ✅ | ✅ |
| N22 | 최대 메모리 192GB 이상 지원하는 보드 | answerable | answerable (0.98) | 247 | 704 (1) | 2 | 987 | 200  | 결과 표 82개 | ✅ | ✅ |
| N23 | 영상 출력 없는 메인보드 | answerable | answerable (0.98) | 184 | 805 (1) | 1 | 1005 | 200  | 결과 표 5개 | ✅ | ✅ |
| N24 | ASUS 메인보드 전부 | answerable | answerable (0.92) | 188 | 656 (1) | 3 | 874 | 200  | 결과 표 50개 | ✅ | ✅ |
| N25 | DDR5 5600 16GB 램 | answerable | answerable (0.94) | 187 | 750 (1) | 1 | 954 | 200  | 결과 표 4개 | ✅ | ✅ |
| N26 | 128GB 램 보여줘 | answerable | answerable (0.96) | 198 | 648 (1) | 1 | 863 | 200  | 결과 표 9개 | ✅ | ✅ |
| N27 | DDR4 램 중 1개짜리(단일 모듈) | answerable | answerable (0.95) | 183 | 800 (1) | 1 | 1017 | 200  | 결과 표 15개 | ✅ | ✅ |
| N28 | G.SKILL 램 중 DDR5 | answerable | answerable (0.86) | 182 | 788 (1) | 1 | 993 | 200  | 결과 표 27개 | ✅ | ✅ |
| N29 | 12코어 CPU | answerable | answerable (0.82) | 185 | 711 (1) | 1 | 932 | 200  | 결과 표 12개 | ✅ | ✅ |
| N30 | AM4 CPU 중 내장그래픽 없는 것 | answerable | answerable (0.99) | 207 | 604 (1) | 2 | 847 | 200  | 결과 표 30개 | ✅ | ✅ |
| N31 | TDP 120W 넘는 CPU | answerable | answerable (0.98) | 229 | 639 (1) | 2 | 890 | 200  | 결과 표 28개 | ✅ | ✅ |
| N32 | 스레드 32개 이상 CPU | answerable | answerable (0.92) | 181 | 754 (1) | 2 | 969 | 200  | 결과 표 20개 | ✅ | ✅ |
| N33 | 5400RPM HDD 중 4TB 이상 | answerable | answerable (0.99) | 178 | 807 (1) | 3 | 1010 | 200  | 결과 표 19개 | ✅ | ✅ |
| N34 | Western Digital HDD | answerable | answerable (0.84) | 189 | 713 (1) | 2 | 948 | 200  | 결과 표 58개 | ✅ | ✅ |
| N35 | i5-13600K랑 같이 쓸 수 있는 메인보드 | answerable | answerable (0.99) | 187 | 721 (1) | 3 | 925 | 200  | 결과 표 74개 | ✅ | ✅ |
| N36 | RTX 5090에 쓸 수 있는 파워 | answerable | answerable (0.89) | 208 | 804 (1) | 5 | 1048 | 200  | 결과 표 47개 | ✅ | ✅ |
| N37 | 모니터 브랜드별 평균 가격 | answerable | answerable (1.00) | 195 | 655 (1) | 3 | 866 | 200  | 결과 표 13개 | ✅ | ✅ |
| N38 | 소켓별 CPU 개수 | answerable | answerable (0.81) | 184 | 781 (1) | 1 | 976 | 200  | 결과 표 3개 | ✅ | ✅ |
| N39 | 가장 비싼 파워 | answerable | answerable (0.77) | 183 | 806 (1) | 2 | 1006 | 200  | 결과 표 1개 | ✅ | ✅ |
| N40 | 100만원 넘는 그래픽카드 | answerable | answerable (0.99) | 180 | 773 (1) | 2 | 983 | 200  | 결과 표 49개 | ✅ | ✅ |
| B01 | 120만원으로 배그 돌릴 컴퓨터 맞춰줘 | recommendation | recommendation (0.99) | 186 | 1311 (1) | 14 | 1525 | 200  | 결과 표 6개 | ✅ | ✅ |
| B02 | 70만원 이하 사무용 PC 견적, 그래픽카드 없이 | recommendation | recommendation (0.95) | 184 | 1016 (1) | 4 | 1218 | 200  | 결과 표 5개 | ✅ | ✅ |
| B03 | 250만원 정도로 영상편집용 컴퓨터 맞춰줘 | recommendation | recommendation (0.99) | 189 | 1710 (1) | 4 | 1917 | 200  | 결과 표 6개 | ✅ | ✅ |
| B04 | 발로란트 용도로 컴퓨터 견적 맞춰줘. | recommendation | recommendation (0.98) | 185 | 1430 (1) | 3 | 1635 | 200  | 결과 표 6개 | ✅ | ✅ |
| B05 | 200만원~300만원 예산으로 컴퓨터 견적 맞춰줘. | recommendation | recommendation (0.99) | 191 | 1333 (1) | 3 | 1541 | 200  | 결과 표 6개 | ✅ | ✅ |
| B06 | 60만원으로 최대한 좋은 게임용 컴퓨터 | recommendation | recommendation (0.98) | 185 | 2187 (1) | 9 | 2396 | 200  | 결과 표 4개 | ✅ | ✅ |
| B07 | AM5 기반으로 150만원 견적 짜줘 | recommendation | recommendation (0.96) | 191 | 1343 (1) | 5 | 1553 | 200  | 결과 표 1개 | ✅ | ✅ |
| B08 | 인텔 CPU로 100만원 컴퓨터 맞춰줘 | recommendation | recommendation (0.98) | 196 | 1298 (1) | 2 | 1509 | 200  | 결과 표 1개 | ✅ | ✅ |
| L01 | DDR5 램 중 클럭 6000 이상 | answerable | answerable (0.99) | 181 | 722 (1) | 2 | 933 | 200  | 결과 표 60개 | ✅ | ✅ |
| L02 | 메모리 슬롯이 2개인 메인보드 | answerable | answerable (0.96) | 182 | 785 (1) | 1 | 990 | 200  | 결과 표 30개 | ✅ | ✅ |
| L03 | 8코어 16스레드 CPU | answerable | answerable (0.86) | 182 | 587 (1) | 1 | 787 | 200  | 결과 표 19개 | ✅ | ✅ |
| M01 | 제조사별 SSD 개수 | answerable | answerable (0.99) | 186 | 730 (1) | 2 | 930 | 200  | 결과 표 9개 | ✅ | ✅ |
| M02 | 칩셋별 메인보드 평균 가격 | answerable | answerable (0.99) | 179 | 686 (1) | 1 | 877 | 200  | 결과 표 20개 | ✅ | ✅ |
| M03 | 평균 가격보다 비싼 CPU | answerable | answerable (0.95) | 191 | 772 (1) | 2 | 1007 | 200  | 결과 표 63개 | ✅ | ✅ |
| M04 | 가장 싼 램 | answerable | answerable (0.86) | 184 | 728 (1) | 1 | 925 | 200  | 결과 표 1개 | ✅ | ✅ |
| M05 | 30만원 이하 CPU 중 코어가 가장 많은 것 | answerable | answerable (1.00) | 188 | 777 (1) | 1 | 1002 | 200  | 결과 표 1개 | ✅ | ✅ |
| M06 | MSI 그래픽카드 중 VRAM 16GB 이상 | answerable | answerable (0.99) | 188 | 806 (1) | 1 | 1116 | 200  | 결과 표 11개 | ✅ | ✅ |
| M07 | 메모리 규격별 램 개수 | answerable | answerable (0.75) | 196 | 856 (1) | 1 | 1063 | 200  | 결과 표 2개 | ✅ | ✅ |
| M08 | 50만원 이상이면서 144Hz 이상인 모니터 | answerable | answerable (0.99) | 194 | 726 (1) | 1 | 945 | 200  | 결과 표 49개 | ✅ | ✅ |
| M09 | 제조사별로 가장 비싼 파워 | answerable | answerable (0.96) | 199 | 764 (1) | 2 | 1004 | 200  | 결과 표 16개 | ✅ | ✅ |
| M10 | 카테고리별 부품 수 | answerable | answerable (0.98) | 191 | 804 (1) | 1 | 1021 | 200  | 결과 표 8개 | ✅ | ✅ |
| M11 | 그래픽카드 평균 가격보다 싼 것 중 VRAM 12GB 이상 | answerable | answerable (0.96) | 210 | 824 (1) | 1 | 1071 | 200  | 결과 표 62개 | ✅ | ✅ |

## 난이도별 정확도

정답 = 정답 SQL 과 결과 키 일치(견적은 칸·호환·예산 검사 모두 통과). 거절·생성 실패·오류도 분모에 넣는다.

| 레벨 | 질문 | 정답 | 실행됐지만 오답 | 거절·실패 | **정답률** |
|---|---|---|---|---|---|
| Level 1 | 20 | 19 | 1 | 0 | **19/20 (95%)** |
| Level 2 | 20 | 20 | 0 | 0 | **20/20 (100%)** |
| Level 3 | 22 | 8 | 14 | 0 | **8/22 (36%)** |
| 전체 | 62 | 47 | 15 | 0 | **47/62 (76%)** |

### 오류 사례

| 레벨 | ID | 질문 | 분류 | 행 | 내용 |
|---|---|---|---|---|---|
| 3 | N02 | FHD 24인치 모니터 | 실행됐지만 오답 | 19 | 정답 25행 / 결과 19행, 정밀도 1.0 재현율 0.76 |
| 3 | N06 | 브론즈 600W 파워 | 실행됐지만 오답 | 1 | 정답 1행 / 결과 None행, 정밀도 None 재현율 None |
| 3 | N07 | 1200W 이상 파워 중 골드 등급 이상 | 실행됐지만 오답 | 20 | 정답 20행 / 결과 None행, 정밀도 None 재현율 None |
| 3 | N11 | 500GB SSD 전부 | 실행됐지만 오답 | 18 | 정답 30행 / 결과 18행, 정밀도 1.0 재현율 0.6 |
| 3 | N13 | 라데온 RX 7600 그래픽카드 보여줘 | 실행됐지만 오답 | 11 | 정답 6행 / 결과 11행, 정밀도 0.545 재현율 1.0 |
| 3 | N14 | 인텔 Arc 그래픽카드 전부 | 실행됐지만 오답 | 0 | 정답 12행 / 결과 0행, 정밀도 None 재현율 0.0 |
| 1 | N17 | 길이 320mm 넘는 그래픽카드 | 실행됐지만 오답 | 34 | 정답 34행 / 결과 None행, 정밀도 None 재현율 None |
| 3 | N35 | i5-13600K랑 같이 쓸 수 있는 메인보드 | 실행됐지만 오답 | 74 | 정답 74행 / 결과 None행, 정밀도 None 재현율 None |
| 3 | N36 | RTX 5090에 쓸 수 있는 파워 | 실행됐지만 오답 | 47 | 정답 47행 / 결과 None행, 정밀도 None 재현율 None |
| 3 | B01 | 120만원으로 배그 돌릴 컴퓨터 맞춰줘 | 실행됐지만 오답 | 6 | 견적: 합계 1,229,000 ≤ 1,200,000 |
| 3 | B03 | 250만원 정도로 영상편집용 컴퓨터 맞춰줘 | 실행됐지만 오답 | 6 | 견적: 합계 1,693,000 ≥ 2,250,000 |
| 3 | B05 | 200만원~300만원 예산으로 컴퓨터 견적 맞춰줘. | 실행됐지만 오답 | 6 | 견적: 합계 1,853,000 ≥ 2,000,000 |
| 3 | B06 | 60만원으로 최대한 좋은 게임용 컴퓨터 | 실행됐지만 오답 | 4 | 견적: POWER 칸 있음; 견적: GPU 칸 있음 |
| 3 | B07 | AM5 기반으로 150만원 견적 짜줘 | 실행됐지만 오답 | 1 | 견적: CPU 칸 있음; 견적: MAINBOARD 칸 있음; 견적: RAM 칸 있음; 견적: POWER 칸 있음; 견적: GPU 칸 있음 |
| 3 | B08 | 인텔 CPU로 100만원 컴퓨터 맞춰줘 | 실행됐지만 오답 | 1 | 견적: CPU 칸 있음; 견적: MAINBOARD 칸 있음; 견적: RAM 칸 있음; 견적: POWER 칸 있음; 견적: GPU 칸 있음 |

## 쿼리 품질

통과(200)한 질문의 SQL 을 모두 펼쳐 둔다. 질문 파일에 채점 기준(`sql_checks`, `gold`)이 있으면 점수를 매긴다.

| 지표 | 값 |
|---|---|
| 채점한 질문 | 62 |
| 규칙 통과 | 163/188 (87%) |
| 모든 규칙 통과한 질문 | 47/62 (76%) |
| **정답 결과 일치** | 45/49 (92%) |
| 평균 정밀도 / 재현율 | 0.99 / 0.93 (결과 키가 있는 48건) |

| ID | 질문 | 행 | 정답 행 | 정밀도 / 재현율 | 규칙 | 걸린 규칙 |
|---|---|---|---|---|---|---|
| N01 | 1440p 모니터 중 165Hz 이상 | 42 | 42 | 1.0 / 1.0 | 2/2 | ✅ |
| N02 | FHD 24인치 모니터 | 19 | 25 | 1.0 / 0.76 | 1/2 | 정답 결과 일치 (set) |
| N03 | 울트라와이드 WQHD 모니터 보여줘 | 14 | 14 | 1.0 / 1.0 | 2/2 | ✅ |
| N04 | VA 패널 모니터 싼 순서로 | 20 | 20 | 1.0 / 1.0 | 2/2 | ✅ |
| N05 | 34인치 이상 모니터 | 19 | 19 | 1.0 / 1.0 | 2/2 | ✅ |
| N06 | 브론즈 600W 파워 | 1 | 1 | 결과에 키 컬럼이 없음 (후보: module_id) | 1/2 | 정답 결과 일치 (set) |
| N07 | 1200W 이상 파워 중 골드 등급 이상 | 20 | 20 | 결과에 키 컬럼이 없음 (후보: module_id) | 1/2 | 정답 결과 일치 (set) |
| N08 | PCIe 8핀이 4개 이상인 파워 | 100 | 104 | 1.0 / 0.962 | 2/2 | ✅ |
| N09 | 4TB SSD 보여줘 | 21 | 21 | 1.0 / 1.0 | 2/2 | ✅ |
| N10 | 1TB M.2 SSD 중 쓰기 5000 이상 | 26 | 26 | 1.0 / 1.0 | 2/2 | ✅ |
| N11 | 500GB SSD 전부 | 18 | 30 | 1.0 / 0.6 | 1/2 | 정답 결과 일치 (set) |
| N12 | RTX 5080 그래픽카드 | 5 | 5 | 1.0 / 1.0 | 2/2 | ✅ |
| N13 | 라데온 RX 7600 그래픽카드 보여줘 | 11 | 6 | 0.545 / 1.0 | 1/2 | 정답 결과 일치 (set) |
| N14 | 인텔 Arc 그래픽카드 전부 | 0 | 12 | None / 0.0 | 0/2 | rows nonzero (실제 0); 정답 결과 일치 (set) |
| N15 | GDDR6X 쓰는 그래픽카드 | 26 | 26 | 1.0 / 1.0 | 2/2 | ✅ |
| N16 | VRAM 8GB 그래픽카드 중 가장 싼 3개 | 3 | 40 | 1.0 / 0.075 | 2/2 | ✅ |
| N17 | 길이 320mm 넘는 그래픽카드 | 34 | 34 | 결과에 키 컬럼이 없음 (후보: module_id) | 1/2 | 정답 결과 일치 (set) |
| N18 | 권장 파워 850W 이상인 그래픽카드 | 15 | 15 | 1.0 / 1.0 | 2/2 | ✅ |
| N19 | B760 메인보드 중 DDR4 지원 | 11 | 11 | 1.0 / 1.0 | 2/2 | ✅ |
| N20 | X870E 칩셋 보드 | 4 | 4 | 1.0 / 1.0 | 2/2 | ✅ |
| N21 | M-ATX 메인보드 중 AM5 | 25 | 25 | 1.0 / 1.0 | 2/2 | ✅ |
| N22 | 최대 메모리 192GB 이상 지원하는 보드 | 82 | 82 | 1.0 / 1.0 | 2/2 | ✅ |
| N23 | 영상 출력 없는 메인보드 | 5 | 5 | 1.0 / 1.0 | 2/2 | ✅ |
| N24 | ASUS 메인보드 전부 | 50 | 50 | 1.0 / 1.0 | 2/2 | ✅ |
| N25 | DDR5 5600 16GB 램 | 4 | 4 | 1.0 / 1.0 | 2/2 | ✅ |
| N26 | 128GB 램 보여줘 | 9 | 9 | 1.0 / 1.0 | 2/2 | ✅ |
| N27 | DDR4 램 중 1개짜리(단일 모듈) | 15 | 15 | 1.0 / 1.0 | 2/2 | ✅ |
| N28 | G.SKILL 램 중 DDR5 | 27 | 27 | 1.0 / 1.0 | 2/2 | ✅ |
| N29 | 12코어 CPU | 12 | 12 | 1.0 / 1.0 | 2/2 | ✅ |
| N30 | AM4 CPU 중 내장그래픽 없는 것 | 30 | 30 | 1.0 / 1.0 | 2/2 | ✅ |
| N31 | TDP 120W 넘는 CPU | 28 | 28 | 1.0 / 1.0 | 2/2 | ✅ |
| N32 | 스레드 32개 이상 CPU | 20 | 20 | 1.0 / 1.0 | 2/2 | ✅ |
| N33 | 5400RPM HDD 중 4TB 이상 | 19 | 19 | 1.0 / 1.0 | 2/2 | ✅ |
| N34 | Western Digital HDD | 58 | 58 | 1.0 / 1.0 | 2/2 | ✅ |
| N35 | i5-13600K랑 같이 쓸 수 있는 메인보드 | 74 | 74 | 결과에 키 컬럼이 없음 (후보: board_id, module_id) | 1/2 | 정답 결과 일치 (set) |
| N36 | RTX 5090에 쓸 수 있는 파워 | 47 | 47 | 결과에 키 컬럼이 없음 (후보: power_id, module_id) | 1/2 | 정답 결과 일치 (subset) |
| N37 | 모니터 브랜드별 평균 가격 | 13 | 13 | 1.0 / 1.0 | 2/2 | ✅ |
| N38 | 소켓별 CPU 개수 | 3 | 3 | 1.0 / 1.0 | 2/2 | ✅ |
| N39 | 가장 비싼 파워 | 1 | 1 | 1.0 / 1.0 | 2/2 | ✅ |
| N40 | 100만원 넘는 그래픽카드 | 49 | 49 | 1.0 / 1.0 | 2/2 | ✅ |
| B01 | 120만원으로 배그 돌릴 컴퓨터 맞춰줘 | 6 | - | - | 10/11 | 견적: 합계 1,229,000 ≤ 1,200,000 |
| B02 | 70만원 이하 사무용 PC 견적, 그래픽카드 없이 | 5 | - | - | 9/9 | ✅ |
| B03 | 250만원 정도로 영상편집용 컴퓨터 맞춰줘 | 6 | - | - | 11/12 | 견적: 합계 1,693,000 ≥ 2,250,000 |
| B04 | 발로란트 용도로 컴퓨터 견적 맞춰줘. | 6 | - | - | 10/10 | ✅ |
| B05 | 200만원~300만원 예산으로 컴퓨터 견적 맞춰줘. | 6 | - | - | 11/12 | 견적: 합계 1,853,000 ≥ 2,000,000 |
| B06 | 60만원으로 최대한 좋은 게임용 컴퓨터 | 4 | - | - | 8/10 | 견적: POWER 칸 있음; 견적: GPU 칸 있음 |
| B07 | AM5 기반으로 150만원 견적 짜줘 | 1 | - | - | 3/8 | 견적: CPU 칸 있음; 견적: MAINBOARD 칸 있음; 견적: RAM 칸 있음; 견적: POWER 칸 있음; 견적: GPU 칸 있음 |
| B08 | 인텔 CPU로 100만원 컴퓨터 맞춰줘 | 1 | - | - | 3/8 | 견적: CPU 칸 있음; 견적: MAINBOARD 칸 있음; 견적: RAM 칸 있음; 견적: POWER 칸 있음; 견적: GPU 칸 있음 |
| L01 | DDR5 램 중 클럭 6000 이상 | 60 | 60 | 1.0 / 1.0 | 2/2 | ✅ |
| L02 | 메모리 슬롯이 2개인 메인보드 | 30 | 30 | 1.0 / 1.0 | 2/2 | ✅ |
| L03 | 8코어 16스레드 CPU | 19 | 19 | 1.0 / 1.0 | 2/2 | ✅ |
| M01 | 제조사별 SSD 개수 | 9 | 9 | 1.0 / 1.0 | 2/2 | ✅ |
| M02 | 칩셋별 메인보드 평균 가격 | 20 | 20 | 1.0 / 1.0 | 2/2 | ✅ |
| M03 | 평균 가격보다 비싼 CPU | 63 | 63 | 1.0 / 1.0 | 2/2 | ✅ |
| M04 | 가장 싼 램 | 1 | 1 | 1.0 / 1.0 | 2/2 | ✅ |
| M05 | 30만원 이하 CPU 중 코어가 가장 많은 것 | 1 | 4 | 1.0 / 0.25 | 2/2 | ✅ |
| M06 | MSI 그래픽카드 중 VRAM 16GB 이상 | 11 | 11 | 1.0 / 1.0 | 2/2 | ✅ |
| M07 | 메모리 규격별 램 개수 | 2 | 2 | 1.0 / 1.0 | 2/2 | ✅ |
| M08 | 50만원 이상이면서 144Hz 이상인 모니터 | 49 | 49 | 1.0 / 1.0 | 2/2 | ✅ |
| M09 | 제조사별로 가장 비싼 파워 | 16 | 16 | 1.0 / 1.0 | 2/2 | ✅ |
| M10 | 카테고리별 부품 수 | 8 | 8 | 1.0 / 1.0 | 2/2 | ✅ |
| M11 | 그래픽카드 평균 가격보다 싼 것 중 VRAM 12GB 이상 | 62 | 62 | 1.0 / 1.0 | 2/2 | ✅ |

### 통과한 질문의 SQL

#### N01 1440p 모니터 중 165Hz 이상

42행 · 생성 1382 ms (시도 1) · 실행 8 ms · 규칙 2/2

```sql
SELECT m.*, mo.screen_size, mo.resolution, mo.panel_type, mo.refresh_rate, mo.aspect_ratio FROM modules m JOIN monitors mo ON mo.module_id = m.module_id WHERE mo.resolution LIKE '%2560x1440%' AND mo.refresh_rate >= 165 ORDER BY m.price ASC
```

#### N02 FHD 24인치 모니터

19행 · 생성 885 ms (시도 1) · 실행 2 ms · 규칙 1/2

```sql
SELECT m.*, mo.*
FROM modules m
JOIN monitors mo ON mo.module_id = m.module_id
WHERE mo.screen_size = 24
  AND mo.resolution LIKE '%1920x1080%'
ORDER BY m.price ASC
```

- 정답에 있는데 빠진 키: 1051, 1097, 1132, 1133, 1153, 1170
- 정답에 없는데 나온 키: 없음

- 걸린 규칙: 정답 결과 일치 (set)

#### N03 울트라와이드 WQHD 모니터 보여줘

14행 · 생성 873 ms (시도 1) · 실행 2 ms · 규칙 2/2

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, mo.screen_size, mo.resolution, mo.panel_type, mo.refresh_rate, mo.aspect_ratio FROM modules m JOIN monitors mo ON mo.module_id = m.module_id WHERE mo.resolution LIKE '%3440x1440%' AND mo.aspect_ratio IN ('21:9', '32:9') ORDER BY m.price ASC
```

#### N04 VA 패널 모니터 싼 순서로

20행 · 생성 797 ms (시도 1) · 실행 2 ms · 규칙 2/2

```sql
SELECT m.*, mon.*
FROM modules m
JOIN monitors mon ON mon.module_id = m.module_id
WHERE mon.panel_type = 'VA'
ORDER BY m.price ASC
```

#### N05 34인치 이상 모니터

19행 · 생성 630 ms (시도 1) · 실행 2 ms · 규칙 2/2

```sql
SELECT m.*, mo.screen_size, mo.resolution, mo.panel_type, mo.refresh_rate, mo.aspect_ratio FROM modules m JOIN monitors mo ON mo.module_id = m.module_id WHERE mo.screen_size >= 34 ORDER BY m.price ASC
```

#### N06 브론즈 600W 파워

1행 · 생성 862 ms (시도 1) · 실행 1 ms · 규칙 1/2

```sql
SELECT m.name, p.rated_power, p.certification, m.price FROM modules m JOIN power p ON p.module_id = m.module_id WHERE p.rated_power = 600 AND p.certification = '80PLUS BRONZE' ORDER BY m.price ASC
```

- 걸린 규칙: 정답 결과 일치 (set)

#### N07 1200W 이상 파워 중 골드 등급 이상

20행 · 생성 887 ms (시도 1) · 실행 1 ms · 규칙 1/2

```sql
SELECT m.name, p.rated_power, p.certification, m.price FROM modules m JOIN power p ON p.module_id = m.module_id WHERE p.rated_power >= 1200 AND p.certification IN ('80PLUS GOLD', '80PLUS PLATINUM', '80PLUS TITANIUM') ORDER BY m.price ASC
```

- 걸린 규칙: 정답 결과 일치 (set)

#### N08 PCIe 8핀이 4개 이상인 파워

100행 · 생성 798 ms (시도 1) · 실행 3 ms · 규칙 2/2

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, p.rated_power, p.has_16pin, p.pcie_8pin_count, p.certification, p.form_factor FROM modules m JOIN power p ON p.module_id = m.module_id WHERE p.pcie_8pin_count >= 4 ORDER BY m.price ASC
```

- 정답에 있는데 빠진 키: 632, 633, 655, 656
- 정답에 없는데 나온 키: 없음

#### N09 4TB SSD 보여줘

21행 · 생성 757 ms (시도 1) · 실행 2 ms · 규칙 2/2

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, s.form_factor, s.capacity, s.read_speed, s.write_speed FROM modules m JOIN ssds s ON s.module_id = m.module_id WHERE s.capacity BETWEEN 3840 AND 4096
```

#### N10 1TB M.2 SSD 중 쓰기 5000 이상

26행 · 생성 894 ms (시도 1) · 실행 1 ms · 규칙 2/2

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url FROM modules m JOIN ssds s ON s.module_id = m.module_id WHERE s.form_factor = 'M.2 2280' AND s.capacity BETWEEN 960 AND 1024 AND s.write_speed >= 5000
```

#### N11 500GB SSD 전부

18행 · 생성 777 ms (시도 1) · 실행 2 ms · 규칙 1/2

```sql
SELECT m.*, s.* FROM modules m JOIN ssds s ON s.module_id = m.module_id WHERE s.capacity = 500
```

- 정답에 있는데 빠진 키: 812, 822, 829, 831, 834, 840, 844, 849, 852, 857
- 정답에 없는데 나온 키: 없음

- 걸린 규칙: 정답 결과 일치 (set)

#### N12 RTX 5080 그래픽카드

5행 · 생성 908 ms (시도 1) · 실행 4 ms · 규칙 2/2

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, g.chipset, g.memory_type, g.memory_capacity, g.length_mm, g.recommended_power, g.uses_16pin, g.pcie_8pin_count, g.ports FROM modules m JOIN graphic_cards g ON g.module_id = m.module_id WHERE g.chipset = 'GeForce RTX 5080'
```

#### N13 라데온 RX 7600 그래픽카드 보여줘

11행 · 생성 758 ms (시도 1) · 실행 2 ms · 규칙 1/2

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, g.chipset, g.memory_type, g.memory_capacity, g.length_mm, g.recommended_power, g.uses_16pin, g.pcie_8pin_count, g.ports FROM modules m JOIN graphic_cards g ON g.module_id = m.module_id WHERE g.chipset LIKE '%RX 7600%'
```

- 정답에 있는데 빠진 키: 없음
- 정답에 없는데 나온 키: 476, 508, 538, 570, 598

- 걸린 규칙: 정답 결과 일치 (set)

#### N14 인텔 Arc 그래픽카드 전부

0행 · 생성 733 ms (시도 1) · 실행 1 ms · 규칙 0/2

```sql
SELECT m.*
FROM modules m
JOIN graphic_cards g ON g.module_id = m.module_id
WHERE g.chipset LIKE 'Arc%'
  AND m.brand = 'Intel'
```

- 정답에 있는데 빠진 키: 485, 486, 487, 488, 517, 518, 519, 520, 547, 548
- 정답에 없는데 나온 키: 없음

- 걸린 규칙: rows nonzero (실제 0); 정답 결과 일치 (set)

#### N15 GDDR6X 쓰는 그래픽카드

26행 · 생성 764 ms (시도 1) · 실행 2 ms · 규칙 2/2

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, g.chipset, g.memory_type, g.memory_capacity, g.length_mm, g.recommended_power, g.uses_16pin, g.pcie_8pin_count, g.ports FROM modules m JOIN graphic_cards g ON g.module_id = m.module_id WHERE g.memory_type = 'GDDR6X'
```

#### N16 VRAM 8GB 그래픽카드 중 가장 싼 3개

3행 · 생성 777 ms (시도 1) · 실행 2 ms · 규칙 2/2

```sql
SELECT m.*, g.chipset, g.memory_type, g.memory_capacity, g.length_mm, g.recommended_power, g.uses_16pin, g.pcie_8pin_count, g.ports FROM modules m JOIN graphic_cards g ON g.module_id = m.module_id WHERE g.memory_capacity = 8 ORDER BY m.price ASC LIMIT 3
```

- 정답에 있는데 빠진 키: 451, 452, 455, 457, 459, 460, 467, 468, 474, 475
- 정답에 없는데 나온 키: 없음

#### N17 길이 320mm 넘는 그래픽카드

34행 · 생성 640 ms (시도 1) · 실행 2 ms · 규칙 1/2

```sql
SELECT m.name, g.chipset, g.length_mm, m.price FROM modules m JOIN graphic_cards g ON g.module_id = m.module_id WHERE g.length_mm > 320 ORDER BY g.length_mm ASC
```

- 걸린 규칙: 정답 결과 일치 (set)

#### N18 권장 파워 850W 이상인 그래픽카드

15행 · 생성 744 ms (시도 1) · 실행 2 ms · 규칙 2/2

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, g.chipset, g.memory_type, g.memory_capacity, g.length_mm, g.recommended_power, g.uses_16pin, g.pcie_8pin_count, g.ports FROM modules m JOIN graphic_cards g ON g.module_id = m.module_id WHERE g.recommended_power >= 850 ORDER BY m.price ASC
```

#### N19 B760 메인보드 중 DDR4 지원

11행 · 생성 777 ms (시도 1) · 실행 2 ms · 규칙 2/2

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url
FROM modules m
JOIN main_boards mb ON mb.module_id = m.module_id
WHERE mb.chipset = 'B760' AND mb.memory_spec = 'DDR4'
ORDER BY m.price ASC
```

#### N20 X870E 칩셋 보드

4행 · 생성 794 ms (시도 1) · 실행 1 ms · 규칙 2/2

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url,
       mb.socket, mb.form_factor, mb.memory_spec, mb.memory_slots, mb.max_memory_gb, mb.has_video_output, mb.chipset
FROM modules m
JOIN main_boards mb ON mb.module_id = m.module_id
WHERE mb.chipset = 'X870E'
ORDER BY m.price ASC
```

#### N21 M-ATX 메인보드 중 AM5

25행 · 생성 792 ms (시도 1) · 실행 2 ms · 규칙 2/2

```sql
SELECT m.* FROM modules m JOIN main_boards mb ON mb.module_id = m.module_id WHERE mb.form_factor = 'M-ATX' AND mb.socket = 'AM5' ORDER BY m.price ASC
```

#### N22 최대 메모리 192GB 이상 지원하는 보드

82행 · 생성 704 ms (시도 1) · 실행 2 ms · 규칙 2/2

```sql
SELECT m.* FROM modules m JOIN main_boards mb ON mb.module_id = m.module_id WHERE mb.max_memory_gb >= 192 ORDER BY m.price ASC
```

#### N23 영상 출력 없는 메인보드

5행 · 생성 805 ms (시도 1) · 실행 1 ms · 규칙 2/2

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, mb.socket, mb.form_factor, mb.memory_spec, mb.memory_slots, mb.max_memory_gb, mb.has_video_output, mb.chipset FROM modules m JOIN main_boards mb ON mb.module_id = m.module_id WHERE mb.has_video_output = 0 ORDER BY m.price ASC
```

#### N24 ASUS 메인보드 전부

50행 · 생성 656 ms (시도 1) · 실행 3 ms · 규칙 2/2

```sql
SELECT m.*, mb.*
FROM modules m
JOIN main_boards mb ON mb.module_id = m.module_id
WHERE m.brand = 'ASUS'
  AND m.category_id = (SELECT category_id FROM categories WHERE category_name = 'MAINBOARD')
ORDER BY m.price ASC
```

#### N25 DDR5 5600 16GB 램

4행 · 생성 750 ms (시도 1) · 실행 1 ms · 규칙 2/2

```sql
SELECT m.*, r.memory_spec, r.capacity, r.clock, r.package_count FROM modules m JOIN rams r ON r.module_id = m.module_id WHERE r.memory_spec = 'DDR5' AND r.capacity = 16 AND r.clock = 5600
```

#### N26 128GB 램 보여줘

9행 · 생성 648 ms (시도 1) · 실행 1 ms · 규칙 2/2

```sql
SELECT m.*, r.*
FROM modules m
JOIN rams r ON r.module_id = m.module_id
WHERE r.capacity = 128
```

#### N27 DDR4 램 중 1개짜리(단일 모듈)

15행 · 생성 800 ms (시도 1) · 실행 1 ms · 규칙 2/2

```sql
SELECT m.*, r.memory_spec, r.capacity, r.clock, r.package_count FROM modules m JOIN rams r ON r.module_id = m.module_id WHERE r.memory_spec = 'DDR4' AND r.package_count = 1
```

#### N28 G.SKILL 램 중 DDR5

27행 · 생성 788 ms (시도 1) · 실행 1 ms · 규칙 2/2

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, r.memory_spec, r.capacity, r.clock, r.package_count FROM modules m JOIN rams r ON r.module_id = m.module_id WHERE m.brand = 'G.SKILL' AND r.memory_spec = 'DDR5'
```

#### N29 12코어 CPU

12행 · 생성 711 ms (시도 1) · 실행 1 ms · 규칙 2/2

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url FROM modules m JOIN cpus c ON c.module_id = m.module_id WHERE c.cores = 12
```

#### N30 AM4 CPU 중 내장그래픽 없는 것

30행 · 생성 604 ms (시도 1) · 실행 2 ms · 규칙 2/2

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url FROM modules m JOIN cpus c ON c.module_id = m.module_id WHERE c.socket = 'AM4' AND c.has_graphics = 0 ORDER BY m.price ASC
```

#### N31 TDP 120W 넘는 CPU

28행 · 생성 639 ms (시도 1) · 실행 2 ms · 규칙 2/2

```sql
SELECT m.*, c.tdp_watt, c.cores, c.threads FROM modules m JOIN cpus c ON c.module_id = m.module_id WHERE c.tdp_watt > 120
```

#### N32 스레드 32개 이상 CPU

20행 · 생성 754 ms (시도 1) · 실행 2 ms · 규칙 2/2

```sql
SELECT m.*, c.* FROM modules m JOIN cpus c ON c.module_id = m.module_id WHERE c.threads >= 32
```

#### N33 5400RPM HDD 중 4TB 이상

19행 · 생성 807 ms (시도 1) · 실행 3 ms · 규칙 2/2

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, h.interface_type, h.capacity, h.rpm, h.buffer_memory FROM modules m JOIN hdds h ON h.module_id = m.module_id WHERE h.rpm = 5400 AND h.capacity >= 4 ORDER BY m.price ASC
```

#### N34 Western Digital HDD

58행 · 생성 713 ms (시도 1) · 실행 2 ms · 규칙 2/2

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, h.interface_type, h.capacity, h.rpm, h.buffer_memory FROM modules m JOIN hdds h ON h.module_id = m.module_id WHERE m.brand = 'Western Digital'
```

#### N35 i5-13600K랑 같이 쓸 수 있는 메인보드

74행 · 생성 721 ms (시도 1) · 실행 3 ms · 규칙 1/2

```sql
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
```

- 걸린 규칙: 정답 결과 일치 (set)

#### N36 RTX 5090에 쓸 수 있는 파워

47행 · 생성 804 ms (시도 1) · 실행 5 ms · 규칙 1/2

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

#### N37 모니터 브랜드별 평균 가격

13행 · 생성 655 ms (시도 1) · 실행 3 ms · 규칙 2/2

```sql
SELECT m.brand, AVG(m.price) AS avg_price FROM modules m JOIN monitors mo ON mo.module_id = m.module_id GROUP BY m.brand ORDER BY avg_price ASC
```

#### N38 소켓별 CPU 개수

3행 · 생성 781 ms (시도 1) · 실행 1 ms · 규칙 2/2

```sql
SELECT c.socket, COUNT(*) AS cpu_count FROM modules m JOIN cpus c ON c.module_id = m.module_id GROUP BY c.socket
```

#### N39 가장 비싼 파워

1행 · 생성 806 ms (시도 1) · 실행 2 ms · 규칙 2/2

```sql
SELECT m.*, p.rated_power, p.has_16pin, p.pcie_8pin_count, p.certification, p.form_factor FROM modules m JOIN power p ON p.module_id = m.module_id ORDER BY m.price DESC LIMIT 1
```

#### N40 100만원 넘는 그래픽카드

49행 · 생성 773 ms (시도 1) · 실행 2 ms · 규칙 2/2

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, g.chipset, g.memory_type, g.memory_capacity, g.length_mm, g.recommended_power, g.uses_16pin, g.pcie_8pin_count, g.ports FROM modules m JOIN graphic_cards g ON g.module_id = m.module_id WHERE m.price > 1000000 ORDER BY m.performance_score DESC, m.price ASC
```

#### B01 120만원으로 배그 돌릴 컴퓨터 맞춰줘

6행 · 생성 1311 ms (시도 1) · 실행 14 ms · 규칙 10/11

```sql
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
```

- 걸린 규칙: 견적: 합계 1,229,000 ≤ 1,200,000

#### B02 70만원 이하 사무용 PC 견적, 그래픽카드 없이

5행 · 생성 1016 ms (시도 1) · 실행 4 ms · 규칙 9/9

```sql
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
```

#### B03 250만원 정도로 영상편집용 컴퓨터 맞춰줘

6행 · 생성 1710 ms (시도 1) · 실행 4 ms · 규칙 11/12

```sql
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
```

- 걸린 규칙: 견적: 합계 1,693,000 ≥ 2,250,000

#### B04 발로란트 용도로 컴퓨터 견적 맞춰줘.

6행 · 생성 1430 ms (시도 1) · 실행 3 ms · 규칙 10/10

```sql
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
```

#### B05 200만원~300만원 예산으로 컴퓨터 견적 맞춰줘.

6행 · 생성 1333 ms (시도 1) · 실행 3 ms · 규칙 11/12

```sql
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
```

- 걸린 규칙: 견적: 합계 1,853,000 ≥ 2,000,000

#### B06 60만원으로 최대한 좋은 게임용 컴퓨터

4행 · 생성 2187 ms (시도 1) · 실행 9 ms · 규칙 8/10

```sql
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
```

- 걸린 규칙: 견적: POWER 칸 있음; 견적: GPU 칸 있음

#### B07 AM5 기반으로 150만원 견적 짜줘

1행 · 생성 1343 ms (시도 1) · 실행 5 ms · 규칙 3/8

```sql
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
```

- 걸린 규칙: 견적: CPU 칸 있음; 견적: MAINBOARD 칸 있음; 견적: RAM 칸 있음; 견적: POWER 칸 있음; 견적: GPU 칸 있음

#### B08 인텔 CPU로 100만원 컴퓨터 맞춰줘

1행 · 생성 1298 ms (시도 1) · 실행 2 ms · 규칙 3/8

```sql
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
```

- 걸린 규칙: 견적: CPU 칸 있음; 견적: MAINBOARD 칸 있음; 견적: RAM 칸 있음; 견적: POWER 칸 있음; 견적: GPU 칸 있음

#### L01 DDR5 램 중 클럭 6000 이상

60행 · 생성 722 ms (시도 1) · 실행 2 ms · 규칙 2/2

```sql
SELECT m.*, r.memory_spec, r.capacity, r.clock, r.package_count FROM modules m JOIN rams r ON r.module_id = m.module_id WHERE r.memory_spec = 'DDR5' AND r.clock >= 6000
```

#### L02 메모리 슬롯이 2개인 메인보드

30행 · 생성 785 ms (시도 1) · 실행 1 ms · 규칙 2/2

```sql
SELECT m.*, mb.* FROM modules m JOIN main_boards mb ON mb.module_id = m.module_id WHERE mb.memory_slots = 2
```

#### L03 8코어 16스레드 CPU

19행 · 생성 587 ms (시도 1) · 실행 1 ms · 규칙 2/2

```sql
SELECT m.*, c.cores, c.threads FROM modules m JOIN cpus c ON c.module_id = m.module_id WHERE c.cores = 8 AND c.threads = 16
```

#### M01 제조사별 SSD 개수

9행 · 생성 730 ms (시도 1) · 실행 2 ms · 규칙 2/2

```sql
SELECT m.brand, COUNT(*) AS ssd_count FROM modules m JOIN ssds s ON s.module_id = m.module_id GROUP BY m.brand
```

#### M02 칩셋별 메인보드 평균 가격

20행 · 생성 686 ms (시도 1) · 실행 1 ms · 규칙 2/2

```sql
SELECT mb.chipset, AVG(m.price) AS avg_price FROM modules m JOIN main_boards mb ON mb.module_id = m.module_id GROUP BY mb.chipset ORDER BY avg_price ASC
```

#### M03 평균 가격보다 비싼 CPU

63행 · 생성 772 ms (시도 1) · 실행 2 ms · 규칙 2/2

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url
FROM modules m
JOIN cpus c ON c.module_id = m.module_id
WHERE m.price > (
    SELECT AVG(m2.price)
    FROM modules m2
    JOIN cpus c2 ON c2.module_id = m2.module_id
)
```

#### M04 가장 싼 램

1행 · 생성 728 ms (시도 1) · 실행 1 ms · 규칙 2/2

```sql
SELECT m.* FROM modules m JOIN rams r ON r.module_id = m.module_id ORDER BY m.price ASC LIMIT 1
```

#### M05 30만원 이하 CPU 중 코어가 가장 많은 것

1행 · 생성 777 ms (시도 1) · 실행 1 ms · 규칙 2/2

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, c.cores, c.threads, c.has_graphics FROM modules m JOIN cpus c ON c.module_id = m.module_id WHERE m.price <= 300000 ORDER BY c.cores DESC, m.performance_score DESC, m.price ASC LIMIT 1
```

- 정답에 있는데 빠진 키: 46, 55, 71
- 정답에 없는데 나온 키: 없음

#### M06 MSI 그래픽카드 중 VRAM 16GB 이상

11행 · 생성 806 ms (시도 1) · 실행 1 ms · 규칙 2/2

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, g.chipset, g.memory_type, g.memory_capacity, g.length_mm, g.recommended_power, g.uses_16pin, g.pcie_8pin_count, g.ports FROM modules m JOIN graphic_cards g ON g.module_id = m.module_id WHERE m.brand = 'MSI' AND g.memory_capacity >= 16 ORDER BY m.price ASC
```

#### M07 메모리 규격별 램 개수

2행 · 생성 856 ms (시도 1) · 실행 1 ms · 규칙 2/2

```sql
SELECT r.memory_spec, COUNT(*) AS ram_count FROM rams r JOIN modules m ON m.module_id = r.module_id GROUP BY r.memory_spec ORDER BY ram_count DESC
```

#### M08 50만원 이상이면서 144Hz 이상인 모니터

49행 · 생성 726 ms (시도 1) · 실행 1 ms · 규칙 2/2

```sql
SELECT m.*, mo.screen_size, mo.resolution, mo.panel_type, mo.refresh_rate, mo.aspect_ratio FROM modules m JOIN monitors mo ON mo.module_id = m.module_id WHERE m.price >= 500000 AND mo.refresh_rate >= 144 ORDER BY m.price ASC
```

#### M09 제조사별로 가장 비싼 파워

16행 · 생성 764 ms (시도 1) · 실행 2 ms · 규칙 2/2

```sql
SELECT m.*, p.rated_power, p.has_16pin, p.pcie_8pin_count, p.certification, p.form_factor
FROM modules m
JOIN power p ON p.module_id = m.module_id
WHERE (m.brand, m.price) IN (
    SELECT m2.brand, MAX(m2.price) AS max_price
    FROM modules m2
    JOIN power p2 ON p2.module_id = m2.module_id
    GROUP BY m2.brand
)
ORDER BY m.brand
```

#### M10 카테고리별 부품 수

8행 · 생성 804 ms (시도 1) · 실행 1 ms · 규칙 2/2

```sql
SELECT c.category_name, COUNT(m.module_id) AS part_count FROM categories c LEFT JOIN modules m ON m.category_id = c.category_id GROUP BY c.category_name ORDER BY c.category_name
```

#### M11 그래픽카드 평균 가격보다 싼 것 중 VRAM 12GB 이상

62행 · 생성 824 ms (시도 1) · 실행 1 ms · 규칙 2/2

```sql
SELECT m.*, g.memory_capacity, g.memory_type, g.chipset, g.length_mm, g.recommended_power, g.uses_16pin, g.pcie_8pin_count, g.ports
FROM modules m
JOIN graphic_cards g ON g.module_id = m.module_id
WHERE g.memory_capacity >= 12
  AND m.price < (
    SELECT AVG(m2.price)
    FROM modules m2
    JOIN graphic_cards g2 ON g2.module_id = m2.module_id
  )
```

## 질문별 상세

<details><summary><b>N01</b> 1440p 모니터 중 165Hz 이상 — pass · 결과 표 42개</summary>

- 의도: 처음 보는 조회 질문 (일반화 확인)
- 요청: `{"question": "1440p 모니터 중 165Hz 이상", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.98, "model": "jev-1.14.0", "latency_ms": 213, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1764 ms = 판정 213 + 생성 1382 + 실행 8 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "729", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.980", "retry_count": "1", "latency_ms": "1638"}
- 결과: 42행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, screen_size, resolution, panel_type, refresh_rate, aspect_ratio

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
  "module_id": 1154,
  "category_id": 8,
  "name": "크로스오버 게이밍 27인치 QHD IPS 180Hz",
  "brand": "크로스오버",
  "price": 324000,
  "performance_score": 664,
  "image_url": null,
  "screen_size": 27.0,
  "resolution": "QHD (2560x1440)",
  "panel_type": "IPS",
  "refresh_rate": 180,
  "aspect_ratio": "16:9"
 },
 {
  "module_id": 1143,
  "category_id": 8,
  "name": "주연테크 게이밍 32인치 QHD VA 165Hz",
  "brand": "주연테크",
  "price": 346000,
  "performance_score": 608,
  "image_url": null,
  "screen_size": 32.0,
  "resolution": "QHD (2560x1440)",
  "panel_type": "VA",
  "refresh_rate": 165,
  "aspect_ratio": "16:9"
 },
 {
  "module_id": 1142,
  "category_id": 8,
  "name": "주연테크 게이밍 27인치 QHD IPS 180Hz",
  "brand": "주연테크",
  "price": 347000,
  "performance_score": 664,
  "image_url": null,
  "screen_size": 27.0,
  "resolution": "QHD (2560x1440)",
  "panel_type": "IPS",
  "refresh_rate": 180,
  "aspect_ratio": "16:9"
 }
]
```

</details>

<details><summary><b>N02</b> FHD 24인치 모니터 — pass · 결과 표 19개</summary>

- 의도: 처음 보는 조회 질문 (일반화 확인)
- 요청: `{"question": "FHD 24인치 모니터", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.92, "model": "jev-1.14.0", "latency_ms": 189, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1099 ms = 판정 189 + 생성 885 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "730", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.920", "retry_count": "1", "latency_ms": "1079"}
- 결과: 19행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio

```sql
SELECT m.*, mo.*
FROM modules m
JOIN monitors mo ON mo.module_id = m.module_id
WHERE mo.screen_size = 24
  AND mo.resolution LIKE '%1920x1080%'
ORDER BY m.price ASC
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
  "module_id": 1198,
  "category_id": 8,
  "name": "필립스 사무용 24인치 FHD IPS 100Hz",
  "brand": "필립스",
  "price": 213000,
  "performance_score": 207,
  "image_url": null,
  "screen_size": 24.0,
  "resolution": "FHD (1920x1080)",
  "panel_type": "IPS",
  "refresh_rate": 100,
  "aspect_ratio": "16:9"
 },
 {
  "module_id": 1094,
  "category_id": 8,
  "name": "LG전자 모니터 24인치 FHD IPS 100Hz",
  "brand": "LG전자",
  "price": 244000,
  "performance_score": 207,
  "image_url": null,
  "screen_size": 24.0,
  "resolution": "FHD (1920x1080)",
  "panel_type": "IPS",
  "refresh_rate": 100,
  "aspect_ratio": "16:9"
 },
 {
  "module_id": 1134,
  "category_id": 8,
  "name": "BenQ GW 24인치 FHD IPS 100Hz",
  "brand": "BenQ",
  "price": 247000,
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

<details><summary><b>N03</b> 울트라와이드 WQHD 모니터 보여줘 — pass · 결과 표 14개</summary>

- 의도: 처음 보는 조회 질문 (일반화 확인)
- 요청: `{"question": "울트라와이드 WQHD 모니터 보여줘", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.91, "model": "jev-1.14.0", "latency_ms": 178, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1073 ms = 판정 178 + 생성 873 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "731", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.910", "retry_count": "1", "latency_ms": "1055"}
- 결과: 14행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, screen_size, resolution, panel_type, refresh_rate, aspect_ratio

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, mo.screen_size, mo.resolution, mo.panel_type, mo.refresh_rate, mo.aspect_ratio FROM modules m JOIN monitors mo ON mo.module_id = m.module_id WHERE mo.resolution LIKE '%3440x1440%' AND mo.aspect_ratio IN ('21:9', '32:9') ORDER BY m.price ASC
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
 },
 {
  "module_id": 1101,
  "category_id": 8,
  "name": "MSI MAG 34인치 WQHD VA 180Hz",
  "brand": "MSI",
  "price": 519000,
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

<details><summary><b>N04</b> VA 패널 모니터 싼 순서로 — pass · 결과 표 20개</summary>

- 의도: 처음 보는 조회 질문 (일반화 확인)
- 요청: `{"question": "VA 패널 모니터 싼 순서로", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.9, "model": "jev-1.14.0", "latency_ms": 184, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1007 ms = 판정 184 + 생성 797 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "732", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.900", "retry_count": "1", "latency_ms": "986"}
- 결과: 20행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio

```sql
SELECT m.*, mon.*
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
  "module_id": 1143,
  "category_id": 8,
  "name": "주연테크 게이밍 32인치 QHD VA 165Hz",
  "brand": "주연테크",
  "price": 346000,
  "performance_score": 608,
  "image_url": null,
  "screen_size": 32.0,
  "resolution": "QHD (2560x1440)",
  "panel_type": "VA",
  "refresh_rate": 165,
  "aspect_ratio": "16:9"
 },
 {
  "module_id": 1054,
  "category_id": 8,
  "name": "삼성전자 오디세이 G5 S32CG510",
  "brand": "삼성전자",
  "price": 349000,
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

<details><summary><b>N05</b> 34인치 이상 모니터 — pass · 결과 표 19개</summary>

- 의도: 처음 보는 조회 질문 (일반화 확인)
- 요청: `{"question": "34인치 이상 모니터", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.99, "model": "jev-1.14.0", "latency_ms": 177, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 832 ms = 판정 177 + 생성 630 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "733", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.990", "retry_count": "1", "latency_ms": "813"}
- 결과: 19행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, screen_size, resolution, panel_type, refresh_rate, aspect_ratio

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

<details><summary><b>N06</b> 브론즈 600W 파워 — pass · 결과 표 1개</summary>

- 의도: 처음 보는 조회 질문 (일반화 확인)
- 요청: `{"question": "브론즈 600W 파워", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.87, "model": "jev-1.14.0", "latency_ms": 191, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1068 ms = 판정 191 + 생성 862 + 실행 1 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "734", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.870", "retry_count": "1", "latency_ms": "1057"}
- 결과: 1행, 컬럼 name, rated_power, certification, price

```sql
SELECT m.name, p.rated_power, p.certification, m.price FROM modules m JOIN power p ON p.module_id = m.module_id WHERE p.rated_power = 600 AND p.certification = '80PLUS BRONZE' ORDER BY m.price ASC
```

```json
[
 {
  "name": "마이크로닉스 Classic II 풀체인지 600W 80PLUS BRONZE",
  "rated_power": 600,
  "certification": "80PLUS BRONZE",
  "price": 65000
 }
]
```

</details>

<details><summary><b>N07</b> 1200W 이상 파워 중 골드 등급 이상 — pass · 결과 표 20개</summary>

- 의도: 처음 보는 조회 질문 (일반화 확인)
- 요청: `{"question": "1200W 이상 파워 중 골드 등급 이상", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.98, "model": "jev-1.14.0", "latency_ms": 189, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1107 ms = 판정 189 + 생성 887 + 실행 1 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "735", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.980", "retry_count": "1", "latency_ms": "1081"}
- 결과: 20행, 컬럼 name, rated_power, certification, price

```sql
SELECT m.name, p.rated_power, p.certification, m.price FROM modules m JOIN power p ON p.module_id = m.module_id WHERE p.rated_power >= 1200 AND p.certification IN ('80PLUS GOLD', '80PLUS PLATINUM', '80PLUS TITANIUM') ORDER BY m.price ASC
```

```json
[
 {
  "name": "마이크로닉스 WIZMAX 1200W 80PLUS GOLD 풀모듈러 ATX3.1",
  "rated_power": 1200,
  "certification": "80PLUS GOLD",
  "price": 208000
 },
 {
  "name": "잘만 TeraMax II 1200W 80PLUS GOLD",
  "rated_power": 1200,
  "certification": "80PLUS GOLD",
  "price": 229000
 },
 {
  "name": "ASUS TUF GAMING 1200W GOLD",
  "rated_power": 1200,
  "certification": "80PLUS GOLD",
  "price": 235000
 },
 {
  "name": "Thermaltake Toughpower GF3 1200W GOLD",
  "rated_power": 1200,
  "certification": "80PLUS GOLD",
  "price": 242000
 },
 {
  "name": "NZXT C1200 GOLD ATX3.1",
  "rated_power": 1200,
  "certification": "80PLUS GOLD",
  "price": 248000
 }
]
```

</details>

<details><summary><b>N08</b> PCIe 8핀이 4개 이상인 파워 — pass · 결과 표 100개 (100행 잘림 가능)</summary>

- 의도: 처음 보는 조회 질문 (일반화 확인)
- 요청: `{"question": "PCIe 8핀이 4개 이상인 파워", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.96, "model": "jev-1.14.0", "latency_ms": 182, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1047 ms = 판정 182 + 생성 798 + 실행 3 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "736", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.960", "retry_count": "1", "latency_ms": "986"}
- 결과: 100행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, rated_power, has_16pin, pcie_8pin_count, certification, form_factor

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, p.rated_power, p.has_16pin, p.pcie_8pin_count, p.certification, p.form_factor FROM modules m JOIN power p ON p.module_id = m.module_id WHERE p.pcie_8pin_count >= 4 ORDER BY m.price ASC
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
  "module_id": 737,
  "category_id": 5,
  "name": "MSI MAG A750BN BRONZE",
  "brand": "MSI",
  "price": 117000,
  "performance_score": 85,
  "image_url": null,
  "rated_power": 750,
  "has_16pin": false,
  "pcie_8pin_count": 4,
  "certification": "80PLUS BRONZE",
  "form_factor": "ATX"
 },
 {
  "module_id": 715,
  "category_id": 5,
  "name": "Thermaltake Smart BX1 750W BRONZE",
  "brand": "Thermaltake",
  "price": 119000,
  "performance_score": 85,
  "image_url": null,
  "rated_power": 750,
  "has_16pin": false,
  "pcie_8pin_count": 4,
  "certification": "80PLUS BRONZE",
  "form_factor": "ATX"
 },
 {
  "module_id": 704,
  "category_id": 5,
  "name": "be quiet! SYSTEM POWER 10 750W BRONZE",
  "brand": "be quiet!",
  "price": 121000,
  "performance_score": 85,
  "image_url": null,
  "rated_power": 750,
  "has_16pin": false,
  "pcie_8pin_count": 4,
  "certification": "80PLUS BRONZE",
  "form_factor": "ATX"
 },
 {
  "module_id": 680,
  "category_id": 5,
  "name": "잘만 GigaMax III 750W 80PLUS BRONZE",
  "brand": "잘만",
  "price": 123000,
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

<details><summary><b>N09</b> 4TB SSD 보여줘 — pass · 결과 표 21개</summary>

- 의도: 처음 보는 조회 질문 (일반화 확인)
- 요청: `{"question": "4TB SSD 보여줘", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.98, "model": "jev-1.14.0", "latency_ms": 183, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 995 ms = 판정 183 + 생성 757 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "737", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.980", "retry_count": "1", "latency_ms": "944"}
- 결과: 21행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, form_factor, capacity, read_speed, write_speed

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, s.form_factor, s.capacity, s.read_speed, s.write_speed FROM modules m JOIN ssds s ON s.module_id = m.module_id WHERE s.capacity BETWEEN 3840 AND 4096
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

<details><summary><b>N10</b> 1TB M.2 SSD 중 쓰기 5000 이상 — pass · 결과 표 26개</summary>

- 의도: 처음 보는 조회 질문 (일반화 확인)
- 요청: `{"question": "1TB M.2 SSD 중 쓰기 5000 이상", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.98, "model": "jev-1.14.0", "latency_ms": 179, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1097 ms = 판정 179 + 생성 894 + 실행 1 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "738", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.980", "retry_count": "1", "latency_ms": "1078"}
- 결과: 26행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url FROM modules m JOIN ssds s ON s.module_id = m.module_id WHERE s.form_factor = 'M.2 2280' AND s.capacity BETWEEN 960 AND 1024 AND s.write_speed >= 5000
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
  "image_url": null
 },
 {
  "module_id": 754,
  "category_id": 6,
  "name": "삼성전자 990 PRO M.2 NVMe 1TB",
  "brand": "삼성전자",
  "price": 165000,
  "performance_score": 47782,
  "image_url": null
 },
 {
  "module_id": 758,
  "category_id": 6,
  "name": "삼성전자 990 EVO Plus M.2 NVMe 1TB",
  "brand": "삼성전자",
  "price": 130000,
  "performance_score": 42764,
  "image_url": null
 },
 {
  "module_id": 763,
  "category_id": 6,
  "name": "삼성전자 980 PRO M.2 NVMe 1TB",
  "brand": "삼성전자",
  "price": 135000,
  "performance_score": 38295,
  "image_url": null
 },
 {
  "module_id": 776,
  "category_id": 6,
  "name": "SK하이닉스 Platinum P51 M.2 NVMe 1TB",
  "brand": "SK하이닉스",
  "price": 205000,
  "performance_score": 90997,
  "image_url": null
 }
]
```

</details>

<details><summary><b>N11</b> 500GB SSD 전부 — pass · 결과 표 18개</summary>

- 의도: 처음 보는 조회 질문 (일반화 확인)
- 요청: `{"question": "500GB SSD 전부", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.86, "model": "jev-1.14.0", "latency_ms": 184, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 988 ms = 판정 184 + 생성 777 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "739", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.860", "retry_count": "1", "latency_ms": "966"}
- 결과: 18행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, module_id, form_factor, capacity, read_speed, write_speed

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

<details><summary><b>N12</b> RTX 5080 그래픽카드 — pass · 결과 표 5개</summary>

- 의도: 처음 보는 조회 질문 (일반화 확인)
- 요청: `{"question": "RTX 5080 그래픽카드", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.87, "model": "jev-1.14.0", "latency_ms": 201, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1222 ms = 판정 201 + 생성 908 + 실행 4 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "740", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.870", "retry_count": "1", "latency_ms": "1136"}
- 결과: 5행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, g.chipset, g.memory_type, g.memory_capacity, g.length_mm, g.recommended_power, g.uses_16pin, g.pcie_8pin_count, g.ports FROM modules m JOIN graphic_cards g ON g.module_id = m.module_id WHERE g.chipset = 'GeForce RTX 5080'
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

<details><summary><b>N13</b> 라데온 RX 7600 그래픽카드 보여줘 — pass · 결과 표 11개</summary>

- 의도: 처음 보는 조회 질문 (일반화 확인)
- 요청: `{"question": "라데온 RX 7600 그래픽카드 보여줘", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.98, "model": "jev-1.14.0", "latency_ms": 182, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 960 ms = 판정 182 + 생성 758 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "741", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.980", "retry_count": "1", "latency_ms": "945"}
- 결과: 11행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, g.chipset, g.memory_type, g.memory_capacity, g.length_mm, g.recommended_power, g.uses_16pin, g.pcie_8pin_count, g.ports FROM modules m JOIN graphic_cards g ON g.module_id = m.module_id WHERE g.chipset LIKE '%RX 7600%'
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
  "module_id": 476,
  "category_id": 4,
  "name": "PowerColor 라데온 RX 7600 XT Red Devil 16GB",
  "brand": "PowerColor",
  "price": 549000,
  "performance_score": 17783,
  "image_url": null,
  "chipset": "Radeon RX 7600 XT",
  "memory_type": "GDDR6",
  "memory_capacity": 16,
  "length_mm": 302,
  "recommended_power": 600,
  "uses_16pin": false,
  "pcie_8pin_count": 2,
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
  "ports": "HDMI 2.1 
```

</details>

<details><summary><b>N14</b> 인텔 Arc 그래픽카드 전부 — pass · 0행</summary>

- 의도: 처음 보는 조회 질문 (일반화 확인)
- 요청: `{"question": "인텔 Arc 그래픽카드 전부", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.92, "model": "jev-1.14.0", "latency_ms": 179, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 939 ms = 판정 179 + 생성 733 + 실행 1 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "742", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.920", "retry_count": "1", "latency_ms": "917"}
- 결과: 0행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url

```sql
SELECT m.*
FROM modules m
JOIN graphic_cards g ON g.module_id = m.module_id
WHERE g.chipset LIKE 'Arc%'
  AND m.brand = 'Intel'
```

</details>

<details><summary><b>N15</b> GDDR6X 쓰는 그래픽카드 — pass · 결과 표 26개</summary>

- 의도: 처음 보는 조회 질문 (일반화 확인)
- 요청: `{"question": "GDDR6X 쓰는 그래픽카드", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.98, "model": "jev-1.14.0", "latency_ms": 194, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 983 ms = 판정 194 + 생성 764 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "743", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.980", "retry_count": "1", "latency_ms": "963"}
- 결과: 26행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, g.chipset, g.memory_type, g.memory_capacity, g.length_mm, g.recommended_power, g.uses_16pin, g.pcie_8pin_count, g.ports FROM modules m JOIN graphic_cards g ON g.module_id = m.module_id WHERE g.memory_type = 'GDDR6X'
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
  "uses_16pin
```

</details>

<details><summary><b>N16</b> VRAM 8GB 그래픽카드 중 가장 싼 3개 — pass · 결과 표 3개</summary>

- 의도: 처음 보는 조회 질문 (일반화 확인)
- 요청: `{"question": "VRAM 8GB 그래픽카드 중 가장 싼 3개", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.99, "model": "jev-1.14.0", "latency_ms": 195, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 988 ms = 판정 195 + 생성 777 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "744", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.990", "retry_count": "1", "latency_ms": "977"}
- 결과: 3행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports

```sql
SELECT m.*, g.chipset, g.memory_type, g.memory_capacity, g.length_mm, g.recommended_power, g.uses_16pin, g.pcie_8pin_count, g.ports FROM modules m JOIN graphic_cards g ON g.module_id = m.module_id WHERE g.memory_capacity = 8 ORDER BY m.price ASC LIMIT 3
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
 }
]
```

</details>

<details><summary><b>N17</b> 길이 320mm 넘는 그래픽카드 — pass · 결과 표 34개</summary>

- 의도: 처음 보는 조회 질문 (일반화 확인)
- 요청: `{"question": "길이 320mm 넘는 그래픽카드", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.99, "model": "jev-1.14.0", "latency_ms": 188, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 842 ms = 판정 188 + 생성 640 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "745", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.990", "retry_count": "1", "latency_ms": "833"}
- 결과: 34행, 컬럼 name, chipset, length_mm, price

```sql
SELECT m.name, g.chipset, g.length_mm, m.price FROM modules m JOIN graphic_cards g ON g.module_id = m.module_id WHERE g.length_mm > 320 ORDER BY g.length_mm ASC
```

```json
[
 {
  "name": "GIGABYTE 지포스 RTX 4070 Ti SUPER EAGLE OC 16GB",
  "chipset": "GeForce RTX 4070 Ti SUPER",
  "length_mm": 321,
  "price": 1288000
 },
 {
  "name": "ASUS TUF Gaming 지포스 RTX 5070 OC 12GB",
  "chipset": "GeForce RTX 5070",
  "length_mm": 324,
  "price": 1034000
 },
 {
  "name": "GIGABYTE 라데온 RX 7900 XT GAMING OC 20GB",
  "chipset": "Radeon RX 7900 XT",
  "length_mm": 324,
  "price": 1104000
 },
 {
  "name": "MSI 지포스 RTX 5070 Ti 벤투스 3X OC 16GB",
  "chipset": "GeForce RTX 5070 Ti",
  "length_mm": 326,
  "price": 1390000
 },
 {
  "name": "갤럭시 GALAX 지포스 RTX 4070 Ti SUPER EX 게이머 OC 16GB",
  "chipset": "GeForce RTX 4070 Ti SUPER",
  "length_mm": 326,
  "price": 1266000
 }
]
```

</details>

<details><summary><b>N18</b> 권장 파워 850W 이상인 그래픽카드 — pass · 결과 표 15개</summary>

- 의도: 처음 보는 조회 질문 (일반화 확인)
- 요청: `{"question": "권장 파워 850W 이상인 그래픽카드", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.96, "model": "jev-1.14.0", "latency_ms": 231, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 996 ms = 판정 231 + 생성 744 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "746", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.960", "retry_count": "1", "latency_ms": "981"}
- 결과: 15행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, g.chipset, g.memory_type, g.memory_capacity, g.length_mm, g.recommended_power, g.uses_16pin, g.pcie_8pin_count, g.ports FROM modules m JOIN graphic_cards g ON g.module_id = m.module_id WHERE g.recommended_power >= 850 ORDER BY m.price ASC
```

```json
[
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
  "ports": "HDMI 2.1b x1, DP 2.1b 
```

</details>

<details><summary><b>N19</b> B760 메인보드 중 DDR4 지원 — pass · 결과 표 11개</summary>

- 의도: 처음 보는 조회 질문 (일반화 확인)
- 요청: `{"question": "B760 메인보드 중 DDR4 지원", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.98, "model": "jev-1.14.0", "latency_ms": 179, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 975 ms = 판정 179 + 생성 777 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "747", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.980", "retry_count": "1", "latency_ms": "961"}
- 결과: 11행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url
FROM modules m
JOIN main_boards mb ON mb.module_id = m.module_id
WHERE mb.chipset = 'B760' AND mb.memory_spec = 'DDR4'
ORDER BY m.price ASC
```

```json
[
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
  "module_id": 211,
  "category_id": 2,
  "name": "ASRock B760M-HDV/M.2 D4",
  "brand": "ASRock",
  "price": 119000,
  "performance_score": null,
  "image_url": null
 },
 {
  "module_id": 190,
  "category_id": 2,
  "name": "ASUS PRIME B760M-K D4",
  "brand": "ASUS",
  "price": 129000,
  "performance_score": null,
  "image_url": null
 },
 {
  "module_id": 204,
  "category_id": 2,
  "name": "GIGABYTE B760M DS3H DDR4",
  "brand": "GIGABYTE",
  "price": 139000,
  "performance_score": null,
  "image_url": null
 },
 {
  "module_id": 210,
  "category_id": 2,
  "name": "ASRock B760M Pro RS/D4",
  "brand": "ASRock",
  "price": 149000,
  "performance_score": null,
  "image_url": null
 }
]
```

</details>

<details><summary><b>N20</b> X870E 칩셋 보드 — pass · 결과 표 4개</summary>

- 의도: 처음 보는 조회 질문 (일반화 확인)
- 요청: `{"question": "X870E 칩셋 보드", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.96, "model": "jev-1.14.0", "latency_ms": 178, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 988 ms = 판정 178 + 생성 794 + 실행 1 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "748", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.960", "retry_count": "1", "latency_ms": "976"}
- 결과: 4행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url,
       mb.socket, mb.form_factor, mb.memory_spec, mb.memory_slots, mb.max_memory_gb, mb.has_video_output, mb.chipset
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
  "module_id": 232,
  "category_id": 2,
  "name": "GIGABYTE X870E AORUS MASTER",
  "brand": "GIGABYTE",
  "price": 749000,
  "performance_score": null,
  "image_url": null,
  "socket": "AM5",
  "form_factor": "E-ATX",
  "memory_spec": "DDR5",
  "memory_slots": 4,
  "max_memory_gb": 256,
  "has_video_output": true,
  "chipset": "X870E"
 },
 {
  "module_id": 229,
  "category_id": 2,
  "name": "ASUS ROG CROSSHAIR X870E HERO",
  "brand": "ASUS",
  "price": 999000,
  "performance_score": null,
  "image_url": null,
  "socket": "AM5",
  "form_factor": "ATX",
  "memory_spec": "DDR5",
  "memory_slots": 4,
  "max_memory_gb": 256,
  "has_video_output": true,
  "chipset": "X870E"
 }
]
```

</details>

<details><summary><b>N21</b> M-ATX 메인보드 중 AM5 — pass · 결과 표 25개</summary>

- 의도: 처음 보는 조회 질문 (일반화 확인)
- 요청: `{"question": "M-ATX 메인보드 중 AM5", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.96, "model": "jev-1.14.0", "latency_ms": 189, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1004 ms = 판정 189 + 생성 792 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "749", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.960", "retry_count": "1", "latency_ms": "986"}
- 결과: 25행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url

```sql
SELECT m.* FROM modules m JOIN main_boards mb ON mb.module_id = m.module_id WHERE mb.form_factor = 'M-ATX' AND mb.socket = 'AM5' ORDER BY m.price ASC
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
  "module_id": 279,
  "category_id": 2,
  "name": "ASUS PRIME A620M-A",
  "brand": "ASUS",
  "price": 129000,
  "performance_score": null,
  "image_url": null
 }
]
```

</details>

<details><summary><b>N22</b> 최대 메모리 192GB 이상 지원하는 보드 — pass · 결과 표 82개</summary>

- 의도: 처음 보는 조회 질문 (일반화 확인)
- 요청: `{"question": "최대 메모리 192GB 이상 지원하는 보드", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.98, "model": "jev-1.14.0", "latency_ms": 247, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 987 ms = 판정 247 + 생성 704 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "750", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.980", "retry_count": "1", "latency_ms": "956"}
- 결과: 82행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url

```sql
SELECT m.* FROM modules m JOIN main_boards mb ON mb.module_id = m.module_id WHERE mb.max_memory_gb >= 192 ORDER BY m.price ASC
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
  "image_url": null
 },
 {
  "module_id": 283,
  "category_id": 2,
  "name": "ASRock A620M Pro RS WiFi",
  "brand": "ASRock",
  "price": 139000,
  "performance_score": null,
  "image_url": null
 },
 {
  "module_id": 278,
  "category_id": 2,
  "name": "GIGABYTE A620M GAMING X AX",
  "brand": "GIGABYTE",
  "price": 139000,
  "performance_score": null,
  "image_url": null
 },
 {
  "module_id": 244,
  "category_id": 2,
  "name": "GIGABYTE B840M DS3H",
  "brand": "GIGABYTE",
  "price": 149000,
  "performance_score": null,
  "image_url": null
 },
 {
  "module_id": 203,
  "category_id": 2,
  "name": "GIGABYTE B760M DS3H",
  "brand": "GIGABYTE",
  "price": 149000,
  "performance_score": null,
  "image_url": null
 }
]
```

</details>

<details><summary><b>N23</b> 영상 출력 없는 메인보드 — pass · 결과 표 5개</summary>

- 의도: 처음 보는 조회 질문 (일반화 확인)
- 요청: `{"question": "영상 출력 없는 메인보드", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.98, "model": "jev-1.14.0", "latency_ms": 184, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1005 ms = 판정 184 + 생성 805 + 실행 1 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "751", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.980", "retry_count": "1", "latency_ms": "993"}
- 결과: 5행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, mb.socket, mb.form_factor, mb.memory_spec, mb.memory_slots, mb.max_memory_gb, mb.has_video_output, mb.chipset FROM modules m JOIN main_boards mb ON mb.module_id = m.module_id WHERE mb.has_video_output = 0 ORDER BY m.price ASC
```

```json
[
 {
  "module_id": 287,
  "category_id": 2,
  "name": "MSI MPG X570 GAMING PLUS",
  "brand": "MSI",
  "price": 199000,
  "performance_score": null,
  "image_url": null,
  "socket": "AM4",
  "form_factor": "ATX",
  "memory_spec": "DDR4",
  "memory_slots": 4,
  "max_memory_gb": 128,
  "has_video_output": false,
  "chipset": "X570"
 },
 {
  "module_id": 173,
  "category_id": 2,
  "name": "ASRock Z790 Taichi Lite",
  "brand": "ASRock",
  "price": 569000,
  "performance_score": null,
  "image_url": null,
  "socket": "LGA1700",
  "form_factor": "E-ATX",
  "memory_spec": "DDR5",
  "memory_slots": 4,
  "max_memory_gb": 192,
  "has_video_output": false,
  "chipset": "Z790"
 },
 {
  "module_id": 251,
  "category_id": 2,
  "name": "ASRock X670E Taichi",
  "brand": "ASRock",
  "price": 699000,
  "performance_score": null,
  "image_url": null,
  "socket": "AM5",
  "form_factor": "E-ATX",
  "memory_spec": "DDR5",
  "memory_slots": 4,
  "max_memory_gb": 192,
  "has_video_output": false,
  "chipset": "X670E"
 },
 {
  "module_id": 170,
  "category_id": 2,
  "name": "GIGABYTE Z790 AORUS MASTER X",
  "brand": "GIGABYTE",
  "price": 799000,
  "performance_score": null,
  "image_url": null,
  "socket": "LGA1700",
  "form_factor": "E-ATX",
  "memory_spec": "DDR5",
  "memory_slots": 4,
  "max_memory_gb": 192,
  "has_video_output": false,
  "chipset": "Z790"
 },
 {
  "module_id": 165,
  "category_id": 2,
  "name": "MSI MEG Z790 ACE MAX",
  "brand": "MSI",
  "price": 899000,
  "performance_score": null,
  "image_url": null,
  "socket": "LGA1700",
  "form_factor": "E-ATX",
  "memory_spec": "DDR5",
  "memory_slots": 4,
  "max_memory_gb": 192,
  "has_video_output": false,
  "chipset": "Z790"
 }
]
```

</details>

<details><summary><b>N24</b> ASUS 메인보드 전부 — pass · 결과 표 50개</summary>

- 의도: 처음 보는 조회 질문 (일반화 확인)
- 요청: `{"question": "ASUS 메인보드 전부", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.92, "model": "jev-1.14.0", "latency_ms": 188, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 874 ms = 판정 188 + 생성 656 + 실행 3 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "752", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.920", "retry_count": "1", "latency_ms": "851"}
- 결과: 50행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset

```sql
SELECT m.*, mb.*
FROM modules m
JOIN main_boards mb ON mb.module_id = m.module_id
WHERE m.brand = 'ASUS'
  AND m.category_id = (SELECT category_id FROM categories WHERE category_name = 'MAINBOARD')
ORDER BY m.price ASC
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
  "module_id": 220,
  "category_id": 2,
  "name": "ASUS PRIME H610M-E D4",
  "brand": "ASUS",
  "price": 99000,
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
  "module_id": 221,
  "category_id": 2,
  "name": "ASUS PRIME H610M-A D4",
  "brand": "ASUS",
  "price": 109000,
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
  "module_id": 222,
  "category_id": 2,
  "name": "ASUS PRIME H610M-E",
  "brand": "ASUS",
  "price": 119000,
  "performance_score": null,
  "image_url": null,
  "socket": "LGA1700",
  "form_factor": "M-ATX",
  "memory_spec": "DDR5",
  "memory_slots": 2,
  "max_memory_gb": 64,
  "has_video_output": true,
  "chipset": "H610"
 },
 {
  "module_id": 280,
  "category_id": 2,
  "name": "ASUS PRIME A620M-E",
  "brand": "ASUS",
  "price": 119000,
  "performance_score": null,
  "image_url": null,
  "socket": "AM5",
  "form_factor": "M-ATX",
  "memory_spec": "DDR5",
  "memory_slots": 2,
  "max_memory_gb": 96,
  "has_video_output": true,
  "chipset": "A620"
 }
]
```

</details>

<details><summary><b>N25</b> DDR5 5600 16GB 램 — pass · 결과 표 4개</summary>

- 의도: 처음 보는 조회 질문 (일반화 확인)
- 요청: `{"question": "DDR5 5600 16GB 램", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.94, "model": "jev-1.14.0", "latency_ms": 187, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 954 ms = 판정 187 + 생성 750 + 실행 1 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "753", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.940", "retry_count": "1", "latency_ms": "941"}
- 결과: 4행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, memory_spec, capacity, clock, package_count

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
 }
]
```

</details>

<details><summary><b>N26</b> 128GB 램 보여줘 — pass · 결과 표 9개</summary>

- 의도: 처음 보는 조회 질문 (일반화 확인)
- 요청: `{"question": "128GB 램 보여줘", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.96, "model": "jev-1.14.0", "latency_ms": 198, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 863 ms = 판정 198 + 생성 648 + 실행 1 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "754", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.960", "retry_count": "1", "latency_ms": "851"}
- 결과: 9행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, module_id, memory_spec, capacity, clock, package_count

```sql
SELECT m.*, r.*
FROM modules m
JOIN rams r ON r.module_id = m.module_id
WHERE r.capacity = 128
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
  "image_url": null,
  "memory_spec": "DDR4",
  "capacity": 128,
  "clock": 3200,
  "package_count": 4
 },
 {
  "module_id": 321,
  "category_id": 3,
  "name": "Corsair Vengeance LPX DDR4-3600 CL18 128GB(32Gx4)",
  "brand": "Corsair",
  "price": 429000,
  "performance_score": 57600,
  "image_url": null,
  "memory_spec": "DDR4",
  "capacity": 128,
  "clock": 3600,
  "package_count": 4
 },
 {
  "module_id": 363,
  "category_id": 3,
  "name": "G.SKILL Ripjaws S5 DDR5-5600 CL28 128GB(32Gx4)",
  "brand": "G.SKILL",
  "price": 592000,
  "performance_score": 89600,
  "image_url": null,
  "memory_spec": "DDR5",
  "capacity": 128,
  "clock": 5600,
  "package_count": 4
 },
 {
  "module_id": 368,
  "category_id": 3,
  "name": "G.SKILL Ripjaws S5 DDR5-6000 CL30 128GB(32Gx4)",
  "brand": "G.SKILL",
  "price": 626000,
  "performance_score": 96000,
  "image_url": null,
  "memory_spec": "DDR5",
  "capacity": 128,
  "clock": 6000,
  "package_count": 4
 },
 {
  "module_id": 373,
  "category_id": 3,
  "name": "Corsair Vengeance DDR5-5600 CL36 128GB(32Gx4)",
  "brand": "Corsair",
  "price": 617000,
  "performance_score": 89600,
  "image_url": null,
  "memory_spec": "DDR5",
  "capacity": 128,
  "clock": 5600,
  "package_count": 4
 }
]
```

</details>

<details><summary><b>N27</b> DDR4 램 중 1개짜리(단일 모듈) — pass · 결과 표 15개</summary>

- 의도: 처음 보는 조회 질문 (일반화 확인)
- 요청: `{"question": "DDR4 램 중 1개짜리(단일 모듈)", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.95, "model": "jev-1.14.0", "latency_ms": 183, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1017 ms = 판정 183 + 생성 800 + 실행 1 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "755", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.950", "retry_count": "1", "latency_ms": "987"}
- 결과: 15행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, memory_spec, capacity, clock, package_count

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

<details><summary><b>N28</b> G.SKILL 램 중 DDR5 — pass · 결과 표 27개</summary>

- 의도: 처음 보는 조회 질문 (일반화 확인)
- 요청: `{"question": "G.SKILL 램 중 DDR5", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.86, "model": "jev-1.14.0", "latency_ms": 182, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 993 ms = 판정 182 + 생성 788 + 실행 1 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "756", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.860", "retry_count": "1", "latency_ms": "975"}
- 결과: 27행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, memory_spec, capacity, clock, package_count

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, r.memory_spec, r.capacity, r.clock, r.package_count FROM modules m JOIN rams r ON r.module_id = m.module_id WHERE m.brand = 'G.SKILL' AND r.memory_spec = 'DDR5'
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
  "module_id": 328,
  "category_id": 3,
  "name": "G.SKILL Trident Z5 Neo DDR5-6000 CL30 96GB(48Gx2)",
  "brand": "G.SKILL",
  "price": 512000,
  "performance_score": 96000,
  "image_url": null,
  "memory_spec": "DDR5",
  "capacity": 96,
  "clock": 6000,
  "package_count": 2
 },
 {
  "module_id": 329,
  "category_id": 3,
  "name": "G.SKILL Trident Z5 Neo DDR5-6400 CL32 64GB(32Gx2)",
  "brand": "G.SKILL",
  "price": 363000,
  "performance_score": 102400,
  "image_url": null,
  "memory_spec": "DDR5",
  "capacity": 64,
  "clock": 6400,
  "package_count": 2
 },
 {
  "module_id": 330,
  "category_id": 3,
  "name": "G.SKILL Trident Z5 Neo DDR5-6400 CL32 32GB(16Gx2)",
  "brand": "G.SKILL",
  "price": 185000,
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

<details><summary><b>N29</b> 12코어 CPU — pass · 결과 표 12개</summary>

- 의도: 처음 보는 조회 질문 (일반화 확인)
- 요청: `{"question": "12코어 CPU", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.82, "model": "jev-1.14.0", "latency_ms": 185, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 932 ms = 판정 185 + 생성 711 + 실행 1 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "757", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.820", "retry_count": "1", "latency_ms": "901"}
- 결과: 12행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url FROM modules m JOIN cpus c ON c.module_id = m.module_id WHERE c.cores = 12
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
  "image_url": null
 },
 {
  "module_id": 12,
  "category_id": 1,
  "name": "인텔 코어 i7-12700F",
  "brand": "인텔",
  "price": 349000,
  "performance_score": 30500,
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
  "module_id": 23,
  "category_id": 1,
  "name": "인텔 코어 i7-12700T",
  "brand": "인텔",
  "price": 379000,
  "performance_score": 25000,
  "image_url": null
 }
]
```

</details>

<details><summary><b>N30</b> AM4 CPU 중 내장그래픽 없는 것 — pass · 결과 표 30개</summary>

- 의도: 처음 보는 조회 질문 (일반화 확인)
- 요청: `{"question": "AM4 CPU 중 내장그래픽 없는 것", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.99, "model": "jev-1.14.0", "latency_ms": 207, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 847 ms = 판정 207 + 생성 604 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "758", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.990", "retry_count": "1", "latency_ms": "816"}
- 결과: 30행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url FROM modules m JOIN cpus c ON c.module_id = m.module_id WHERE c.socket = 'AM4' AND c.has_graphics = 0 ORDER BY m.price ASC
```

```json
[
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
  "module_id": 85,
  "category_id": 1,
  "name": "AMD 라이젠5 4500",
  "brand": "AMD",
  "price": 89000,
  "performance_score": 16300,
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
  "module_id": 87,
  "category_id": 1,
  "name": "AMD 라이젠5 5500",
  "brand": "AMD",
  "price": 99000,
  "performance_score": 19500,
  "image_url": null
 }
]
```

</details>

<details><summary><b>N31</b> TDP 120W 넘는 CPU — pass · 결과 표 28개</summary>

- 의도: 처음 보는 조회 질문 (일반화 확인)
- 요청: `{"question": "TDP 120W 넘는 CPU", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.98, "model": "jev-1.14.0", "latency_ms": 229, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 890 ms = 판정 229 + 생성 639 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "759", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.980", "retry_count": "1", "latency_ms": "873"}
- 결과: 28행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, tdp_watt, cores, threads

```sql
SELECT m.*, c.tdp_watt, c.cores, c.threads FROM modules m JOIN cpus c ON c.module_id = m.module_id WHERE c.tdp_watt > 120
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
  "module_id": 13,
  "category_id": 1,
  "name": "인텔 코어 i7-12700K",
  "brand": "인텔",
  "price": 409000,
  "performance_score": 34500,
  "image_url": null,
  "tdp_watt": 125,
  "cores": 12,
  "threads": 20
 },
 {
  "module_id": 14,
  "category_id": 1,
  "name": "인텔 코어 i7-12700KF",
  "brand": "인텔",
  "price": 379000,
  "performance_score": 34500,
  "image_url": null,
  "tdp_watt": 125,
  "cores": 12,
  "threads": 20
 },
 {
  "module_id": 17,
  "category_id": 1,
  "name": "인텔 코어 i9-12900K",
  "brand": "인텔",
  "price": 589000,
  "performance_score": 41000,
  "image_url": null,
  "tdp_watt": 125,
  "cores": 16,
  "threads": 24
 }
]
```

</details>

<details><summary><b>N32</b> 스레드 32개 이상 CPU — pass · 결과 표 20개</summary>

- 의도: 처음 보는 조회 질문 (일반화 확인)
- 요청: `{"question": "스레드 32개 이상 CPU", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.92, "model": "jev-1.14.0", "latency_ms": 181, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 969 ms = 판정 181 + 생성 754 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "760", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.920", "retry_count": "1", "latency_ms": "939"}
- 결과: 20행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, module_id, socket, cores, threads, has_graphics, clock_speed, tdp_watt, overclockable

```sql
SELECT m.*, c.* FROM modules m JOIN cpus c ON c.module_id = m.module_id WHERE c.threads >= 32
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
  "image_url": null,
  "socket": "LGA1700",
  "cores": 24,
  "threads": 32,
  "has_graphics": true,
  "clock_speed": "2.0GHz",
  "tdp_watt": 65,
  "overclockable": false
 },
 {
  "module_id": 40,
  "category_id": 1,
  "name": "인텔 코어 i9-13900F",
  "brand": "인텔",
  "price": 609000,
  "performance_score": 49000,
  "image_url": null,
  "socket": "LGA1700",
  "cores": 24,
  "threads": 32,
  "has_graphics": false,
  "clock_speed": "2.0GHz",
  "tdp_watt": 65,
  "overclockable": false
 },
 {
  "module_id": 41,
  "category_id": 1,
  "name": "인텔 코어 i9-13900K",
  "brand": "인텔",
  "price": 689000,
  "performance_score": 59500,
  "image_url": null,
  "socket": "LGA1700",
  "cores": 24,
  "threads": 32,
  "has_graphics": true,
  "clock_speed": "3.0GHz",
  "tdp_watt": 125,
  "overclockable": true
 },
 {
  "module_id": 42,
  "category_id": 1,
  "name": "인텔 코어 i9-13900KF",
  "brand": "인텔",
  "price": 659000,
  "performance_score": 59500,
  "image_url": null,
  "socket": "LGA1700",
  "cores": 24,
  "threads": 32,
  "has_graphics": false,
  "clock_speed": "3.0GHz",
  "tdp_watt": 125,
  "overclockable": true
 },
 {
  "module_id": 43,
  "category_id": 1,
  "name": "인텔 코어 i9-13900KS",
  "brand": "인텔",
  "price": 799000,
  "performance_score": 62000,
  "image_url": null,
  "socket": "LGA1700",
  "cores": 24,
  "threads": 32,
  "has_graphics": true,
  "clock_speed": "3.2GHz",
  "tdp_watt": 150,
  "overclockable": true
 }
]
```

</details>

<details><summary><b>N33</b> 5400RPM HDD 중 4TB 이상 — pass · 결과 표 19개</summary>

- 의도: 처음 보는 조회 질문 (일반화 확인)
- 요청: `{"question": "5400RPM HDD 중 4TB 이상", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.99, "model": "jev-1.14.0", "latency_ms": 178, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1010 ms = 판정 178 + 생성 807 + 실행 3 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "761", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.990", "retry_count": "1", "latency_ms": "990"}
- 결과: 19행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, interface_type, capacity, rpm, buffer_memory

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, h.interface_type, h.capacity, h.rpm, h.buffer_memory FROM modules m JOIN hdds h ON h.module_id = m.module_id WHERE h.rpm = 5400 AND h.capacity >= 4 ORDER BY m.price ASC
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
  "interface_type": "SATA3",
  "capacity": 4,
  "rpm": 5400,
  "buffer_memory": 256
 },
 {
  "module_id": 917,
  "category_id": 7,
  "name": "Toshiba P300 5400/128M 4TB",
  "brand": "Toshiba",
  "price": 152000,
  "performance_score": 1148,
  "image_url": null,
  "interface_type": "SATA3",
  "capacity": 4,
  "rpm": 5400,
  "buffer_memory": 128
 },
 {
  "module_id": 1048,
  "category_id": 7,
  "name": "Toshiba S300 5400/128M 4TB",
  "brand": "Toshiba",
  "price": 156000,
  "performance_score": 1163,
  "image_url": null,
  "interface_type": "SATA3",
  "capacity": 4,
  "rpm": 5400,
  "buffer_memory": 128
 },
 {
  "module_id": 987,
  "category_id": 7,
  "name": "Seagate SkyHawk 5400/256M 4TB",
  "brand": "Seagate",
  "price": 156000,
  "performance_score": 1132,
  "image_url": null,
  "interface_type": "SATA3",
  "capacity": 4,
  "rpm": 5400,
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
 }
]
```

</details>

<details><summary><b>N34</b> Western Digital HDD — pass · 결과 표 58개</summary>

- 의도: 처음 보는 조회 질문 (일반화 확인)
- 요청: `{"question": "Western Digital HDD", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.84, "model": "jev-1.14.0", "latency_ms": 189, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 948 ms = 판정 189 + 생성 713 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "762", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.840", "retry_count": "1", "latency_ms": "907"}
- 결과: 58행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, interface_type, capacity, rpm, buffer_memory

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, h.interface_type, h.capacity, h.rpm, h.buffer_memory FROM modules m JOIN hdds h ON h.module_id = m.module_id WHERE m.brand = 'Western Digital'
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

<details><summary><b>N35</b> i5-13600K랑 같이 쓸 수 있는 메인보드 — pass · 결과 표 74개</summary>

- 의도: 처음 보는 조회 질문 (일반화 확인)
- 요청: `{"question": "i5-13600K랑 같이 쓸 수 있는 메인보드", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.99, "model": "jev-1.14.0", "latency_ms": 187, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 925 ms = 판정 187 + 생성 721 + 실행 3 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "763", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.990", "retry_count": "1", "latency_ms": "915"}
- 결과: 74행, 컬럼 name, brand, price, chipset, form_factor

```sql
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
```

```json
[
 {
  "name": "ASRock H610M-HVS",
  "brand": "ASRock",
  "price": 89000,
  "chipset": "H610",
  "form_factor": "M-ATX"
 },
 {
  "name": "GIGABYTE H610M H DDR4",
  "brand": "GIGABYTE",
  "price": 95000,
  "chipset": "H610",
  "form_factor": "M-ATX"
 },
 {
  "name": "MSI PRO H610M-E DDR4",
  "brand": "MSI",
  "price": 95000,
  "chipset": "H610",
  "form_factor": "M-ATX"
 },
 {
  "name": "ASRock H610M-HDV/M.2 R2.0",
  "brand": "ASRock",
  "price": 99000,
  "chipset": "H610",
  "form_factor": "M-ATX"
 },
 {
  "name": "GIGABYTE H610M S2H DDR4",
  "brand": "GIGABYTE",
  "price": 99000,
  "chipset": "H610",
  "form_factor": "M-ATX"
 }
]
```

</details>

<details><summary><b>N36</b> RTX 5090에 쓸 수 있는 파워 — pass · 결과 표 47개</summary>

- 의도: 처음 보는 조회 질문 (일반화 확인)
- 요청: `{"question": "RTX 5090에 쓸 수 있는 파워", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.89, "model": "jev-1.14.0", "latency_ms": 208, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1048 ms = 판정 208 + 생성 804 + 실행 5 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "764", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.890", "retry_count": "1", "latency_ms": "1020"}
- 결과: 47행, 컬럼 name, price, rated_power, certification, has_16pin, pcie_8pin_count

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
  "name": "GIGABYTE UD1000GM PG5 GOLD",
  "price": 187000,
  "rated_power": 1000,
  "certification": "80PLUS GOLD",
  "has_16pin": true,
  "pcie_8pin_count": 6
 },
 {
  "name": "잘만 TeraMax II 1000W 80PLUS GOLD",
  "price": 189000,
  "rated_power": 1000,
  "certification": "80PLUS GOLD",
  "has_16pin": true,
  "pcie_8pin_count": 6
 },
 {
  "name": "MSI MAG A1000GL PCIE5 GOLD",
  "price": 190000,
  "rated_power": 1000,
  "certification": "80PLUS GOLD",
  "has_16pin": true,
  "pcie_8pin_count": 6
 },
 {
  "name": "마이크로닉스 WIZMAX 1000W 80PLUS GOLD 풀모듈러 ATX3.1",
  "price": 191000,
  "rated_power": 1000,
  "certification": "80PLUS GOLD",
  "has_16pin": true,
  "pcie_8pin_count": 6
 },
 {
  "name": "쿨러마스터 MWE GOLD V2 1050W ATX3.0",
  "price": 193000,
  "rated_power": 1050,
  "certification": "80PLUS GOLD",
  "has_16pin": true,
  "pcie_8pin_count": 8
 }
]
```

</details>

<details><summary><b>N37</b> 모니터 브랜드별 평균 가격 — pass · 결과 표 13개</summary>

- 의도: 처음 보는 조회 질문 (일반화 확인)
- 요청: `{"question": "모니터 브랜드별 평균 가격", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 1.0, "model": "jev-1.14.0", "latency_ms": 195, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 866 ms = 판정 195 + 생성 655 + 실행 3 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "765", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "1.000", "retry_count": "1", "latency_ms": "856"}
- 결과: 13행, 컬럼 brand, avg_price

```sql
SELECT m.brand, AVG(m.price) AS avg_price FROM modules m JOIN monitors mo ON mo.module_id = m.module_id GROUP BY m.brand ORDER BY avg_price ASC
```

```json
[
 {
  "brand": "비트엠",
  "avg_price": 293000.0
 },
 {
  "brand": "주연테크",
  "avg_price": 297285.7143
 },
 {
  "brand": "알파스캔",
  "avg_price": 311000.0
 },
 {
  "brand": "한성컴퓨터",
  "avg_price": 327142.8571
 },
 {
  "brand": "크로스오버",
  "avg_price": 365666.6667
 }
]
```

</details>

<details><summary><b>N38</b> 소켓별 CPU 개수 — pass · 결과 표 3개</summary>

- 의도: 처음 보는 조회 질문 (일반화 확인)
- 요청: `{"question": "소켓별 CPU 개수", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.81, "model": "jev-1.14.0", "latency_ms": 184, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 976 ms = 판정 184 + 생성 781 + 실행 1 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "766", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.810", "retry_count": "1", "latency_ms": "969"}
- 결과: 3행, 컬럼 socket, cpu_count

```sql
SELECT c.socket, COUNT(*) AS cpu_count FROM modules m JOIN cpus c ON c.module_id = m.module_id GROUP BY c.socket
```

```json
[
 {
  "socket": "AM4",
  "cpu_count": 37
 },
 {
  "socket": "AM5",
  "cpu_count": 29
 },
 {
  "socket": "LGA1700",
  "cpu_count": 84
 }
]
```

</details>

<details><summary><b>N39</b> 가장 비싼 파워 — pass · 결과 표 1개</summary>

- 의도: 처음 보는 조회 질문 (일반화 확인)
- 요청: `{"question": "가장 비싼 파워", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.77, "model": "jev-1.14.0", "latency_ms": 183, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1006 ms = 판정 183 + 생성 806 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "767", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.770", "retry_count": "1", "latency_ms": "994"}
- 결과: 1행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, rated_power, has_16pin, pcie_8pin_count, certification, form_factor

```sql
SELECT m.*, p.rated_power, p.has_16pin, p.pcie_8pin_count, p.certification, p.form_factor FROM modules m JOIN power p ON p.module_id = m.module_id ORDER BY m.price DESC LIMIT 1
```

```json
[
 {
  "module_id": 656,
  "category_id": 5,
  "name": "Corsair AX1600i",
  "brand": "Corsair",
  "price": 517000,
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

<details><summary><b>N40</b> 100만원 넘는 그래픽카드 — pass · 결과 표 49개</summary>

- 의도: 처음 보는 조회 질문 (일반화 확인)
- 요청: `{"question": "100만원 넘는 그래픽카드", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.99, "model": "jev-1.14.0", "latency_ms": 180, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 983 ms = 판정 180 + 생성 773 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "768", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.990", "retry_count": "1", "latency_ms": "958"}
- 결과: 49행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, g.chipset, g.memory_type, g.memory_capacity, g.length_mm, g.recommended_power, g.uses_16pin, g.pcie_8pin_count, g.ports FROM modules m JOIN graphic_cards g ON g.module_id = m.module_id WHERE m.price > 1000000 ORDER BY m.performance_score DESC, m.price ASC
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

<details><summary><b>B01</b> 120만원으로 배그 돌릴 컴퓨터 맞춰줘 — pass · 결과 표 6개</summary>

- 의도: 처음 보는 견적 질문 (일반화 확인)
- 요청: `{"question": "120만원으로 배그 돌릴 컴퓨터 맞춰줘", "userId": 2}`
- 판정: {"status": "judged", "verdict": "recommendation", "confidence": 0.99, "model": "jev-1.14.0", "latency_ms": 186, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1525 ms = 판정 186 + 생성 1311 + 실행 14 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "769", "user_id": "2", "status": "SUCCESS", "verdict": "recommendation", "verdict_confidence": "0.990", "retry_count": "1", "latency_ms": "1513"}
- 결과: 6행, 컬럼 category_name, module_id, category_id, name, brand, price, performance_score, image_url, total_price

```sql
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
  "total_price": 1229000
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
  "total_price": 1229000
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
  "total_price": 1229000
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
  "total_price": 1229000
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
  "total_price": 1229000
 }
]
```

</details>

<details><summary><b>B02</b> 70만원 이하 사무용 PC 견적, 그래픽카드 없이 — pass · 결과 표 5개</summary>

- 의도: 처음 보는 견적 질문 (일반화 확인)
- 요청: `{"question": "70만원 이하 사무용 PC 견적, 그래픽카드 없이", "userId": 2}`
- 판정: {"status": "judged", "verdict": "recommendation", "confidence": 0.95, "model": "jev-1.14.0", "latency_ms": 184, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1218 ms = 판정 184 + 생성 1016 + 실행 4 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "770", "user_id": "2", "status": "SUCCESS", "verdict": "recommendation", "verdict_confidence": "0.950", "retry_count": "1", "latency_ms": "1206"}
- 결과: 5행, 컬럼 category_name, module_id, category_id, name, brand, price, performance_score, image_url, total_price

```sql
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
  "total_price": 508000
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
  "total_price": 508000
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
  "total_price": 508000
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
  "total_price": 508000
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
  "total_price": 508000
 }
]
```

</details>

<details><summary><b>B03</b> 250만원 정도로 영상편집용 컴퓨터 맞춰줘 — pass · 결과 표 6개</summary>

- 의도: 처음 보는 견적 질문 (일반화 확인)
- 요청: `{"question": "250만원 정도로 영상편집용 컴퓨터 맞춰줘", "userId": 2}`
- 판정: {"status": "judged", "verdict": "recommendation", "confidence": 0.99, "model": "jev-1.14.0", "latency_ms": 189, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1917 ms = 판정 189 + 생성 1710 + 실행 4 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "771", "user_id": "2", "status": "SUCCESS", "verdict": "recommendation", "verdict_confidence": "0.990", "retry_count": "1", "latency_ms": "1906"}
- 결과: 6행, 컬럼 category_name, module_id, category_id, name, brand, price, performance_score, image_url, total_price

```sql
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
  "total_price": 1693000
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
  "total_price": 1693000
 },
 {
  "category_name": "RAM",
  "module_id": 427,
  "category_id": 3,
  "name": "TeamGroup T-Force Vulcan Z DDR4-3600 CL18 32GB(16Gx2)",
  "brand": "TeamGroup",
  "price": 100000,
  "performance_score": 57600,
  "image_url": null,
  "total_price": 1693000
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
  "total_price": 1693000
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
  "total_price": 1693000
 }
]
```

</details>

<details><summary><b>B04</b> 발로란트 용도로 컴퓨터 견적 맞춰줘. — pass · 결과 표 6개</summary>

- 의도: 처음 보는 견적 질문 (일반화 확인)
- 요청: `{"question": "발로란트 용도로 컴퓨터 견적 맞춰줘.", "programs": ["발로란트"], "userId": 2}`
- 판정: {"status": "judged", "verdict": "recommendation", "confidence": 0.98, "model": "jev-1.14.0", "latency_ms": 185, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1635 ms = 판정 185 + 생성 1430 + 실행 3 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "772", "user_id": "2", "status": "SUCCESS", "verdict": "recommendation", "verdict_confidence": "0.980", "retry_count": "1", "latency_ms": "1621"}
- 결과: 6행, 컬럼 category_name, module_id, category_id, name, brand, price, performance_score, image_url, total_price

```sql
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
  "total_price": 550000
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
  "total_price": 550000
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
  "total_price": 550000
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
  "total_price": 550000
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
  "total_price": 550000
 }
]
```

</details>

<details><summary><b>B05</b> 200만원~300만원 예산으로 컴퓨터 견적 맞춰줘. — pass · 결과 표 6개</summary>

- 의도: 처음 보는 견적 질문 (일반화 확인)
- 요청: `{"question": "200만원~300만원 예산으로 컴퓨터 견적 맞춰줘.", "budgetMin": 2000000, "budgetMax": 3000000, "userId": 2}`
- 판정: {"status": "judged", "verdict": "recommendation", "confidence": 0.99, "model": "jev-1.14.0", "latency_ms": 191, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1541 ms = 판정 191 + 생성 1333 + 실행 3 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "773", "user_id": "2", "status": "SUCCESS", "verdict": "recommendation", "verdict_confidence": "0.990", "retry_count": "1", "latency_ms": "1530"}
- 결과: 6행, 컬럼 category_name, module_id, category_id, name, brand, price, performance_score, image_url, total_price

```sql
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
  "total_price": 1853000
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
  "total_price": 1853000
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
  "total_price": 1853000
 },
 {
  "category_name": "GPU",
  "module_id": 494,
  "category_id": 4,
  "name": "ASUS DUAL 지포스 RTX 4070 OC 12GB",
  "brand": "ASUS",
  "price": 815000,
  "performance_score": 27053,
  "image_url": null,
  "total_price": 1853000
 },
 {
  "category_name": "POWER",
  "module_id": 695,
  "category_id": 5,
  "name": "be quiet! STRAIGHT POWER 12 750W PLATINUM",
  "brand": "be quiet!",
  "price": 204000,
  "performance_score": 92,
  "image_url": null,
  "total_price": 1853000
 }
]
```

</details>

<details><summary><b>B06</b> 60만원으로 최대한 좋은 게임용 컴퓨터 — pass · 결과 표 4개</summary>

- 의도: 처음 보는 견적 질문 (일반화 확인)
- 요청: `{"question": "60만원으로 최대한 좋은 게임용 컴퓨터", "userId": 2}`
- 판정: {"status": "judged", "verdict": "recommendation", "confidence": 0.98, "model": "jev-1.14.0", "latency_ms": 185, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 2396 ms = 판정 185 + 생성 2187 + 실행 9 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "774", "user_id": "2", "status": "SUCCESS", "verdict": "recommendation", "verdict_confidence": "0.980", "retry_count": "1", "latency_ms": "2384"}
- 결과: 4행, 컬럼 part, module_id, category_id, name, brand, price, performance_score, image_url, total_price

```sql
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
```

```json
[
 {
  "part": "CPU",
  "module_id": 87,
  "category_id": 1,
  "name": "AMD 라이젠5 5500",
  "brand": "AMD",
  "price": 99000,
  "performance_score": 19500,
  "image_url": null,
  "total_price": 310000
 },
 {
  "part": "MAINBOARD",
  "module_id": 300,
  "category_id": 2,
  "name": "ASUS PRIME A520M-E",
  "brand": "ASUS",
  "price": 79000,
  "performance_score": null,
  "image_url": null,
  "total_price": 310000
 },
 {
  "part": "RAM",
  "module_id": 426,
  "category_id": 3,
  "name": "TeamGroup T-Force Vulcan Z DDR4-3600 CL18 16GB(8Gx2)",
  "brand": "TeamGroup",
  "price": 54000,
  "performance_score": 57600,
  "image_url": null,
  "total_price": 310000
 },
 {
  "part": "SSD",
  "module_id": 800,
  "category_id": 6,
  "name": "Crucial T500 M.2 NVMe 500GB",
  "brand": "마이크론",
  "price": 78000,
  "performance_score": 37019,
  "image_url": null,
  "total_price": 310000
 }
]
```

</details>

<details><summary><b>B07</b> AM5 기반으로 150만원 견적 짜줘 — pass · 결과 표 1개</summary>

- 의도: 처음 보는 견적 질문 (일반화 확인)
- 요청: `{"question": "AM5 기반으로 150만원 견적 짜줘", "userId": 2}`
- 판정: {"status": "judged", "verdict": "recommendation", "confidence": 0.96, "model": "jev-1.14.0", "latency_ms": 191, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1553 ms = 판정 191 + 생성 1343 + 실행 5 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "775", "user_id": "2", "status": "SUCCESS", "verdict": "recommendation", "verdict_confidence": "0.960", "retry_count": "1", "latency_ms": "1543"}
- 결과: 1행, 컬럼 category_name, module_id, category_id, name, brand, price, performance_score, image_url, total_price

```sql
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
```

```json
[
 {
  "category_name": "SSD",
  "module_id": 801,
  "category_id": 6,
  "name": "Crucial T500 M.2 NVMe 1TB",
  "brand": "마이크론",
  "price": 120000,
  "performance_score": 46270,
  "image_url": null,
  "total_price": 120000
 }
]
```

</details>

<details><summary><b>B08</b> 인텔 CPU로 100만원 컴퓨터 맞춰줘 — pass · 결과 표 1개</summary>

- 의도: 처음 보는 견적 질문 (일반화 확인)
- 요청: `{"question": "인텔 CPU로 100만원 컴퓨터 맞춰줘", "userId": 2}`
- 판정: {"status": "judged", "verdict": "recommendation", "confidence": 0.98, "model": "jev-1.14.0", "latency_ms": 196, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1509 ms = 판정 196 + 생성 1298 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "776", "user_id": "2", "status": "SUCCESS", "verdict": "recommendation", "verdict_confidence": "0.980", "retry_count": "1", "latency_ms": "1499"}
- 결과: 1행, 컬럼 category_name, module_id, category_id, name, brand, price, performance_score, image_url, total_price

```sql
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
```

```json
[
 {
  "category_name": "SSD",
  "module_id": 881,
  "category_id": 6,
  "name": "Crucial P310 M.2 NVMe 1TB",
  "brand": "마이크론",
  "price": 100000,
  "performance_score": 41638,
  "image_url": null,
  "total_price": 100000
 }
]
```

</details>

<details><summary><b>L01</b> DDR5 램 중 클럭 6000 이상 — pass · 결과 표 60개</summary>

- 의도: Level 1 보충 (7차 요구사항 반영, 실행 전 추가)
- 요청: `{"question": "DDR5 램 중 클럭 6000 이상", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.99, "model": "jev-1.14.0", "latency_ms": 181, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 933 ms = 판정 181 + 생성 722 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "777", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.990", "retry_count": "1", "latency_ms": "908"}
- 결과: 60행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, memory_spec, capacity, clock, package_count

```sql
SELECT m.*, r.memory_spec, r.capacity, r.clock, r.package_count FROM modules m JOIN rams r ON r.module_id = m.module_id WHERE r.memory_spec = 'DDR5' AND r.clock >= 6000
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

<details><summary><b>L02</b> 메모리 슬롯이 2개인 메인보드 — pass · 결과 표 30개</summary>

- 의도: Level 1 보충 (7차 요구사항 반영, 실행 전 추가)
- 요청: `{"question": "메모리 슬롯이 2개인 메인보드", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.96, "model": "jev-1.14.0", "latency_ms": 182, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 990 ms = 판정 182 + 생성 785 + 실행 1 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "778", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.960", "retry_count": "1", "latency_ms": "972"}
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

<details><summary><b>L03</b> 8코어 16스레드 CPU — pass · 결과 표 19개</summary>

- 의도: Level 1 보충 (7차 요구사항 반영, 실행 전 추가)
- 요청: `{"question": "8코어 16스레드 CPU", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.86, "model": "jev-1.14.0", "latency_ms": 182, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 787 ms = 판정 182 + 생성 587 + 실행 1 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "779", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.860", "retry_count": "1", "latency_ms": "772"}
- 결과: 19행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, cores, threads

```sql
SELECT m.*, c.cores, c.threads FROM modules m JOIN cpus c ON c.module_id = m.module_id WHERE c.cores = 8 AND c.threads = 16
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
  "image_url": null,
  "cores": 8,
  "threads": 16
 },
 {
  "module_id": 97,
  "category_id": 1,
  "name": "AMD 라이젠7 3800X",
  "brand": "AMD",
  "price": 219000,
  "performance_score": 23500,
  "image_url": null,
  "cores": 8,
  "threads": 16
 },
 {
  "module_id": 98,
  "category_id": 1,
  "name": "AMD 라이젠7 3800XT",
  "brand": "AMD",
  "price": 229000,
  "performance_score": 24000,
  "image_url": null,
  "cores": 8,
  "threads": 16
 },
 {
  "module_id": 99,
  "category_id": 1,
  "name": "AMD 라이젠7 5700",
  "brand": "AMD",
  "price": 179000,
  "performance_score": 24000,
  "image_url": null,
  "cores": 8,
  "threads": 16
 },
 {
  "module_id": 100,
  "category_id": 1,
  "name": "AMD 라이젠7 5700X",
  "brand": "AMD",
  "price": 199000,
  "performance_score": 26700,
  "image_url": null,
  "cores": 8,
  "threads": 16
 }
]
```

</details>

<details><summary><b>M01</b> 제조사별 SSD 개수 — pass · 결과 표 9개</summary>

- 의도: Level 2 보충 (7차 요구사항 반영, 실행 전 추가)
- 요청: `{"question": "제조사별 SSD 개수", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.99, "model": "jev-1.14.0", "latency_ms": 186, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 930 ms = 판정 186 + 생성 730 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "780", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.990", "retry_count": "1", "latency_ms": "921"}
- 결과: 9행, 컬럼 brand, ssd_count

```sql
SELECT m.brand, COUNT(*) AS ssd_count FROM modules m JOIN ssds s ON s.module_id = m.module_id GROUP BY m.brand
```

```json
[
 {
  "brand": "삼성전자",
  "ssd_count": 29
 },
 {
  "brand": "마이크론",
  "ssd_count": 27
 },
 {
  "brand": "SK하이닉스",
  "ssd_count": 10
 },
 {
  "brand": "Western Digital",
  "ssd_count": 22
 },
 {
  "brand": "Kingston",
  "ssd_count": 20
 }
]
```

</details>

<details><summary><b>M02</b> 칩셋별 메인보드 평균 가격 — pass · 결과 표 20개</summary>

- 의도: Level 2 보충 (7차 요구사항 반영, 실행 전 추가)
- 요청: `{"question": "칩셋별 메인보드 평균 가격", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.99, "model": "jev-1.14.0", "latency_ms": 179, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 877 ms = 판정 179 + 생성 686 + 실행 1 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "781", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.990", "retry_count": "1", "latency_ms": "869"}
- 결과: 20행, 컬럼 chipset, avg_price

```sql
SELECT mb.chipset, AVG(m.price) AS avg_price FROM modules m JOIN main_boards mb ON mb.module_id = m.module_id GROUP BY mb.chipset ORDER BY avg_price ASC
```

```json
[
 {
  "chipset": "A520",
  "avg_price": 79000.0
 },
 {
  "chipset": "B450",
  "avg_price": 94000.0
 },
 {
  "chipset": "H610",
  "avg_price": 100333.3333
 },
 {
  "chipset": "A620",
  "avg_price": 136333.3333
 },
 {
  "chipset": "B840",
  "avg_price": 149000.0
 }
]
```

</details>

<details><summary><b>M03</b> 평균 가격보다 비싼 CPU — pass · 결과 표 63개</summary>

- 의도: Level 2 보충 (7차 요구사항 반영, 실행 전 추가)
- 요청: `{"question": "평균 가격보다 비싼 CPU", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.95, "model": "jev-1.14.0", "latency_ms": 191, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1007 ms = 판정 191 + 생성 772 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "782", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.950", "retry_count": "1", "latency_ms": "967"}
- 결과: 63행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url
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
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.86, "model": "jev-1.14.0", "latency_ms": 184, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 925 ms = 판정 184 + 생성 728 + 실행 1 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "783", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.860", "retry_count": "1", "latency_ms": "915"}
- 결과: 1행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url

```sql
SELECT m.* FROM modules m JOIN rams r ON r.module_id = m.module_id ORDER BY m.price ASC LIMIT 1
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
 }
]
```

</details>

<details><summary><b>M05</b> 30만원 이하 CPU 중 코어가 가장 많은 것 — pass · 결과 표 1개</summary>

- 의도: Level 2 보충 (7차 요구사항 반영, 실행 전 추가)
- 요청: `{"question": "30만원 이하 CPU 중 코어가 가장 많은 것", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 1.0, "model": "jev-1.14.0", "latency_ms": 188, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1002 ms = 판정 188 + 생성 777 + 실행 1 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "784", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "1.000", "retry_count": "1", "latency_ms": "969"}
- 결과: 1행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, cores, threads, has_graphics

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, c.cores, c.threads, c.has_graphics FROM modules m JOIN cpus c ON c.module_id = m.module_id WHERE m.price <= 300000 ORDER BY c.cores DESC, m.performance_score DESC, m.price ASC LIMIT 1
```

```json
[
 {
  "module_id": 58,
  "category_id": 1,
  "name": "인텔 코어 i5-14600KF",
  "brand": "인텔",
  "price": 299000,
  "performance_score": 38300,
  "image_url": null,
  "cores": 14,
  "threads": 20,
  "has_graphics": false
 }
]
```

</details>

<details><summary><b>M06</b> MSI 그래픽카드 중 VRAM 16GB 이상 — pass · 결과 표 11개</summary>

- 의도: Level 2 보충 (7차 요구사항 반영, 실행 전 추가)
- 요청: `{"question": "MSI 그래픽카드 중 VRAM 16GB 이상", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.99, "model": "jev-1.14.0", "latency_ms": 188, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1116 ms = 판정 188 + 생성 806 + 실행 1 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "785", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.990", "retry_count": "1", "latency_ms": "997"}
- 결과: 11행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports

```sql
SELECT m.module_id, m.category_id, m.name, m.brand, m.price, m.performance_score, m.image_url, g.chipset, g.memory_type, g.memory_capacity, g.length_mm, g.recommended_power, g.uses_16pin, g.pcie_8pin_count, g.ports FROM modules m JOIN graphic_cards g ON g.module_id = m.module_id WHERE m.brand = 'MSI' AND g.memory_capacity >= 16 ORDER BY m.price ASC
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
  "module_id": 583,
  "category_id": 4,
  "name": "MSI 지포스 RTX 4060 Ti 벤투스 2X OC 16GB",
  "brand": "MSI",
  "price": 704000,
  "performance_score": 22822,
  "image_url": null,
  "chipset": "GeForce RTX 4060 Ti",
  "memory_type": "GDDR6",
  "memory_capacity": 16,
  "length_mm": 258,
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
  "ports": "HDMI 2.1 x1, DP 1.4a x3"
 },
 {
  "module_id": 558,
  "category_id": 4,
  "name": "MSI 지포스 RTX 4070 Ti SUPER 벤투스 3X OC 16GB",
  "brand": "MSI",
  "price": 1299000,
  "performance_score": 32272,
  "image_url": null,
  "chipset": "GeForce RTX 4070 Ti SUPER",
  "memory_type": "GDDR6X",
  "memory_capacity": 16,
  "length_mm": 313,
  "recommended_power": 700,
  "uses_16pin": true,
  "pcie_8pin_count": 2,
  "ports": "HDMI 2.1 x1, DP 1.4a x3"
 },
 {
  "module_id": 593,
  "category_id": 4,
  "name": "MSI 지포스 RTX 5070 Ti 벤투스 3X OC 16GB",
  "brand": "MSI",
  "price": 1390000,
  "performance_score": 33560,
  "image_url": null,
  "chipset": "GeForce RTX 5070 Ti",
  "memory_type": "GDDR7",
  "memory_capacity": 16,
  "length_mm": 326,
  "recommended_power": 750,
  "uses_16pin": true,
  "pcie_8pin_count": 3,
  "ports": "HDM
```

</details>

<details><summary><b>M07</b> 메모리 규격별 램 개수 — pass · 결과 표 2개</summary>

- 의도: Level 2 보충 (7차 요구사항 반영, 실행 전 추가)
- 요청: `{"question": "메모리 규격별 램 개수", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.75, "model": "jev-1.14.0", "latency_ms": 196, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1063 ms = 판정 196 + 생성 856 + 실행 1 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "786", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.750", "retry_count": "1", "latency_ms": "1056"}
- 결과: 2행, 컬럼 memory_spec, ram_count

```sql
SELECT r.memory_spec, COUNT(*) AS ram_count FROM rams r JOIN modules m ON m.module_id = r.module_id GROUP BY r.memory_spec ORDER BY ram_count DESC
```

```json
[
 {
  "memory_spec": "DDR5",
  "ram_count": 91
 },
 {
  "memory_spec": "DDR4",
  "ram_count": 59
 }
]
```

</details>

<details><summary><b>M08</b> 50만원 이상이면서 144Hz 이상인 모니터 — pass · 결과 표 49개</summary>

- 의도: Level 2 보충 (7차 요구사항 반영, 실행 전 추가)
- 요청: `{"question": "50만원 이상이면서 144Hz 이상인 모니터", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.99, "model": "jev-1.14.0", "latency_ms": 194, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 945 ms = 판정 194 + 생성 726 + 실행 1 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "787", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.990", "retry_count": "1", "latency_ms": "924"}
- 결과: 49행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, screen_size, resolution, panel_type, refresh_rate, aspect_ratio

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

<details><summary><b>M09</b> 제조사별로 가장 비싼 파워 — pass · 결과 표 16개</summary>

- 의도: Level 2 보충 (7차 요구사항 반영, 실행 전 추가)
- 요청: `{"question": "제조사별로 가장 비싼 파워", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.96, "model": "jev-1.14.0", "latency_ms": 199, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1004 ms = 판정 199 + 생성 764 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "788", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.960", "retry_count": "1", "latency_ms": "968"}
- 결과: 16행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, rated_power, has_16pin, pcie_8pin_count, certification, form_factor

```sql
SELECT m.*, p.rated_power, p.has_16pin, p.pcie_8pin_count, p.certification, p.form_factor
FROM modules m
JOIN power p ON p.module_id = m.module_id
WHERE (m.brand, m.price) IN (
    SELECT m2.brand, MAX(m2.price) AS max_price
    FROM modules m2
    JOIN power p2 ON p2.module_id = m2.module_id
    GROUP BY m2.brand
)
ORDER BY m.brand
```

```json
[
 {
  "module_id": 748,
  "category_id": 5,
  "name": "Antec NeoECO 850 GOLD",
  "brand": "Antec",
  "price": 154000,
  "performance_score": 90,
  "image_url": null,
  "rated_power": 850,
  "has_16pin": false,
  "pcie_8pin_count": 4,
  "certification": "80PLUS GOLD",
  "form_factor": "ATX"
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
  "form_factor": "ATX"
 },
 {
  "module_id": 700,
  "category_id": 5,
  "name": "be quiet! DARK POWER 13 1000W TITANIUM",
  "brand": "be quiet!",
  "price": 308000,
  "performance_score": 94,
  "image_url": null,
  "rated_power": 1000,
  "has_16pin": true,
  "pcie_8pin_count": 6,
  "certification": "80PLUS TITANIUM",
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
  "has_16pin": true,
  "pcie_8pin_count": 8,
  "certification": "80PLUS TITANIUM",
  "form_factor": "ATX"
 },
 {
  "module_id": 671,
  "category_id": 5,
  "name": "FSP DAGGER PRO 850W SFX 80PLUS GOLD ATX3.0",
  "brand": "FSP",
  "price": 235000,
  "performance_score": 90,
  "image_url": null,
  "rated_power": 850,
  "has_16pin": true,
  "pcie_8pin_count": 3,
  "certification": "80PLUS GOLD",
  "form_factor": "SFX"
 }
]
```

</details>

<details><summary><b>M10</b> 카테고리별 부품 수 — pass · 결과 표 8개</summary>

- 의도: Level 2 보충 (7차 요구사항 반영, 실행 전 추가)
- 요청: `{"question": "카테고리별 부품 수", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.98, "model": "jev-1.14.0", "latency_ms": 191, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1021 ms = 판정 191 + 생성 804 + 실행 1 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "789", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.980", "retry_count": "1", "latency_ms": "999"}
- 결과: 8행, 컬럼 category_name, part_count

```sql
SELECT c.category_name, COUNT(m.module_id) AS part_count FROM categories c LEFT JOIN modules m ON m.category_id = c.category_id GROUP BY c.category_name ORDER BY c.category_name
```

```json
[
 {
  "category_name": "CPU",
  "part_count": 150
 },
 {
  "category_name": "GPU",
  "part_count": 150
 },
 {
  "category_name": "HDD",
  "part_count": 150
 },
 {
  "category_name": "MAINBOARD",
  "part_count": 150
 },
 {
  "category_name": "MONITOR",
  "part_count": 150
 }
]
```

</details>

<details><summary><b>M11</b> 그래픽카드 평균 가격보다 싼 것 중 VRAM 12GB 이상 — pass · 결과 표 62개</summary>

- 의도: Level 2 보충 (7차 요구사항 반영, 실행 전 추가)
- 요청: `{"question": "그래픽카드 평균 가격보다 싼 것 중 VRAM 12GB 이상", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.96, "model": "jev-1.14.0", "latency_ms": 210, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1071 ms = 판정 210 + 생성 824 + 실행 1 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "790", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.960", "retry_count": "1", "latency_ms": "1038"}
- 결과: 62행, 컬럼 module_id, category_id, name, brand, price, performance_score, image_url, memory_capacity, memory_type, chipset, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports

```sql
SELECT m.*, g.memory_capacity, g.memory_type, g.chipset, g.length_mm, g.recommended_power, g.uses_16pin, g.pcie_8pin_count, g.ports
FROM modules m
JOIN graphic_cards g ON g.module_id = m.module_id
WHERE g.memory_capacity >= 12
  AND m.price < (
    SELECT AVG(m2.price)
    FROM modules m2
    JOIN graphic_cards g2 ON g2.module_id = m2.module_id
  )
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
  "memory_capacity": 12,
  "memory_type": "GDDR6X",
  "chipset": "GeForce RTX 4070 SUPER",
  "length_mm": 301,
  "recommended_power": 650,
  "uses_16pin": true,
  "pcie_8pin_count": 2,
  "ports": "HDMI 2.1 x2, DP 1.4a x3"
 },
 {
  "module_id": 456,
  "category_id": 4,
  "name": "SAPPHIRE 라데온 RX 7800 XT PULSE 16GB",
  "brand": "SAPPHIRE",
  "price": 729000,
  "performance_score": 24482,
  "image_url": null,
  "memory_capacity": 16,
  "memory_type": "GDDR6",
  "chipset": "Radeon RX 7800 XT",
  "length_mm": 280,
  "recommended_power": 700,
  "uses_16pin": false,
  "pcie_8pin_count": 2,
  "ports": "HDMI 2.1 x2, DP 2.1 x2"
 },
 {
  "module_id": 458,
  "category_id": 4,
  "name": "GIGABYTE 지포스 RTX 3060 EAGLE OC 12GB",
  "brand": "GIGABYTE",
  "price": 421000,
  "performance_score": 17183,
  "image_url": null,
  "memory_capacity": 12,
  "memory_type": "GDDR6",
  "chipset": "GeForce RTX 3060",
  "length_mm": 244,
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
  "memory_capacity": 16,
  "memory_type": "GDDR6",
  "chipset": "GeForce RTX 4060 Ti",
  "length_mm": 295,
  "recommended_power": 550,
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
  "memory_capacity": 12,
  "memory_type": "GDDR6X",
  "chipset": "GeForce RTX 4070",
  "length_mm": 269,
  "recommended_power": 650,
  "uses_16pin": false,
  "pcie_8pin_count": 1
```

</details>
