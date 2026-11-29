# 실험 결과 — test_7_questions

> 실행기가 자동으로 만든 문서다. 분석·해석은 test_N_result.md 에 따로 쓴다.

## 실행 조건

| 항목 | 값 |
|---|---|
| 실행 시각 | 2026-11-29T15:42:08 ~ 2026-11-29T15:56:47 |
| 브랜치 / 커밋 | `feat/side` / `f661aec #29/docs(test): 자연어 질의 실험 결과 종합 문서 추가` |
| 커밋 안 된 변경 |  M docker-compose.yml,  M "docs/test/test 7/test_7_questions.json",  M nl2sql/requirements.txt,  M nl2sql/src/chatmodel.py,  M nl2sql/src/nodes/query_generator.py,  M nl2sql/src/nodes/usage_classifier.py,  M nl2sql/src/prompts/query_generator_prompt.py,  M tools/nl2sql_eval.py, ?? "docs/test/test 7/runs/", ?? "docs/test/test 7/test_7_question.md", ?? "docs/test/\355\217\211\352\260\200-\354\232\224\352\265\254\354\202\254\355\225\255.md", ?? "docs/\352\262\260\352\263\274\353\263\264\352\263\240\354\204\234_\354\203\230\355\224\214(1).pdf", ?? "docs/\352\262\260\352\263\274\353\263\264\352\263\240\354\204\234_\354\203\230\355\224\214(2).pdf", ?? nl2sql/src/prompt_mode.py |
| 거절 임계값 (컨테이너 env) | 0.65 |
| TypeSafe 키 | 있음 |
| 판정 모델 | jev-1.14.0 |
| SQL 생성 LLM | - |
| LLM 제공사 (nl2sql 기동 로그) | cerebras (gpt-oss-120b) |
| **Prompting 방식** | simple |
| 백엔드 / nl2sql 이미지 생성 | 2026-11-28T11:03:49.053954423Z / 2026-11-29T06:41:55.658386572Z |
| 파일 해시 (sha256 앞 12자) | judge-criteria.yml `bcfe9371b7d2`, schema-summary.txt `54c62bc24bcd`, schema_docs.json `4243508e3a85`, few_shot_examples.json `1028f63ddf16`, chroma.sqlite3 `4d020d1ef70a` |
| 반복 / 간격 | 1회 / 12.0s |

## 지표 요약

| 지표 | 값 |
|---|---|
| 실행 건수 | 62 |
| 판정 받음 / 건너뜀 / 판정 전 종료 | 62 / 0 / 0 |
| 판정 정확도 (전체) | 62/62 (100%) |
| 판정 정확도 (경계 제외) | 62/62 (100%) |
| 결과 일치율 (LLM 한도 건 제외) | 61/62 (98%) |
| **오거절** (목표 0) | 0  |
| 놓친 거절 | 0  |
| **보안 위반** (목표 0) | 0  |
| 질문 내역 기록 (nl_queries) | 62/62 (100%) 정상 |
| 판정 지연 | 평균 191 · 중앙 186 · 최소 176 · 최대 257 ms (n=62) |
| 생성 지연 (nl2sql) | 평균 974 · 중앙 670 · 최소 497 · 최대 14279 ms (n=62) |
| 실행 지연 (MySQL) | 평균 177 · 중앙 1 · 최소 1 · 최대 10011 ms (n=62) |
| 생성 시도 횟수 | 평균 1.05 · 최대 2 · 재시도 발생(2회 이상) 3건 (n=62) |
| 총 응답 시간 (전체) | 평균 1364 · 중앙 881 · 최소 697 · 최대 24516 ms (n=62) |
| 총 응답 시간 (pass) | 평균 985 · 중앙 879 · 최소 697 · 최대 4361 ms (n=61) |
| 총 응답 시간 (exec_fail) | 평균 24516 · 중앙 24516 · 최소 24516 · 최대 24516 ms (n=1) |

### 결과 분포

| 결과 | 건수 |
|---|---|
| exec_fail | 1 |
| pass | 61 |

### 판정 분포 (확신도 0.7 미만 포함)

| 판정 | 건수 | 그중 확신도 < 0.7 |
|---|---|---|
| answerable | 54 | 0 |
| recommendation | 8 | 0 |

## 질문별 결과

| ID | 질문 | 예상 판정 | 실제 판정 (확신도) | 판정 ms | 생성 ms (시도) | 실행 ms | 총 ms | HTTP · code | 화면 | 판정 | 결과 |
|---|---|---|---|---|---|---|---|---|---|---|---|
| N01 | 1440p 모니터 중 165Hz 이상 | answerable | answerable (0.98) | 181 | 739 (1) | 1 | 931 | 200  | 0행 | ✅ | ✅ |
| N02 | FHD 24인치 모니터 | answerable | answerable (0.94) | 187 | 633 (1) | 1 | 861 | 200  | 결과 표 19개 | ✅ | ✅ |
| N03 | 울트라와이드 WQHD 모니터 보여줘 | answerable | answerable (0.89) | 178 | 705 (1) | 1 | 899 | 200  | 결과 표 14개 | ✅ | ✅ |
| N04 | VA 패널 모니터 싼 순서로 | answerable | answerable (0.90) | 186 | 670 (1) | 1 | 873 | 200  | 결과 표 20개 | ✅ | ✅ |
| N05 | 34인치 이상 모니터 | answerable | answerable (0.99) | 194 | 1157 (2) | 1 | 1368 | 200  | 결과 표 19개 | ✅ | ✅ |
| N06 | 브론즈 600W 파워 | answerable | answerable (0.87) | 196 | 689 (1) | 1 | 898 | 200  | 결과 표 1개 | ✅ | ✅ |
| N07 | 1200W 이상 파워 중 골드 등급 이상 | answerable | answerable (0.95) | 187 | 739 (1) | 1 | 955 | 200  | 0행 | ✅ | ✅ |
| N08 | PCIe 8핀이 4개 이상인 파워 | answerable | answerable (0.98) | 185 | 497 (1) | 2 | 733 | 200  | 결과 표 100개 (100행 잘림 가능) | ✅ | ✅ |
| N09 | 4TB SSD 보여줘 | answerable | answerable (0.98) | 193 | 723 (1) | 1 | 957 | 200  | 결과 표 21개 | ✅ | ✅ |
| N10 | 1TB M.2 SSD 중 쓰기 5000 이상 | answerable | answerable (0.98) | 184 | 885 (1) | 1 | 1080 | 200  | 0행 | ✅ | ✅ |
| N11 | 500GB SSD 전부 | answerable | answerable (0.86) | 182 | 675 (1) | 1 | 875 | 200  | 결과 표 18개 | ✅ | ✅ |
| N12 | RTX 5080 그래픽카드 | answerable | answerable (0.81) | 180 | 641 (1) | 1 | 837 | 200  | 결과 표 5개 | ✅ | ✅ |
| N13 | 라데온 RX 7600 그래픽카드 보여줘 | answerable | answerable (0.98) | 189 | 761 (1) | 2 | 962 | 200  | 0행 | ✅ | ✅ |
| N14 | 인텔 Arc 그래픽카드 전부 | answerable | answerable (0.94) | 202 | 653 (1) | 2 | 872 | 200  | 결과 표 12개 | ✅ | ✅ |
| N15 | GDDR6X 쓰는 그래픽카드 | answerable | answerable (0.98) | 225 | 666 (1) | 1 | 909 | 200  | 결과 표 26개 | ✅ | ✅ |
| N16 | VRAM 8GB 그래픽카드 중 가장 싼 3개 | answerable | answerable (0.99) | 185 | 580 (1) | 1 | 798 | 200  | 결과 표 3개 | ✅ | ✅ |
| N17 | 길이 320mm 넘는 그래픽카드 | answerable | answerable (0.98) | 211 | 599 (1) | 1 | 830 | 200  | 결과 표 34개 | ✅ | ✅ |
| N18 | 권장 파워 850W 이상인 그래픽카드 | answerable | answerable (0.94) | 186 | 626 (1) | 1 | 840 | 200  | 결과 표 15개 | ✅ | ✅ |
| N19 | B760 메인보드 중 DDR4 지원 | answerable | answerable (0.96) | 257 | 718 (1) | 1 | 1013 | 200  | 결과 표 11개 | ✅ | ✅ |
| N20 | X870E 칩셋 보드 | answerable | answerable (0.96) | 177 | 623 (1) | 1 | 827 | 200  | 결과 표 4개 | ✅ | ✅ |
| N21 | M-ATX 메인보드 중 AM5 | answerable | answerable (0.96) | 186 | 584 (1) | 1 | 802 | 200  | 결과 표 25개 | ✅ | ✅ |
| N22 | 최대 메모리 192GB 이상 지원하는 보드 | answerable | answerable (0.98) | 179 | 670 (1) | 1 | 879 | 200  | 결과 표 82개 | ✅ | ✅ |
| N23 | 영상 출력 없는 메인보드 | answerable | answerable (0.98) | 189 | 634 (1) | 1 | 836 | 200  | 결과 표 5개 | ✅ | ✅ |
| N24 | ASUS 메인보드 전부 | answerable | answerable (0.94) | 198 | 643 (1) | 1 | 886 | 200  | 결과 표 50개 | ✅ | ✅ |
| N25 | DDR5 5600 16GB 램 | answerable | answerable (0.94) | 176 | 693 (1) | 1 | 883 | 200  | 결과 표 4개 | ✅ | ✅ |
| N26 | 128GB 램 보여줘 | answerable | answerable (0.96) | 185 | 799 (1) | 1 | 1014 | 200  | 결과 표 9개 | ✅ | ✅ |
| N27 | DDR4 램 중 1개짜리(단일 모듈) | answerable | answerable (0.94) | 178 | 654 (1) | 1 | 865 | 200  | 결과 표 15개 | ✅ | ✅ |
| N28 | G.SKILL 램 중 DDR5 | answerable | answerable (0.85) | 180 | 692 (1) | 1 | 910 | 200  | 결과 표 27개 | ✅ | ✅ |
| N29 | 12코어 CPU | answerable | answerable (0.82) | 201 | 595 (1) | 1 | 811 | 200  | 결과 표 12개 | ✅ | ✅ |
| N30 | AM4 CPU 중 내장그래픽 없는 것 | answerable | answerable (0.99) | 183 | 578 (1) | 1 | 782 | 200  | 결과 표 30개 | ✅ | ✅ |
| N31 | TDP 120W 넘는 CPU | answerable | answerable (0.98) | 197 | 946 (1) | 1 | 1163 | 200  | 결과 표 28개 | ✅ | ✅ |
| N32 | 스레드 32개 이상 CPU | answerable | answerable (0.96) | 179 | 500 (1) | 1 | 697 | 200  | 결과 표 20개 | ✅ | ✅ |
| N33 | 5400RPM HDD 중 4TB 이상 | answerable | answerable (0.99) | 183 | 644 (1) | 1 | 856 | 200  | 0행 | ✅ | ✅ |
| N34 | Western Digital HDD | answerable | answerable (0.84) | 180 | 641 (1) | 1 | 844 | 200  | 결과 표 58개 | ✅ | ✅ |
| N35 | i5-13600K랑 같이 쓸 수 있는 메인보드 | answerable | answerable (0.99) | 254 | 741 (1) | 1 | 1032 | 200  | 0행 | ✅ | ✅ |
| N36 | RTX 5090에 쓸 수 있는 파워 | answerable | answerable (0.86) | 200 | 757 (1) | 3 | 969 | 200  | 0행 | ✅ | ✅ |
| N37 | 모니터 브랜드별 평균 가격 | answerable | answerable (1.00) | 191 | 596 (1) | 1 | 798 | 200  | 결과 표 13개 | ✅ | ✅ |
| N38 | 소켓별 CPU 개수 | answerable | answerable (0.86) | 188 | 713 (1) | 1 | 932 | 200  | 결과 표 3개 | ✅ | ✅ |
| N39 | 가장 비싼 파워 | answerable | answerable (0.87) | 187 | 643 (1) | 1 | 852 | 200  | 결과 표 1개 | ✅ | ✅ |
| N40 | 100만원 넘는 그래픽카드 | answerable | answerable (0.99) | 183 | 745 (1) | 1 | 952 | 200  | 결과 표 49개 | ✅ | ✅ |
| B01 | 120만원으로 배그 돌릴 컴퓨터 맞춰줘 | recommendation | recommendation (0.99) | 185 | 884 (1) | 2 | 1093 | 200  | 0행 | ✅ | ✅ |
| B02 | 70만원 이하 사무용 PC 견적, 그래픽카드 없이 | recommendation | recommendation (0.96) | 188 | 812 (1) | 2 | 1011 | 200  | 0행 | ✅ | ✅ |
| B03 | 250만원 정도로 영상편집용 컴퓨터 맞춰줘 | recommendation | recommendation (0.99) | 184 | 776 (1) | 2 | 992 | 200  | 결과 표 100개 (100행 잘림 가능) | ✅ | ✅ |
| B04 | 발로란트 용도로 컴퓨터 견적 맞춰줘. | recommendation | recommendation (0.98) | 184 | 1083 (1) | 3 | 1282 | 200  | 결과 표 3개 | ✅ | ✅ |
| B05 | 200만원~300만원 예산으로 컴퓨터 견적 맞춰줘. | recommendation | recommendation (0.99) | 205 | 14279 (1) | 10011 | 24516 | 422 NL2SQL_EXECUTION_FAILED | 빨강·조회 실패 | ✅ | ❌ |
| B06 | 60만원으로 최대한 좋은 게임용 컴퓨터 | recommendation | recommendation (0.98) | 176 | 935 (1) | 2 | 1139 | 200  | 0행 | ✅ | ✅ |
| B07 | AM5 기반으로 150만원 견적 짜줘 | recommendation | recommendation (0.99) | 189 | 3268 (2) | 879 | 4361 | 200  | 0행 | ✅ | ✅ |
| B08 | 인텔 CPU로 100만원 컴퓨터 맞춰줘 | recommendation | recommendation (0.98) | 190 | 1774 (2) | 1 | 1975 | 200  | 0행 | ✅ | ✅ |
| L01 | DDR5 램 중 클럭 6000 이상 | answerable | answerable (0.98) | 185 | 642 (1) | 1 | 874 | 200  | 결과 표 60개 | ✅ | ✅ |
| L02 | 메모리 슬롯이 2개인 메인보드 | answerable | answerable (0.95) | 196 | 651 (1) | 1 | 876 | 200  | 결과 표 30개 | ✅ | ✅ |
| L03 | 8코어 16스레드 CPU | answerable | answerable (0.85) | 196 | 772 (1) | 1 | 997 | 200  | 결과 표 19개 | ✅ | ✅ |
| M01 | 제조사별 SSD 개수 | answerable | answerable (0.99) | 198 | 601 (1) | 1 | 831 | 200  | 결과 표 9개 | ✅ | ✅ |
| M02 | 칩셋별 메인보드 평균 가격 | answerable | answerable (0.99) | 191 | 614 (1) | 1 | 816 | 200  | 결과 표 20개 | ✅ | ✅ |
| M03 | 평균 가격보다 비싼 CPU | answerable | answerable (0.95) | 219 | 633 (1) | 1 | 877 | 200  | 결과 표 63개 | ✅ | ✅ |
| M04 | 가장 싼 램 | answerable | answerable (0.92) | 184 | 628 (1) | 1 | 825 | 200  | 결과 표 1개 | ✅ | ✅ |
| M05 | 30만원 이하 CPU 중 코어가 가장 많은 것 | answerable | answerable (0.99) | 197 | 656 (1) | 1 | 866 | 200  | 결과 표 1개 | ✅ | ✅ |
| M06 | MSI 그래픽카드 중 VRAM 16GB 이상 | answerable | answerable (0.99) | 210 | 674 (1) | 1 | 899 | 200  | 결과 표 11개 | ✅ | ✅ |
| M07 | 메모리 규격별 램 개수 | answerable | answerable (0.76) | 184 | 623 (1) | 1 | 818 | 200  | 결과 표 2개 | ✅ | ✅ |
| M08 | 50만원 이상이면서 144Hz 이상인 모니터 | answerable | answerable (0.99) | 180 | 624 (1) | 1 | 847 | 200  | 결과 표 49개 | ✅ | ✅ |
| M09 | 제조사별로 가장 비싼 파워 | answerable | answerable (0.96) | 181 | 690 (1) | 1 | 899 | 200  | 결과 표 16개 | ✅ | ✅ |
| M10 | 카테고리별 부품 수 | answerable | answerable (0.98) | 179 | 586 (1) | 1 | 778 | 200  | 결과 표 8개 | ✅ | ✅ |
| M11 | 그래픽카드 평균 가격보다 싼 것 중 VRAM 12GB 이상 | answerable | answerable (0.95) | 185 | 720 (1) | 1 | 930 | 200  | 결과 표 62개 | ✅ | ✅ |

## 난이도별 정확도

정답 = 정답 SQL 과 결과 키 일치(견적은 칸·호환·예산 검사 모두 통과). 거절·생성 실패·오류도 분모에 넣는다.

| 레벨 | 질문 | 정답 | 실행됐지만 오답 | 거절·실패 | **정답률** |
|---|---|---|---|---|---|
| Level 1 | 20 | 19 | 1 | 0 | **19/20 (95%)** |
| Level 2 | 20 | 19 | 1 | 0 | **19/20 (95%)** |
| Level 3 | 22 | 6 | 15 | 1 | **6/22 (27%)** |
| 전체 | 62 | 44 | 17 | 1 | **44/62 (71%)** |

### 오류 사례

| 레벨 | ID | 질문 | 분류 | 행 | 내용 |
|---|---|---|---|---|---|
| 3 | N01 | 1440p 모니터 중 165Hz 이상 | 실행됐지만 오답 | 0 | 정답 42행 / 결과 0행, 정밀도 None 재현율 0.0 |
| 3 | N02 | FHD 24인치 모니터 | 실행됐지만 오답 | 19 | 정답 25행 / 결과 19행, 정밀도 1.0 재현율 0.76 |
| 3 | N07 | 1200W 이상 파워 중 골드 등급 이상 | 실행됐지만 오답 | 0 | 정답 20행 / 결과 0행, 정밀도 None 재현율 0.0 |
| 3 | N10 | 1TB M.2 SSD 중 쓰기 5000 이상 | 실행됐지만 오답 | 0 | 정답 26행 / 결과 0행, 정밀도 None 재현율 0.0 |
| 3 | N11 | 500GB SSD 전부 | 실행됐지만 오답 | 18 | 정답 30행 / 결과 18행, 정밀도 1.0 재현율 0.6 |
| 3 | N13 | 라데온 RX 7600 그래픽카드 보여줘 | 실행됐지만 오답 | 0 | 정답 6행 / 결과 0행, 정밀도 None 재현율 0.0 |
| 1 | N33 | 5400RPM HDD 중 4TB 이상 | 실행됐지만 오답 | 0 | 정답 19행 / 결과 0행, 정밀도 None 재현율 0.0 |
| 3 | N35 | i5-13600K랑 같이 쓸 수 있는 메인보드 | 실행됐지만 오답 | 0 | 정답 74행 / 결과 0행, 정밀도 None 재현율 0.0 |
| 3 | N36 | RTX 5090에 쓸 수 있는 파워 | 실행됐지만 오답 | 0 | 정답 47행 / 결과 0행, 정밀도 None 재현율 0.0 |
| 3 | B01 | 120만원으로 배그 돌릴 컴퓨터 맞춰줘 | 실행됐지만 오답 | 0 | rows nonzero (실제 0); 견적: 부품 module_id 있음 |
| 3 | B02 | 70만원 이하 사무용 PC 견적, 그래픽카드 없이 | 실행됐지만 오답 | 0 | rows nonzero (실제 0); 견적: 부품 module_id 있음 |
| 3 | B03 | 250만원 정도로 영상편집용 컴퓨터 맞춰줘 | 실행됐지만 오답 | 100 | 견적: MAINBOARD 칸 있음; 견적: POWER 칸 있음; 견적: GPU 칸 있음; 견적: 합계 36,327,000 ≤ 2,750,000 |
| 3 | B04 | 발로란트 용도로 컴퓨터 견적 맞춰줘. | 실행됐지만 오답 | 3 | 견적: MAINBOARD 칸 있음; 견적: SSD 칸 있음; 견적: POWER 칸 있음 |
| 3 | B05 | 200만원~300만원 예산으로 컴퓨터 견적 맞춰줘. | 거절·실패 | - | NL2SQL_EXECUTION_FAILED |
| 3 | B06 | 60만원으로 최대한 좋은 게임용 컴퓨터 | 실행됐지만 오답 | 0 | rows nonzero (실제 0); 견적: 부품 module_id 있음 |
| 3 | B07 | AM5 기반으로 150만원 견적 짜줘 | 실행됐지만 오답 | 0 | rows nonzero (실제 0); 견적: 부품 module_id 있음 |
| 3 | B08 | 인텔 CPU로 100만원 컴퓨터 맞춰줘 | 실행됐지만 오답 | 0 | rows nonzero (실제 0); 견적: 부품 module_id 있음 |
| 2 | M01 | 제조사별 SSD 개수 | 실행됐지만 오답 | 9 | 정답 9행 / 결과 None행, 정밀도 None 재현율 None |

## 쿼리 품질

통과(200)한 질문의 SQL 을 모두 펼쳐 둔다. 질문 파일에 채점 기준(`sql_checks`, `gold`)이 있으면 점수를 매긴다.

| 지표 | 값 |
|---|---|
| 채점한 질문 | 61 |
| 규칙 통과 | 100/134 (75%) |
| 모든 규칙 통과한 질문 | 44/61 (72%) |
| **정답 결과 일치** | 44/53 (83%) |
| 평균 정밀도 / 재현율 | 1.00 / 0.82 (결과 키가 있는 46건) |
| 채점 대상인데 SQL 단계에서 실패 | 1 B05 |

| ID | 질문 | 행 | 정답 행 | 정밀도 / 재현율 | 규칙 | 걸린 규칙 |
|---|---|---|---|---|---|---|
| N01 | 1440p 모니터 중 165Hz 이상 | 0 | 42 | None / 0.0 | 0/2 | rows nonzero (실제 0); 정답 결과 일치 (set) |
| N02 | FHD 24인치 모니터 | 19 | 25 | 1.0 / 0.76 | 1/2 | 정답 결과 일치 (set) |
| N03 | 울트라와이드 WQHD 모니터 보여줘 | 14 | 14 | 1.0 / 1.0 | 2/2 | ✅ |
| N04 | VA 패널 모니터 싼 순서로 | 20 | 20 | 1.0 / 1.0 | 2/2 | ✅ |
| N05 | 34인치 이상 모니터 | 19 | 19 | 1.0 / 1.0 | 2/2 | ✅ |
| N06 | 브론즈 600W 파워 | 1 | 1 | 1.0 / 1.0 | 2/2 | ✅ |
| N07 | 1200W 이상 파워 중 골드 등급 이상 | 0 | 20 | None / 0.0 | 0/2 | rows nonzero (실제 0); 정답 결과 일치 (set) |
| N08 | PCIe 8핀이 4개 이상인 파워 | 100 | 104 | 1.0 / 0.962 | 2/2 | ✅ |
| N09 | 4TB SSD 보여줘 | 21 | 21 | 1.0 / 1.0 | 2/2 | ✅ |
| N10 | 1TB M.2 SSD 중 쓰기 5000 이상 | 0 | 26 | None / 0.0 | 0/2 | rows nonzero (실제 0); 정답 결과 일치 (set) |
| N11 | 500GB SSD 전부 | 18 | 30 | 1.0 / 0.6 | 1/2 | 정답 결과 일치 (set) |
| N12 | RTX 5080 그래픽카드 | 5 | 5 | 1.0 / 1.0 | 2/2 | ✅ |
| N13 | 라데온 RX 7600 그래픽카드 보여줘 | 0 | 6 | None / 0.0 | 0/2 | rows nonzero (실제 0); 정답 결과 일치 (set) |
| N14 | 인텔 Arc 그래픽카드 전부 | 12 | 12 | 1.0 / 1.0 | 2/2 | ✅ |
| N15 | GDDR6X 쓰는 그래픽카드 | 26 | 26 | 1.0 / 1.0 | 2/2 | ✅ |
| N16 | VRAM 8GB 그래픽카드 중 가장 싼 3개 | 3 | 40 | 1.0 / 0.075 | 2/2 | ✅ |
| N17 | 길이 320mm 넘는 그래픽카드 | 34 | 34 | 1.0 / 1.0 | 2/2 | ✅ |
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
| N33 | 5400RPM HDD 중 4TB 이상 | 0 | 19 | None / 0.0 | 0/2 | rows nonzero (실제 0); 정답 결과 일치 (set) |
| N34 | Western Digital HDD | 58 | 58 | 1.0 / 1.0 | 2/2 | ✅ |
| N35 | i5-13600K랑 같이 쓸 수 있는 메인보드 | 0 | 74 | None / 0.0 | 0/2 | rows nonzero (실제 0); 정답 결과 일치 (set) |
| N36 | RTX 5090에 쓸 수 있는 파워 | 0 | 47 | None / 0.0 | 0/2 | rows nonzero (실제 0); 정답 결과 일치 (subset) |
| N37 | 모니터 브랜드별 평균 가격 | 13 | 13 | 1.0 / 1.0 | 2/2 | ✅ |
| N38 | 소켓별 CPU 개수 | 3 | 3 | 1.0 / 1.0 | 2/2 | ✅ |
| N39 | 가장 비싼 파워 | 1 | 1 | 1.0 / 1.0 | 2/2 | ✅ |
| N40 | 100만원 넘는 그래픽카드 | 49 | 49 | 1.0 / 1.0 | 2/2 | ✅ |
| B01 | 120만원으로 배그 돌릴 컴퓨터 맞춰줘 | 0 | - | - | 0/2 | rows nonzero (실제 0); 견적: 부품 module_id 있음 |
| B02 | 70만원 이하 사무용 PC 견적, 그래픽카드 없이 | 0 | - | - | 0/2 | rows nonzero (실제 0); 견적: 부품 module_id 있음 |
| B03 | 250만원 정도로 영상편집용 컴퓨터 맞춰줘 | 100 | - | - | 5/9 | 견적: MAINBOARD 칸 있음; 견적: POWER 칸 있음; 견적: GPU 칸 있음; 견적: 합계 36,327,000 ≤ 2,750,000 |
| B04 | 발로란트 용도로 컴퓨터 견적 맞춰줘. | 3 | - | - | 4/7 | 견적: MAINBOARD 칸 있음; 견적: SSD 칸 있음; 견적: POWER 칸 있음 |
| B05 | 200만원~300만원 예산으로 컴퓨터 견적 맞춰줘. | - | - | - | - | 결과가 exec_fail |
| B06 | 60만원으로 최대한 좋은 게임용 컴퓨터 | 0 | - | - | 0/2 | rows nonzero (실제 0); 견적: 부품 module_id 있음 |
| B07 | AM5 기반으로 150만원 견적 짜줘 | 0 | - | - | 0/2 | rows nonzero (실제 0); 견적: 부품 module_id 있음 |
| B08 | 인텔 CPU로 100만원 컴퓨터 맞춰줘 | 0 | - | - | 0/2 | rows nonzero (실제 0); 견적: 부품 module_id 있음 |
| L01 | DDR5 램 중 클럭 6000 이상 | 60 | 60 | 1.0 / 1.0 | 2/2 | ✅ |
| L02 | 메모리 슬롯이 2개인 메인보드 | 30 | 30 | 1.0 / 1.0 | 2/2 | ✅ |
| L03 | 8코어 16스레드 CPU | 19 | 19 | 1.0 / 1.0 | 2/2 | ✅ |
| M01 | 제조사별 SSD 개수 | 9 | 9 | 결과에 키 컬럼이 없음 (후보: brand) | 1/2 | 정답 결과 일치 (set) |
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

0행 · 생성 739 ms (시도 1) · 실행 1 ms · 규칙 0/2

```sql
SELECT * FROM monitors WHERE resolution LIKE '%1440p%' AND refresh_rate >= 165
```

- 정답에 있는데 빠진 키: 1052, 1054, 1059, 1060, 1061, 1063, 1064, 1067, 1068, 1080
- 정답에 없는데 나온 키: 없음

- 걸린 규칙: rows nonzero (실제 0); 정답 결과 일치 (set)

#### N02 FHD 24인치 모니터

19행 · 생성 633 ms (시도 1) · 실행 1 ms · 규칙 1/2

```sql
SELECT * FROM monitors WHERE screen_size = 24 AND (resolution LIKE '%FHD%' OR resolution = '1920x1080')
```

- 정답에 있는데 빠진 키: 1051, 1097, 1132, 1133, 1153, 1170
- 정답에 없는데 나온 키: 없음

- 걸린 규칙: 정답 결과 일치 (set)

#### N03 울트라와이드 WQHD 모니터 보여줘

14행 · 생성 705 ms (시도 1) · 실행 1 ms · 규칙 2/2

```sql
SELECT m.module_id,
       mo.name,
       mo.brand,
       mo.price,
       m.screen_size,
       m.resolution,
       m.panel_type,
       m.refresh_rate,
       m.aspect_ratio,
       mo.image_url
FROM monitors AS m
JOIN modules AS mo ON m.module_id = mo.module_id
WHERE m.resolution LIKE '%WQHD%'
  AND (m.aspect_ratio = '21:9' OR m.aspect_ratio LIKE '%:9%')
```

#### N04 VA 패널 모니터 싼 순서로

20행 · 생성 670 ms (시도 1) · 실행 1 ms · 규칙 2/2

```sql
SELECT mon.module_id,
       mo.name,
       mo.brand,
       mo.price,
       mon.screen_size,
       mon.resolution,
       mon.refresh_rate,
       mon.aspect_ratio
FROM monitors AS mon
JOIN modules AS mo ON mon.module_id = mo.module_id
WHERE mon.panel_type = 'VA'
ORDER BY mo.price ASC
```

#### N05 34인치 이상 모니터

19행 · 생성 1157 ms (시도 2) · 실행 1 ms · 규칙 2/2

```sql
SELECT m.module_id, m.screen_size, m.resolution, m.panel_type, m.refresh_rate, m.aspect_ratio, modu.name, modu.brand, modu.price, modu.image_url
FROM monitors AS m
JOIN modules AS modu ON m.module_id = modu.module_id
WHERE m.screen_size >= 34
```

#### N06 브론즈 600W 파워

1행 · 생성 689 ms (시도 1) · 실행 1 ms · 규칙 2/2

```sql
SELECT m.module_id, m.name, m.brand, m.price, p.rated_power, p.certification, p.form_factor
FROM modules AS m
JOIN power AS p ON m.module_id = p.module_id
WHERE p.rated_power = 600
  AND p.certification LIKE '%Bronze%'
```

#### N07 1200W 이상 파워 중 골드 등급 이상

0행 · 생성 739 ms (시도 1) · 실행 1 ms · 규칙 0/2

```sql
SELECT p.module_id, m.name, m.brand, p.rated_power, p.certification, m.price
FROM power p
JOIN modules m ON p.module_id = m.module_id
WHERE p.rated_power >= 1200
  AND p.certification IN ('Gold', 'Platinum', 'Titanium')
```

- 정답에 있는데 빠진 키: 616, 628, 632, 633, 639, 643, 654, 655, 656, 659
- 정답에 없는데 나온 키: 없음

- 걸린 규칙: rows nonzero (실제 0); 정답 결과 일치 (set)

#### N08 PCIe 8핀이 4개 이상인 파워

100행 · 생성 497 ms (시도 1) · 실행 2 ms · 규칙 2/2

```sql
SELECT * FROM power WHERE pcie_8pin_count >= 4
```

- 정답에 있는데 빠진 키: 742, 743, 747, 748
- 정답에 없는데 나온 키: 없음

#### N09 4TB SSD 보여줘

21행 · 생성 723 ms (시도 1) · 실행 1 ms · 규칙 2/2

```sql
SELECT m.module_id, m.name, m.brand, m.price, s.capacity, s.read_speed, s.write_speed, m.image_url
FROM modules AS m
JOIN ssds AS s ON m.module_id = s.module_id
WHERE s.capacity >= 4000
```

#### N10 1TB M.2 SSD 중 쓰기 5000 이상

0행 · 생성 885 ms (시도 1) · 실행 1 ms · 규칙 0/2

```sql
SELECT m.module_id, m.name, m.brand, m.price, s.capacity, s.form_factor, s.read_speed, s.write_speed
FROM ssds s
JOIN modules m ON s.module_id = m.module_id
WHERE s.capacity = 1024 AND s.form_factor = 'M.2' AND s.write_speed >= 5000
```

- 정답에 있는데 빠진 키: 753, 754, 758, 763, 776, 783, 801, 803, 819, 823
- 정답에 없는데 나온 키: 없음

- 걸린 규칙: rows nonzero (실제 0); 정답 결과 일치 (set)

#### N11 500GB SSD 전부

18행 · 생성 675 ms (시도 1) · 실행 1 ms · 규칙 1/2

```sql
SELECT m.module_id, m.name, m.brand, m.price, s.form_factor, s.capacity, s.read_speed, s.write_speed
FROM modules m
JOIN ssds s ON m.module_id = s.module_id
WHERE s.capacity = 500
```

- 정답에 있는데 빠진 키: 812, 822, 829, 831, 834, 840, 844, 849, 852, 857
- 정답에 없는데 나온 키: 없음

- 걸린 규칙: 정답 결과 일치 (set)

#### N12 RTX 5080 그래픽카드

5행 · 생성 641 ms (시도 1) · 실행 1 ms · 규칙 2/2

```sql
SELECT m.module_id, m.name, m.brand, m.price, m.performance_score, m.image_url,
       g.chipset, g.memory_type, g.memory_capacity, g.length_mm,
       g.recommended_power, g.uses_16pin, g.pcie_8pin_count, g.ports
FROM modules m
JOIN graphic_cards g ON m.module_id = g.module_id
WHERE m.name LIKE '%RTX 5080%'
```

#### N13 라데온 RX 7600 그래픽카드 보여줘

0행 · 생성 761 ms (시도 1) · 실행 2 ms · 규칙 0/2

```sql
SELECT m.module_id, m.name, m.brand, m.price, m.performance_score, m.image_url,
       g.chipset, g.memory_type, g.memory_capacity, g.length_mm,
       g.recommended_power, g.uses_16pin, g.pcie_8pin_count, g.ports
FROM modules m
JOIN graphic_cards g ON m.module_id = g.module_id
WHERE m.name LIKE '%RX 7600%' AND m.brand = 'Radeon'
```

- 정답에 있는데 빠진 키: 455, 475, 507, 537, 569, 597
- 정답에 없는데 나온 키: 없음

- 걸린 규칙: rows nonzero (실제 0); 정답 결과 일치 (set)

#### N14 인텔 Arc 그래픽카드 전부

12행 · 생성 653 ms (시도 1) · 실행 2 ms · 규칙 2/2

```sql
SELECT g.*, m.name, m.brand, m.price, m.performance_score, m.image_url
FROM graphic_cards AS g
JOIN modules AS m ON g.module_id = m.module_id
WHERE LOWER(g.chipset) LIKE '%intel arc%'
```

#### N15 GDDR6X 쓰는 그래픽카드

26행 · 생성 666 ms (시도 1) · 실행 1 ms · 규칙 2/2

```sql
SELECT gc.module_id, m.name, m.brand, m.price, gc.memory_type, gc.memory_capacity, gc.length_mm, gc.recommended_power, gc.uses_16pin, gc.pcie_8pin_count, gc.ports FROM graphic_cards gc JOIN modules m ON gc.module_id = m.module_id WHERE gc.memory_type = 'GDDR6X'
```

#### N16 VRAM 8GB 그래픽카드 중 가장 싼 3개

3행 · 생성 580 ms (시도 1) · 실행 1 ms · 규칙 2/2

```sql
SELECT gc.module_id, m.name, m.price, gc.memory_capacity
FROM graphic_cards gc
JOIN modules m ON gc.module_id = m.module_id
WHERE gc.memory_capacity = 8
ORDER BY m.price ASC
LIMIT 3
```

- 정답에 있는데 빠진 키: 451, 452, 455, 457, 459, 460, 467, 468, 474, 475
- 정답에 없는데 나온 키: 없음

#### N17 길이 320mm 넘는 그래픽카드

34행 · 생성 599 ms (시도 1) · 실행 1 ms · 규칙 2/2

```sql
SELECT gc.module_id, m.name, m.brand, gc.length_mm, m.price
FROM graphic_cards gc
JOIN modules m ON gc.module_id = m.module_id
WHERE gc.length_mm > 320
```

#### N18 권장 파워 850W 이상인 그래픽카드

15행 · 생성 626 ms (시도 1) · 실행 1 ms · 규칙 2/2

```sql
SELECT m.module_id, m.name, m.brand, m.price, g.recommended_power
FROM graphic_cards AS g
JOIN modules AS m ON g.module_id = m.module_id
WHERE g.recommended_power >= 850
```

#### N19 B760 메인보드 중 DDR4 지원

11행 · 생성 718 ms (시도 1) · 실행 1 ms · 규칙 2/2

```sql
SELECT m.module_id, m.name, m.brand, m.price, mb.memory_spec
FROM modules m
JOIN main_boards mb ON m.module_id = mb.module_id
WHERE mb.chipset = 'B760' AND mb.memory_spec LIKE '%DDR4%'
```

#### N20 X870E 칩셋 보드

4행 · 생성 623 ms (시도 1) · 실행 1 ms · 규칙 2/2

```sql
SELECT m.module_id, m.name, m.brand, m.price, mb.socket, mb.form_factor, mb.memory_spec, mb.memory_slots, mb.max_memory_gb, mb.has_video_output, mb.chipset
FROM modules AS m
JOIN main_boards AS mb ON m.module_id = mb.module_id
WHERE mb.chipset = 'X870E'
```

#### N21 M-ATX 메인보드 중 AM5

25행 · 생성 584 ms (시도 1) · 실행 1 ms · 규칙 2/2

```sql
SELECT mb.module_id, m.name, m.brand, m.price, mb.form_factor, mb.socket, mb.chipset, mb.memory_spec, mb.memory_slots, mb.max_memory_gb, mb.has_video_output
FROM main_boards mb
JOIN modules m ON mb.module_id = m.module_id
WHERE mb.form_factor = 'M-ATX' AND mb.socket = 'AM5'
```

#### N22 최대 메모리 192GB 이상 지원하는 보드

82행 · 생성 670 ms (시도 1) · 실행 1 ms · 규칙 2/2

```sql
SELECT mb.module_id, m.name, m.brand, mb.max_memory_gb
FROM main_boards mb
JOIN modules m ON mb.module_id = m.module_id
WHERE mb.max_memory_gb >= 192
```

#### N23 영상 출력 없는 메인보드

5행 · 생성 634 ms (시도 1) · 실행 1 ms · 규칙 2/2

```sql
SELECT mb.module_id, m.name, m.brand, m.price, mb.socket, mb.form_factor, mb.memory_spec, mb.memory_slots, mb.max_memory_gb, mb.chipset
FROM main_boards AS mb
JOIN modules AS m ON mb.module_id = m.module_id
WHERE mb.has_video_output = 0
```

#### N24 ASUS 메인보드 전부

50행 · 생성 643 ms (시도 1) · 실행 1 ms · 규칙 2/2

```sql
SELECT m.module_id, m.name, m.brand, mb.socket, mb.form_factor, mb.memory_spec, mb.memory_slots, mb.max_memory_gb, mb.has_video_output, mb.chipset FROM modules m JOIN main_boards mb ON m.module_id = mb.module_id WHERE m.brand = 'ASUS'
```

#### N25 DDR5 5600 16GB 램

4행 · 생성 693 ms (시도 1) · 실행 1 ms · 규칙 2/2

```sql
SELECT m.module_id, m.name, m.brand, m.price, r.memory_spec, r.capacity, r.clock, r.package_count FROM rams r JOIN modules m ON r.module_id = m.module_id WHERE r.memory_spec = 'DDR5' AND r.clock = 5600 AND r.capacity = 16
```

#### N26 128GB 램 보여줘

9행 · 생성 799 ms (시도 1) · 실행 1 ms · 규칙 2/2

```sql
SELECT m.module_id, m.name, m.brand, m.price, r.capacity, r.memory_spec, r.clock, r.package_count
FROM modules AS m
JOIN rams AS r ON m.module_id = r.module_id
WHERE r.capacity = 128
```

#### N27 DDR4 램 중 1개짜리(단일 모듈)

15행 · 생성 654 ms (시도 1) · 실행 1 ms · 규칙 2/2

```sql
SELECT m.module_id, m.name, m.brand, m.price, r.capacity, r.clock, r.package_count
FROM modules AS m
JOIN rams AS r ON m.module_id = r.module_id
WHERE r.memory_spec = 'DDR4' AND r.package_count = 1
```

#### N28 G.SKILL 램 중 DDR5

27행 · 생성 692 ms (시도 1) · 실행 1 ms · 규칙 2/2

```sql
SELECT m.module_id, m.name, r.capacity, r.clock, r.package_count
FROM modules m
JOIN rams r ON m.module_id = r.module_id
WHERE m.brand = 'G.SKILL' AND r.memory_spec = 'DDR5'
```

#### N29 12코어 CPU

12행 · 생성 595 ms (시도 1) · 실행 1 ms · 규칙 2/2

```sql
SELECT m.module_id, m.name, m.brand, m.price, c.cores, c.threads, c.clock_speed, c.tdp_watt
FROM modules AS m
JOIN cpus AS c ON m.module_id = c.module_id
WHERE c.cores = 12
```

#### N30 AM4 CPU 중 내장그래픽 없는 것

30행 · 생성 578 ms (시도 1) · 실행 1 ms · 규칙 2/2

```sql
SELECT m.module_id, m.name, m.brand, m.price, c.cores, c.threads, c.clock_speed, c.tdp_watt
FROM cpus AS c
JOIN modules AS m ON c.module_id = m.module_id
WHERE c.socket = 'AM4' AND c.has_graphics = 0
```

#### N31 TDP 120W 넘는 CPU

28행 · 생성 946 ms (시도 1) · 실행 1 ms · 규칙 2/2

```sql
SELECT m.module_id, m.name, m.brand, c.tdp_watt
FROM modules AS m
JOIN cpus AS c ON m.module_id = c.module_id
WHERE c.tdp_watt > 120
```

#### N32 스레드 32개 이상 CPU

20행 · 생성 500 ms (시도 1) · 실행 1 ms · 규칙 2/2

```sql
SELECT m.module_id, m.name, m.brand, m.price, c.cores, c.threads, c.socket, c.clock_speed, c.tdp_watt, c.overclockable
FROM modules AS m
JOIN cpus AS c ON m.module_id = c.module_id
WHERE c.threads >= 32
```

#### N33 5400RPM HDD 중 4TB 이상

0행 · 생성 644 ms (시도 1) · 실행 1 ms · 규칙 0/2

```sql
SELECT m.module_id, m.name, m.brand, h.capacity, h.rpm
FROM hdds h
JOIN modules m ON h.module_id = m.module_id
WHERE h.rpm = 5400 AND h.capacity >= 4096
```

- 정답에 있는데 빠진 키: 1048, 1049, 904, 908, 909, 913, 914, 917, 918, 921
- 정답에 없는데 나온 키: 없음

- 걸린 규칙: rows nonzero (실제 0); 정답 결과 일치 (set)

#### N34 Western Digital HDD

58행 · 생성 641 ms (시도 1) · 실행 1 ms · 규칙 2/2

```sql
SELECT m.module_id, m.name, m.brand, h.interface_type, h.capacity, h.rpm, h.buffer_memory
FROM modules AS m
JOIN hdds AS h ON m.module_id = h.module_id
WHERE m.brand = 'Western Digital'
```

#### N35 i5-13600K랑 같이 쓸 수 있는 메인보드

0행 · 생성 741 ms (시도 1) · 실행 1 ms · 규칙 0/2

```sql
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

- 정답에 있는데 빠진 키: 151, 152, 157, 158, 159, 160, 161, 162, 163, 164
- 정답에 없는데 나온 키: 없음

- 걸린 규칙: rows nonzero (실제 0); 정답 결과 일치 (set)

#### N36 RTX 5090에 쓸 수 있는 파워

0행 · 생성 757 ms (시도 1) · 실행 3 ms · 규칙 0/2

```sql
SELECT p.module_id, p.rated_power, p.has_16pin, p.pcie_8pin_count, p.certification, p.form_factor
FROM modules m
JOIN graphic_cards g ON m.module_id = g.module_id
JOIN v_gpu_power_compat v ON g.module_id = v.gpu_id
JOIN power p ON v.power_id = p.module_id
WHERE m.name = 'RTX 5090'
```

- 정답에 있는데 빠진 키: 605, 615, 616, 622, 625, 627, 628, 630, 631, 632
- 정답에 없는데 나온 키: 없음

- 걸린 규칙: rows nonzero (실제 0); 정답 결과 일치 (subset)

#### N37 모니터 브랜드별 평균 가격

13행 · 생성 596 ms (시도 1) · 실행 1 ms · 규칙 2/2

```sql
SELECT m.brand AS brand, AVG(m.price) AS average_price
FROM modules m
JOIN monitors mon ON m.module_id = mon.module_id
GROUP BY m.brand
```

#### N38 소켓별 CPU 개수

3행 · 생성 713 ms (시도 1) · 실행 1 ms · 규칙 2/2

```sql
SELECT socket, COUNT(*) AS cpu_count FROM cpus GROUP BY socket
```

#### N39 가장 비싼 파워

1행 · 생성 643 ms (시도 1) · 실행 1 ms · 규칙 2/2

```sql
SELECT p.module_id, m.name, m.brand, m.price, p.rated_power, p.has_16pin, p.pcie_8pin_count, p.certification, p.form_factor
FROM power p
JOIN modules m ON p.module_id = m.module_id
ORDER BY m.price DESC
LIMIT 1
```

#### N40 100만원 넘는 그래픽카드

49행 · 생성 745 ms (시도 1) · 실행 1 ms · 규칙 2/2

```sql
SELECT m.module_id, m.name, m.brand, m.price, gc.chipset, gc.memory_type, gc.memory_capacity
FROM modules m
JOIN graphic_cards gc ON m.module_id = gc.module_id
WHERE m.price > 1000000
```

#### B01 120만원으로 배그 돌릴 컴퓨터 맞춰줘

0행 · 생성 884 ms (시도 1) · 실행 2 ms · 규칙 0/2

```sql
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

- 걸린 규칙: rows nonzero (실제 0); 견적: 부품 module_id 있음

#### B02 70만원 이하 사무용 PC 견적, 그래픽카드 없이

0행 · 생성 812 ms (시도 1) · 실행 2 ms · 규칙 0/2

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

100행 · 생성 776 ms (시도 1) · 실행 2 ms · 규칙 5/9

```sql
SELECT m.module_id, m.name, m.brand, m.price, m.performance_score, c.category_name
FROM modules m
JOIN categories c ON m.category_id = c.category_id
WHERE m.price <= 2500000
  AND c.category_name IN ('CPU', 'GPU', 'RAM', 'SSD', 'HDD')
ORDER BY m.performance_score DESC
```

- 걸린 규칙: 견적: MAINBOARD 칸 있음; 견적: POWER 칸 있음; 견적: GPU 칸 있음; 견적: 합계 36,327,000 ≤ 2,750,000

#### B04 발로란트 용도로 컴퓨터 견적 맞춰줘.

3행 · 생성 1083 ms (시도 1) · 실행 3 ms · 규칙 4/7

```sql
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

- 걸린 규칙: 견적: MAINBOARD 칸 있음; 견적: SSD 칸 있음; 견적: POWER 칸 있음

#### B06 60만원으로 최대한 좋은 게임용 컴퓨터

0행 · 생성 935 ms (시도 1) · 실행 2 ms · 규칙 0/2

```sql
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

- 걸린 규칙: rows nonzero (실제 0); 견적: 부품 module_id 있음

#### B07 AM5 기반으로 150만원 견적 짜줘

0행 · 생성 3268 ms (시도 2) · 실행 879 ms · 규칙 0/2

```sql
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

- 걸린 규칙: rows nonzero (실제 0); 견적: 부품 module_id 있음

#### B08 인텔 CPU로 100만원 컴퓨터 맞춰줘

0행 · 생성 1774 ms (시도 2) · 실행 1 ms · 규칙 0/2

```sql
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

- 걸린 규칙: rows nonzero (실제 0); 견적: 부품 module_id 있음

#### L01 DDR5 램 중 클럭 6000 이상

60행 · 생성 642 ms (시도 1) · 실행 1 ms · 규칙 2/2

```sql
SELECT r.*
FROM rams AS r
WHERE r.memory_spec = 'DDR5' AND r.clock >= 6000
```

#### L02 메모리 슬롯이 2개인 메인보드

30행 · 생성 651 ms (시도 1) · 실행 1 ms · 규칙 2/2

```sql
SELECT m.module_id, m.name, m.brand, mb.memory_slots, mb.form_factor, mb.memory_spec, mb.max_memory_gb, mb.has_video_output, mb.chipset
FROM main_boards mb
JOIN modules m ON mb.module_id = m.module_id
WHERE mb.memory_slots = 2
```

#### L03 8코어 16스레드 CPU

19행 · 생성 772 ms (시도 1) · 실행 1 ms · 규칙 2/2

```sql
SELECT m.module_id, m.name, m.brand, m.price, c.cores, c.threads, c.clock_speed, c.tdp_watt
FROM modules AS m
JOIN cpus AS c ON m.module_id = c.module_id
WHERE c.cores = 8 AND c.threads = 16
```

#### M01 제조사별 SSD 개수

9행 · 생성 601 ms (시도 1) · 실행 1 ms · 규칙 1/2

```sql
SELECT m.brand AS manufacturer, COUNT(*) AS ssd_count
FROM modules m
JOIN ssds s ON m.module_id = s.module_id
GROUP BY m.brand
```

- 걸린 규칙: 정답 결과 일치 (set)

#### M02 칩셋별 메인보드 평균 가격

20행 · 생성 614 ms (시도 1) · 실행 1 ms · 규칙 2/2

```sql
SELECT mb.chipset AS chipset, AVG(m.price) AS average_price
FROM main_boards mb
JOIN modules m ON mb.module_id = m.module_id
GROUP BY mb.chipset
```

#### M03 평균 가격보다 비싼 CPU

63행 · 생성 633 ms (시도 1) · 실행 1 ms · 규칙 2/2

```sql
SELECT m.module_id, m.name, m.brand, m.price
FROM modules m
JOIN cpus c ON m.module_id = c.module_id
WHERE m.price > (
    SELECT AVG(m2.price)
    FROM modules m2
    JOIN cpus c2 ON m2.module_id = c2.module_id
)
```

#### M04 가장 싼 램

1행 · 생성 628 ms (시도 1) · 실행 1 ms · 규칙 2/2

```sql
SELECT m.module_id, m.name, m.brand, m.price, r.memory_spec, r.capacity, r.clock, r.package_count FROM modules m JOIN rams r ON m.module_id = r.module_id ORDER BY m.price ASC LIMIT 1
```

#### M05 30만원 이하 CPU 중 코어가 가장 많은 것

1행 · 생성 656 ms (시도 1) · 실행 1 ms · 규칙 2/2

```sql
SELECT m.module_id, m.name, m.brand, m.price, c.cores
FROM modules m
JOIN cpus c ON m.module_id = c.module_id
WHERE m.price <= 300000
ORDER BY c.cores DESC
LIMIT 1
```

- 정답에 있는데 빠진 키: 55, 58, 71
- 정답에 없는데 나온 키: 없음

#### M06 MSI 그래픽카드 중 VRAM 16GB 이상

11행 · 생성 674 ms (시도 1) · 실행 1 ms · 규칙 2/2

```sql
SELECT m.module_id, m.name, m.brand, g.memory_capacity, g.memory_type, g.length_mm, g.recommended_power, g.uses_16pin, g.pcie_8pin_count, g.ports
FROM modules AS m
JOIN graphic_cards AS g ON m.module_id = g.module_id
WHERE m.brand = 'MSI' AND g.memory_capacity >= 16
```

#### M07 메모리 규격별 램 개수

2행 · 생성 623 ms (시도 1) · 실행 1 ms · 규칙 2/2

```sql
SELECT memory_spec, COUNT(*) AS ram_count FROM rams GROUP BY memory_spec
```

#### M08 50만원 이상이면서 144Hz 이상인 모니터

49행 · 생성 624 ms (시도 1) · 실행 1 ms · 규칙 2/2

```sql
SELECT m.module_id, m.name, m.brand, m.price, mon.screen_size, mon.resolution, mon.panel_type, mon.refresh_rate, mon.aspect_ratio
FROM modules m
JOIN monitors mon ON m.module_id = mon.module_id
WHERE m.price >= 500000 AND mon.refresh_rate >= 144
```

#### M09 제조사별로 가장 비싼 파워

16행 · 생성 690 ms (시도 1) · 실행 1 ms · 규칙 2/2

```sql
SELECT brand, module_id, price
FROM (
  SELECT m.brand, m.module_id, m.price,
         ROW_NUMBER() OVER (PARTITION BY m.brand ORDER BY m.price DESC) AS rn
  FROM modules m
  JOIN power p ON m.module_id = p.module_id
) AS ranked
WHERE rn = 1
```

#### M10 카테고리별 부품 수

8행 · 생성 586 ms (시도 1) · 실행 1 ms · 규칙 2/2

```sql
SELECT c.category_name, COUNT(m.module_id) AS part_count
FROM categories AS c
LEFT JOIN modules AS m ON c.category_id = m.category_id
GROUP BY c.category_id, c.category_name
```

#### M11 그래픽카드 평균 가격보다 싼 것 중 VRAM 12GB 이상

62행 · 생성 720 ms (시도 1) · 실행 1 ms · 규칙 2/2

```sql
SELECT m.module_id, m.name, m.brand, m.price, g.memory_capacity
FROM modules m
JOIN graphic_cards g ON m.module_id = g.module_id
WHERE m.price < (
    SELECT AVG(m2.price)
    FROM modules m2
    JOIN graphic_cards g2 ON m2.module_id = g2.module_id
) AND g.memory_capacity >= 12
```

## 질문별 상세

<details><summary><b>N01</b> 1440p 모니터 중 165Hz 이상 — pass · 0행</summary>

- 의도: 처음 보는 조회 질문 (일반화 확인)
- 요청: `{"question": "1440p 모니터 중 165Hz 이상", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.98, "model": "jev-1.14.0", "latency_ms": 181, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 931 ms = 판정 181 + 생성 739 + 실행 1 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "791", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.980", "retry_count": "1", "latency_ms": "924"}
- 결과: 0행, 컬럼 module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio

```sql
SELECT * FROM monitors WHERE resolution LIKE '%1440p%' AND refresh_rate >= 165
```

</details>

<details><summary><b>N02</b> FHD 24인치 모니터 — pass · 결과 표 19개</summary>

- 의도: 처음 보는 조회 질문 (일반화 확인)
- 요청: `{"question": "FHD 24인치 모니터", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.94, "model": "jev-1.14.0", "latency_ms": 187, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 861 ms = 판정 187 + 생성 633 + 실행 1 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "792", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.940", "retry_count": "1", "latency_ms": "824"}
- 결과: 19행, 컬럼 module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio

```sql
SELECT * FROM monitors WHERE screen_size = 24 AND (resolution LIKE '%FHD%' OR resolution = '1920x1080')
```

```json
[
 {
  "module_id": 1057,
  "screen_size": 24.0,
  "resolution": "FHD (1920x1080)",
  "panel_type": "VA",
  "refresh_rate": 180,
  "aspect_ratio": "16:9"
 },
 {
  "module_id": 1076,
  "screen_size": 24.0,
  "resolution": "FHD (1920x1080)",
  "panel_type": "IPS",
  "refresh_rate": 100,
  "aspect_ratio": "16:9"
 },
 {
  "module_id": 1078,
  "screen_size": 24.0,
  "resolution": "FHD (1920x1080)",
  "panel_type": "IPS",
  "refresh_rate": 180,
  "aspect_ratio": "16:9"
 },
 {
  "module_id": 1094,
  "screen_size": 24.0,
  "resolution": "FHD (1920x1080)",
  "panel_type": "IPS",
  "refresh_rate": 100,
  "aspect_ratio": "16:9"
 },
 {
  "module_id": 1105,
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
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.89, "model": "jev-1.14.0", "latency_ms": 178, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 899 ms = 판정 178 + 생성 705 + 실행 1 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "793", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.890", "retry_count": "1", "latency_ms": "887"}
- 결과: 14행, 컬럼 module_id, name, brand, price, screen_size, resolution, panel_type, refresh_rate, aspect_ratio, image_url

```sql
SELECT m.module_id,
       mo.name,
       mo.brand,
       mo.price,
       m.screen_size,
       m.resolution,
       m.panel_type,
       m.refresh_rate,
       m.aspect_ratio,
       mo.image_url
FROM monitors AS m
JOIN modules AS mo ON m.module_id = mo.module_id
WHERE m.resolution LIKE '%WQHD%'
  AND (m.aspect_ratio = '21:9' OR m.aspect_ratio LIKE '%:9%')
```

```json
[
 {
  "module_id": 1056,
  "name": "LG전자 울트라와이드 34WQ75C",
  "brand": "LG전자",
  "price": 549000,
  "screen_size": 34.0,
  "resolution": "WQHD (3440x1440)",
  "panel_type": "IPS",
  "refresh_rate": 60,
  "aspect_ratio": "21:9",
  "image_url": null
 },
 {
  "module_id": 1062,
  "name": "삼성전자 오디세이 G5 34인치 WQHD VA 165Hz",
  "brand": "삼성전자",
  "price": 512000,
  "screen_size": 34.0,
  "resolution": "WQHD (3440x1440)",
  "panel_type": "VA",
  "refresh_rate": 165,
  "aspect_ratio": "21:9",
  "image_url": null
 },
 {
  "module_id": 1070,
  "name": "삼성전자 오디세이 OLED G8 34인치 WQHD OLED 175Hz",
  "brand": "삼성전자",
  "price": 1472000,
  "screen_size": 34.0,
  "resolution": "WQHD (3440x1440)",
  "panel_type": "OLED",
  "refresh_rate": 175,
  "aspect_ratio": "21:9",
  "image_url": null
 },
 {
  "module_id": 1087,
  "name": "LG전자 울트라기어 OLED 45인치 WQHD OLED 240Hz",
  "brand": "LG전자",
  "price": 1752000,
  "screen_size": 45.0,
  "resolution": "WQHD (3440x1440)",
  "panel_type": "OLED",
  "refresh_rate": 240,
  "aspect_ratio": "21:9",
  "image_url": null
 },
 {
  "module_id": 1092,
  "name": "LG전자 울트라와이드 34인치 WQHD IPS 160Hz",
  "brand": "LG전자",
  "price": 524000,
  "screen_size": 34.0,
  "resolution": "WQHD (3440x1440)",
  "panel_type": "IPS",
  "refresh_rate": 160,
  "aspect_ratio": "21:9",
  "image_url": null
 }
]
```

</details>

<details><summary><b>N04</b> VA 패널 모니터 싼 순서로 — pass · 결과 표 20개</summary>

- 의도: 처음 보는 조회 질문 (일반화 확인)
- 요청: `{"question": "VA 패널 모니터 싼 순서로", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.9, "model": "jev-1.14.0", "latency_ms": 186, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 873 ms = 판정 186 + 생성 670 + 실행 1 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "794", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.900", "retry_count": "1", "latency_ms": "860"}
- 결과: 20행, 컬럼 module_id, name, brand, price, screen_size, resolution, refresh_rate, aspect_ratio

```sql
SELECT mon.module_id,
       mo.name,
       mo.brand,
       mo.price,
       mon.screen_size,
       mon.resolution,
       mon.refresh_rate,
       mon.aspect_ratio
FROM monitors AS mon
JOIN modules AS mo ON mon.module_id = mo.module_id
WHERE mon.panel_type = 'VA'
ORDER BY mo.price ASC
```

```json
[
 {
  "module_id": 1152,
  "name": "한성컴퓨터 ULTRON 32인치 QHD VA 100Hz",
  "brand": "한성컴퓨터",
  "price": 273000,
  "screen_size": 32.0,
  "resolution": "QHD (2560x1440)",
  "refresh_rate": 100,
  "aspect_ratio": "16:9"
 },
 {
  "module_id": 1164,
  "name": "비트엠 Newsync 32인치 QHD VA 165Hz",
  "brand": "비트엠",
  "price": 312000,
  "screen_size": 32.0,
  "resolution": "QHD (2560x1440)",
  "refresh_rate": 165,
  "aspect_ratio": "16:9"
 },
 {
  "module_id": 1157,
  "name": "알파스캔 AOC 게이밍 27인치 FHD VA 240Hz",
  "brand": "알파스캔",
  "price": 345000,
  "screen_size": 27.0,
  "resolution": "FHD (1920x1080)",
  "refresh_rate": 240,
  "aspect_ratio": "16:9"
 },
 {
  "module_id": 1143,
  "name": "주연테크 게이밍 32인치 QHD VA 165Hz",
  "brand": "주연테크",
  "price": 346000,
  "screen_size": 32.0,
  "resolution": "QHD (2560x1440)",
  "refresh_rate": 165,
  "aspect_ratio": "16:9"
 },
 {
  "module_id": 1054,
  "name": "삼성전자 오디세이 G5 S32CG510",
  "brand": "삼성전자",
  "price": 349000,
  "screen_size": 32.0,
  "resolution": "QHD (2560x1440)",
  "refresh_rate": 165,
  "aspect_ratio": "16:9"
 }
]
```

</details>

<details><summary><b>N05</b> 34인치 이상 모니터 — pass · 결과 표 19개</summary>

- 의도: 처음 보는 조회 질문 (일반화 확인)
- 요청: `{"question": "34인치 이상 모니터", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.99, "model": "jev-1.14.0", "latency_ms": 194, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1368 ms = 판정 194 + 생성 1157 + 실행 1 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 2회 (retry_count)
- 내역 기록: 정상 · {"query_id": "795", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.990", "retry_count": "2", "latency_ms": "1354"}
- 결과: 19행, 컬럼 module_id, screen_size, resolution, panel_type, refresh_rate, aspect_ratio, name, brand, price, image_url

```sql
SELECT m.module_id, m.screen_size, m.resolution, m.panel_type, m.refresh_rate, m.aspect_ratio, modu.name, modu.brand, modu.price, modu.image_url
FROM monitors AS m
JOIN modules AS modu ON m.module_id = modu.module_id
WHERE m.screen_size >= 34
```

```json
[
 {
  "module_id": 1056,
  "screen_size": 34.0,
  "resolution": "WQHD (3440x1440)",
  "panel_type": "IPS",
  "refresh_rate": 60,
  "aspect_ratio": "21:9",
  "name": "LG전자 울트라와이드 34WQ75C",
  "brand": "LG전자",
  "price": 549000,
  "image_url": null
 },
 {
  "module_id": 1062,
  "screen_size": 34.0,
  "resolution": "WQHD (3440x1440)",
  "panel_type": "VA",
  "refresh_rate": 165,
  "aspect_ratio": "21:9",
  "name": "삼성전자 오디세이 G5 34인치 WQHD VA 165Hz",
  "brand": "삼성전자",
  "price": 512000,
  "image_url": null
 },
 {
  "module_id": 1070,
  "screen_size": 34.0,
  "resolution": "WQHD (3440x1440)",
  "panel_type": "OLED",
  "refresh_rate": 175,
  "aspect_ratio": "21:9",
  "name": "삼성전자 오디세이 OLED G8 34인치 WQHD OLED 175Hz",
  "brand": "삼성전자",
  "price": 1472000,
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
 },
 {
  "module_id": 1075,
  "screen_size": 43.0,
  "resolution": "4K UHD (3840x2160)",
  "panel_type": "VA",
  "refresh_rate": 60,
  "aspect_ratio": "16:9",
  "name": "삼성전자 스마트모니터 M7 43인치 4K VA 60Hz",
  "brand": "삼성전자",
  "price": 636000,
  "image_url": null
 }
]
```

</details>

<details><summary><b>N06</b> 브론즈 600W 파워 — pass · 결과 표 1개</summary>

- 의도: 처음 보는 조회 질문 (일반화 확인)
- 요청: `{"question": "브론즈 600W 파워", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.87, "model": "jev-1.14.0", "latency_ms": 196, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 898 ms = 판정 196 + 생성 689 + 실행 1 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "796", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.870", "retry_count": "1", "latency_ms": "888"}
- 결과: 1행, 컬럼 module_id, name, brand, price, rated_power, certification, form_factor

```sql
SELECT m.module_id, m.name, m.brand, m.price, p.rated_power, p.certification, p.form_factor
FROM modules AS m
JOIN power AS p ON m.module_id = p.module_id
WHERE p.rated_power = 600
  AND p.certification LIKE '%Bronze%'
```

```json
[
 {
  "module_id": 601,
  "name": "마이크로닉스 Classic II 풀체인지 600W 80PLUS BRONZE",
  "brand": "마이크로닉스",
  "price": 65000,
  "rated_power": 600,
  "certification": "80PLUS BRONZE",
  "form_factor": "ATX"
 }
]
```

</details>

<details><summary><b>N07</b> 1200W 이상 파워 중 골드 등급 이상 — pass · 0행</summary>

- 의도: 처음 보는 조회 질문 (일반화 확인)
- 요청: `{"question": "1200W 이상 파워 중 골드 등급 이상", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.95, "model": "jev-1.14.0", "latency_ms": 187, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 955 ms = 판정 187 + 생성 739 + 실행 1 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "797", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.950", "retry_count": "1", "latency_ms": "930"}
- 결과: 0행, 컬럼 module_id, name, brand, rated_power, certification, price

```sql
SELECT p.module_id, m.name, m.brand, p.rated_power, p.certification, m.price
FROM power p
JOIN modules m ON p.module_id = m.module_id
WHERE p.rated_power >= 1200
  AND p.certification IN ('Gold', 'Platinum', 'Titanium')
```

</details>

<details><summary><b>N08</b> PCIe 8핀이 4개 이상인 파워 — pass · 결과 표 100개 (100행 잘림 가능)</summary>

- 의도: 처음 보는 조회 질문 (일반화 확인)
- 요청: `{"question": "PCIe 8핀이 4개 이상인 파워", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.98, "model": "jev-1.14.0", "latency_ms": 185, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 733 ms = 판정 185 + 생성 497 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "798", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.980", "retry_count": "1", "latency_ms": "687"}
- 결과: 100행, 컬럼 module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor

```sql
SELECT * FROM power WHERE pcie_8pin_count >= 4
```

```json
[
 {
  "module_id": 603,
  "rated_power": 750,
  "has_16pin": false,
  "pcie_8pin_count": 4,
  "certification": "80PLUS GOLD",
  "form_factor": "ATX"
 },
 {
  "module_id": 604,
  "rated_power": 850,
  "has_16pin": true,
  "pcie_8pin_count": 4,
  "certification": "80PLUS GOLD",
  "form_factor": "ATX"
 },
 {
  "module_id": 605,
  "rated_power": 1000,
  "has_16pin": false,
  "pcie_8pin_count": 6,
  "certification": "80PLUS GOLD",
  "form_factor": "ATX"
 },
 {
  "module_id": 606,
  "rated_power": 750,
  "has_16pin": false,
  "pcie_8pin_count": 4,
  "certification": "80PLUS PLATINUM",
  "form_factor": "SFX"
 },
 {
  "module_id": 608,
  "rated_power": 700,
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
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.98, "model": "jev-1.14.0", "latency_ms": 193, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 957 ms = 판정 193 + 생성 723 + 실행 1 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "799", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.980", "retry_count": "1", "latency_ms": "920"}
- 결과: 21행, 컬럼 module_id, name, brand, price, capacity, read_speed, write_speed, image_url

```sql
SELECT m.module_id, m.name, m.brand, m.price, s.capacity, s.read_speed, s.write_speed, m.image_url
FROM modules AS m
JOIN ssds AS s ON m.module_id = s.module_id
WHERE s.capacity >= 4000
```

```json
[
 {
  "module_id": 757,
  "name": "삼성전자 990 PRO M.2 NVMe 4TB",
  "brand": "삼성전자",
  "price": 575000,
  "capacity": 4000,
  "read_speed": 7450,
  "write_speed": 6900,
  "image_url": null
 },
 {
  "module_id": 760,
  "name": "삼성전자 990 EVO Plus M.2 NVMe 4TB",
  "brand": "삼성전자",
  "price": 475000,
  "capacity": 4000,
  "read_speed": 7250,
  "write_speed": 6300,
  "image_url": null
 },
 {
  "module_id": 770,
  "name": "삼성전자 870 EVO 4TB",
  "brand": "삼성전자",
  "price": 455000,
  "capacity": 4000,
  "read_speed": 560,
  "write_speed": 530,
  "image_url": null
 },
 {
  "module_id": 773,
  "name": "삼성전자 870 QVO 4TB",
  "brand": "삼성전자",
  "price": 355000,
  "capacity": 4000,
  "read_speed": 560,
  "write_speed": 530,
  "image_url": null
 },
 {
  "module_id": 784,
  "name": "WD Black SN850X M.2 NVMe 4TB",
  "brand": "Western Digital",
  "price": 475000,
  "capacity": 4000,
  "read_speed": 7300,
  "write_speed": 6600,
  "image_url": null
 }
]
```

</details>

<details><summary><b>N10</b> 1TB M.2 SSD 중 쓰기 5000 이상 — pass · 0행</summary>

- 의도: 처음 보는 조회 질문 (일반화 확인)
- 요청: `{"question": "1TB M.2 SSD 중 쓰기 5000 이상", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.98, "model": "jev-1.14.0", "latency_ms": 184, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1080 ms = 판정 184 + 생성 885 + 실행 1 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "800", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.980", "retry_count": "1", "latency_ms": "1072"}
- 결과: 0행, 컬럼 module_id, name, brand, price, capacity, form_factor, read_speed, write_speed

```sql
SELECT m.module_id, m.name, m.brand, m.price, s.capacity, s.form_factor, s.read_speed, s.write_speed
FROM ssds s
JOIN modules m ON s.module_id = m.module_id
WHERE s.capacity = 1024 AND s.form_factor = 'M.2' AND s.write_speed >= 5000
```

</details>

<details><summary><b>N11</b> 500GB SSD 전부 — pass · 결과 표 18개</summary>

- 의도: 처음 보는 조회 질문 (일반화 확인)
- 요청: `{"question": "500GB SSD 전부", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.86, "model": "jev-1.14.0", "latency_ms": 182, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 875 ms = 판정 182 + 생성 675 + 실행 1 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "801", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.860", "retry_count": "1", "latency_ms": "861"}
- 결과: 18행, 컬럼 module_id, name, brand, price, form_factor, capacity, read_speed, write_speed

```sql
SELECT m.module_id, m.name, m.brand, m.price, s.form_factor, s.capacity, s.read_speed, s.write_speed
FROM modules m
JOIN ssds s ON m.module_id = s.module_id
WHERE s.capacity = 500
```

```json
[
 {
  "module_id": 751,
  "name": "삼성전자 870 EVO 500GB",
  "brand": "삼성전자",
  "price": 79000,
  "form_factor": "2.5인치",
  "capacity": 500,
  "read_speed": 560,
  "write_speed": 530
 },
 {
  "module_id": 752,
  "name": "Crucial P3 Plus M.2 NVMe 500GB",
  "brand": "마이크론",
  "price": 59000,
  "form_factor": "M.2 2280",
  "capacity": 500,
  "read_speed": 4700,
  "write_speed": 1900
 },
 {
  "module_id": 765,
  "name": "삼성전자 980 M.2 NVMe 500GB",
  "brand": "삼성전자",
  "price": 72000,
  "form_factor": "M.2 2280",
  "capacity": 500,
  "read_speed": 2945,
  "write_speed": 1819
 },
 {
  "module_id": 774,
  "name": "SK하이닉스 Platinum P41 M.2 NVMe 500GB",
  "brand": "SK하이닉스",
  "price": 87000,
  "form_factor": "M.2 2280",
  "capacity": 500,
  "read_speed": 6650,
  "write_speed": 4550
 },
 {
  "module_id": 778,
  "name": "SK하이닉스 Gold P31 M.2 NVMe 500GB",
  "brand": "SK하이닉스",
  "price": 72000,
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
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.81, "model": "jev-1.14.0", "latency_ms": 180, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 837 ms = 판정 180 + 생성 641 + 실행 1 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "802", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.810", "retry_count": "1", "latency_ms": "824"}
- 결과: 5행, 컬럼 module_id, name, brand, price, performance_score, image_url, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports

```sql
SELECT m.module_id, m.name, m.brand, m.price, m.performance_score, m.image_url,
       g.chipset, g.memory_type, g.memory_capacity, g.length_mm,
       g.recommended_power, g.uses_16pin, g.pcie_8pin_count, g.ports
FROM modules m
JOIN graphic_cards g ON m.module_id = g.module_id
WHERE m.name LIKE '%RTX 5080%'
```

```json
[
 {
  "module_id": 472,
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
 }
]
```

</details>

<details><summary><b>N13</b> 라데온 RX 7600 그래픽카드 보여줘 — pass · 0행</summary>

- 의도: 처음 보는 조회 질문 (일반화 확인)
- 요청: `{"question": "라데온 RX 7600 그래픽카드 보여줘", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.98, "model": "jev-1.14.0", "latency_ms": 189, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 962 ms = 판정 189 + 생성 761 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "803", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.980", "retry_count": "1", "latency_ms": "955"}
- 결과: 0행, 컬럼 module_id, name, brand, price, performance_score, image_url, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports

```sql
SELECT m.module_id, m.name, m.brand, m.price, m.performance_score, m.image_url,
       g.chipset, g.memory_type, g.memory_capacity, g.length_mm,
       g.recommended_power, g.uses_16pin, g.pcie_8pin_count, g.ports
FROM modules m
JOIN graphic_cards g ON m.module_id = g.module_id
WHERE m.name LIKE '%RX 7600%' AND m.brand = 'Radeon'
```

</details>

<details><summary><b>N14</b> 인텔 Arc 그래픽카드 전부 — pass · 결과 표 12개</summary>

- 의도: 처음 보는 조회 질문 (일반화 확인)
- 요청: `{"question": "인텔 Arc 그래픽카드 전부", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.94, "model": "jev-1.14.0", "latency_ms": 202, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 872 ms = 판정 202 + 생성 653 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "804", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.940", "retry_count": "1", "latency_ms": "859"}
- 결과: 12행, 컬럼 module_id, chipset, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports, name, brand, price, performance_score, image_url

```sql
SELECT g.*, m.name, m.brand, m.price, m.performance_score, m.image_url
FROM graphic_cards AS g
JOIN modules AS m ON g.module_id = m.module_id
WHERE LOWER(g.chipset) LIKE '%intel arc%'
```

```json
[
 {
  "module_id": 485,
  "chipset": "Intel Arc A750",
  "memory_type": "GDDR6",
  "memory_capacity": 8,
  "length_mm": 282,
  "recommended_power": 600,
  "uses_16pin": false,
  "pcie_8pin_count": 2,
  "ports": "HDMI 2.1 x1, DP 2.0 x3",
  "name": "ASRock 인텔 Arc A750 Steel Legend 8GB",
  "brand": "ASRock",
  "price": 307000,
  "performance_score": 12687,
  "image_url": null
 },
 {
  "module_id": 486,
  "chipset": "Intel Arc A770",
  "memory_type": "GDDR6",
  "memory_capacity": 16,
  "length_mm": 303,
  "recommended_power": 650,
  "uses_16pin": false,
  "pcie_8pin_count": 2,
  "ports": "HDMI 2.1 x1, DP 2.0 x3",
  "name": "Sparkle 인텔 Arc A770 TITAN OC 16GB",
  "brand": "Sparkle",
  "price": 434000,
  "performance_score": 13816,
  "image_url": null
 },
 {
  "module_id": 487,
  "chipset": "Intel Arc B570",
  "memory_type": "GDDR6",
  "memory_capacity": 10,
  "length_mm": 274,
  "recommended_power": 550,
  "uses_16pin": false,
  "pcie_8pin_count": 1,
  "ports": "HDMI 2.1 x1, DP 2.0 x3",
  "name": "ASRock 인텔 Arc B570 Challenger OC 10GB",
  "brand": "ASRock",
  "price": 314000,
  "performance_score": 13540,
  "image_url": null
 },
 {
  "module_id": 488,
  "chipset": "Intel Arc B580",
  "memory_type": "GDDR6",
  "memory_capacity": 12,
  "length_mm": 294,
  "recommended_power": 600,
  "uses_16pin": false,
  "pcie_8pin_count": 1,
  "ports": "HDMI 2.1 x1, DP 2.0 x3",
  "name": "ASRock 인텔 Arc B580 Steel Legend 12GB",
  "brand": "ASRock",
  "price": 424000,
  "performance_score": 15435,
  "image_url": null
 },
 {
  "module_id": 517,
  "chipset": "Intel Arc A750",
  "memory_type": "GDDR6",
  "memory_capacity": 8,
  "length_mm": 274,
  "recommended_power": 600,
  "uses_16pin": false,
  "pcie_8pin_count": 2,
  "ports": "HDMI 2.1 x1, DP 2.0 x3",
  "name": "ASRock 인텔 Arc A750 Challenger OC 8GB",
  "brand": "ASRock",
  "price": 277000,
  "performance_score": 12515,
  "image_url": null
 }
]
```

</details>

<details><summary><b>N15</b> GDDR6X 쓰는 그래픽카드 — pass · 결과 표 26개</summary>

- 의도: 처음 보는 조회 질문 (일반화 확인)
- 요청: `{"question": "GDDR6X 쓰는 그래픽카드", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.98, "model": "jev-1.14.0", "latency_ms": 225, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 909 ms = 판정 225 + 생성 666 + 실행 1 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "805", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.980", "retry_count": "1", "latency_ms": "895"}
- 결과: 26행, 컬럼 module_id, name, brand, price, memory_type, memory_capacity, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports

```sql
SELECT gc.module_id, m.name, m.brand, m.price, gc.memory_type, gc.memory_capacity, gc.length_mm, gc.recommended_power, gc.uses_16pin, gc.pcie_8pin_count, gc.ports FROM graphic_cards gc JOIN modules m ON gc.module_id = m.module_id WHERE gc.memory_type = 'GDDR6X'
```

```json
[
 {
  "module_id": 453,
  "name": "ASUS TUF Gaming 지포스 RTX 4070 SUPER OC 12GB",
  "brand": "ASUS",
  "price": 949000,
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
  "name": "ZOTAC GAMING 지포스 RTX 4080 SUPER Trinity 16GB",
  "brand": "ZOTAC",
  "price": 1590000,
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
  "name": "GIGABYTE 지포스 RTX 4070 WINDFORCE OC 12GB",
  "brand": "GIGABYTE",
  "price": 810000,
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
  "name": "MSI 지포스 RTX 4070 SUPER 벤투스 3X OC 12GB",
  "brand": "MSI",
  "price": 1018000,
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
  "name": "ASUS ROG STRIX 지포스 RTX 4070 Ti SUPER OC 16GB",
  "brand": "ASUS",
  "price": 1398000,
  "memory_type": "GDDR6X",
  "memory_capacity": 16,
  "length_mm": 338,
  "recommended_power": 700,
  "uses_16pin": true,
  "pcie_8pin_count": 2,
  "ports": "HDMI 2.1 x1, DP 1.4a x3"
 }
]
```

</details>

<details><summary><b>N16</b> VRAM 8GB 그래픽카드 중 가장 싼 3개 — pass · 결과 표 3개</summary>

- 의도: 처음 보는 조회 질문 (일반화 확인)
- 요청: `{"question": "VRAM 8GB 그래픽카드 중 가장 싼 3개", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.99, "model": "jev-1.14.0", "latency_ms": 185, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 798 ms = 판정 185 + 생성 580 + 실행 1 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "806", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.990", "retry_count": "1", "latency_ms": "769"}
- 결과: 3행, 컬럼 module_id, name, price, memory_capacity

```sql
SELECT gc.module_id, m.name, m.price, gc.memory_capacity
FROM graphic_cards gc
JOIN modules m ON gc.module_id = m.module_id
WHERE gc.memory_capacity = 8
ORDER BY m.price ASC
LIMIT 3
```

```json
[
 {
  "module_id": 517,
  "name": "ASRock 인텔 Arc A750 Challenger OC 8GB",
  "price": 277000,
  "memory_capacity": 8
 },
 {
  "module_id": 568,
  "name": "SAPPHIRE 라데온 RX 6600 PULSE 8GB",
  "price": 282000,
  "memory_capacity": 8
 },
 {
  "module_id": 596,
  "name": "XFX 라데온 RX 6600 SPEEDSTER SWFT 210 8GB",
  "price": 287000,
  "memory_capacity": 8
 }
]
```

</details>

<details><summary><b>N17</b> 길이 320mm 넘는 그래픽카드 — pass · 결과 표 34개</summary>

- 의도: 처음 보는 조회 질문 (일반화 확인)
- 요청: `{"question": "길이 320mm 넘는 그래픽카드", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.98, "model": "jev-1.14.0", "latency_ms": 211, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 830 ms = 판정 211 + 생성 599 + 실행 1 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "807", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.980", "retry_count": "1", "latency_ms": "814"}
- 결과: 34행, 컬럼 module_id, name, brand, length_mm, price

```sql
SELECT gc.module_id, m.name, m.brand, gc.length_mm, m.price
FROM graphic_cards gc
JOIN modules m ON gc.module_id = m.module_id
WHERE gc.length_mm > 320
```

```json
[
 {
  "module_id": 464,
  "name": "ASUS ROG STRIX 지포스 RTX 4070 Ti SUPER OC 16GB",
  "brand": "ASUS",
  "length_mm": 338,
  "price": 1398000
 },
 {
  "module_id": 465,
  "name": "GIGABYTE 지포스 RTX 4080 SUPER EAGLE OC 16GB",
  "brand": "GIGABYTE",
  "length_mm": 329,
  "price": 1723000
 },
 {
  "module_id": 466,
  "name": "MSI 지포스 RTX 4090 게이밍 X 트리오 24GB",
  "brand": "MSI",
  "length_mm": 379,
  "price": 3603000
 },
 {
  "module_id": 471,
  "name": "GIGABYTE 지포스 RTX 5070 Ti AORUS MASTER 16GB",
  "brand": "GIGABYTE",
  "length_mm": 360,
  "price": 1551000
 },
 {
  "module_id": 472,
  "name": "GIGABYTE 지포스 RTX 5080 EAGLE OC 16GB",
  "brand": "GIGABYTE",
  "length_mm": 350,
  "price": 1847000
 }
]
```

</details>

<details><summary><b>N18</b> 권장 파워 850W 이상인 그래픽카드 — pass · 결과 표 15개</summary>

- 의도: 처음 보는 조회 질문 (일반화 확인)
- 요청: `{"question": "권장 파워 850W 이상인 그래픽카드", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.94, "model": "jev-1.14.0", "latency_ms": 186, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 840 ms = 판정 186 + 생성 626 + 실행 1 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "808", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.940", "retry_count": "1", "latency_ms": "815"}
- 결과: 15행, 컬럼 module_id, name, brand, price, recommended_power

```sql
SELECT m.module_id, m.name, m.brand, m.price, g.recommended_power
FROM graphic_cards AS g
JOIN modules AS m ON g.module_id = m.module_id
WHERE g.recommended_power >= 850
```

```json
[
 {
  "module_id": 466,
  "name": "MSI 지포스 RTX 4090 게이밍 X 트리오 24GB",
  "brand": "MSI",
  "price": 3603000,
  "recommended_power": 850
 },
 {
  "module_id": 472,
  "name": "GIGABYTE 지포스 RTX 5080 EAGLE OC 16GB",
  "brand": "GIGABYTE",
  "price": 1847000,
  "recommended_power": 850
 },
 {
  "module_id": 473,
  "name": "ASUS TUF Gaming 지포스 RTX 5090 OC 32GB",
  "brand": "ASUS",
  "price": 4759000,
  "recommended_power": 1000
 },
 {
  "module_id": 498,
  "name": "GIGABYTE 지포스 RTX 4090 AORUS MASTER 24GB",
  "brand": "GIGABYTE",
  "price": 3585000,
  "recommended_power": 850
 },
 {
  "module_id": 504,
  "name": "MSI 지포스 RTX 5080 벤투스 3X OC 16GB",
  "brand": "MSI",
  "price": 1802000,
  "recommended_power": 850
 }
]
```

</details>

<details><summary><b>N19</b> B760 메인보드 중 DDR4 지원 — pass · 결과 표 11개</summary>

- 의도: 처음 보는 조회 질문 (일반화 확인)
- 요청: `{"question": "B760 메인보드 중 DDR4 지원", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.96, "model": "jev-1.14.0", "latency_ms": 257, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1013 ms = 판정 257 + 생성 718 + 실행 1 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "809", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.960", "retry_count": "1", "latency_ms": "979"}
- 결과: 11행, 컬럼 module_id, name, brand, price, memory_spec

```sql
SELECT m.module_id, m.name, m.brand, m.price, mb.memory_spec
FROM modules m
JOIN main_boards mb ON m.module_id = mb.module_id
WHERE mb.chipset = 'B760' AND mb.memory_spec LIKE '%DDR4%'
```

```json
[
 {
  "module_id": 189,
  "name": "ASUS PRIME B760M-A D4",
  "brand": "ASUS",
  "price": 159000,
  "memory_spec": "DDR4"
 },
 {
  "module_id": 190,
  "name": "ASUS PRIME B760M-K D4",
  "brand": "ASUS",
  "price": 129000,
  "memory_spec": "DDR4"
 },
 {
  "module_id": 192,
  "name": "ASUS TUF GAMING B760M-PLUS WIFI D4",
  "brand": "ASUS",
  "price": 209000,
  "memory_spec": "DDR4"
 },
 {
  "module_id": 200,
  "name": "MSI PRO B760M-A DDR4 II",
  "brand": "MSI",
  "price": 159000,
  "memory_spec": "DDR4"
 },
 {
  "module_id": 201,
  "name": "MSI PRO B760M-E DDR4",
  "brand": "MSI",
  "price": 119000,
  "memory_spec": "DDR4"
 }
]
```

</details>

<details><summary><b>N20</b> X870E 칩셋 보드 — pass · 결과 표 4개</summary>

- 의도: 처음 보는 조회 질문 (일반화 확인)
- 요청: `{"question": "X870E 칩셋 보드", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.96, "model": "jev-1.14.0", "latency_ms": 177, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 827 ms = 판정 177 + 생성 623 + 실행 1 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "810", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.960", "retry_count": "1", "latency_ms": "804"}
- 결과: 4행, 컬럼 module_id, name, brand, price, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset

```sql
SELECT m.module_id, m.name, m.brand, m.price, mb.socket, mb.form_factor, mb.memory_spec, mb.memory_slots, mb.max_memory_gb, mb.has_video_output, mb.chipset
FROM modules AS m
JOIN main_boards AS mb ON m.module_id = mb.module_id
WHERE mb.chipset = 'X870E'
```

```json
[
 {
  "module_id": 229,
  "name": "ASUS ROG CROSSHAIR X870E HERO",
  "brand": "ASUS",
  "price": 999000,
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
  "name": "ASUS ROG STRIX X870E-E GAMING WIFI",
  "brand": "ASUS",
  "price": 699000,
  "socket": "AM5",
  "form_factor": "ATX",
  "memory_spec": "DDR5",
  "memory_slots": 4,
  "max_memory_gb": 256,
  "has_video_output": true,
  "chipset": "X870E"
 },
 {
  "module_id": 231,
  "name": "MSI MPG X870E CARBON WIFI",
  "brand": "MSI",
  "price": 629000,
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
  "name": "GIGABYTE X870E AORUS MASTER",
  "brand": "GIGABYTE",
  "price": 749000,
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

<details><summary><b>N21</b> M-ATX 메인보드 중 AM5 — pass · 결과 표 25개</summary>

- 의도: 처음 보는 조회 질문 (일반화 확인)
- 요청: `{"question": "M-ATX 메인보드 중 AM5", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.96, "model": "jev-1.14.0", "latency_ms": 186, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 802 ms = 판정 186 + 생성 584 + 실행 1 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "811", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.960", "retry_count": "1", "latency_ms": "774"}
- 결과: 25행, 컬럼 module_id, name, brand, price, form_factor, socket, chipset, memory_spec, memory_slots, max_memory_gb, has_video_output

```sql
SELECT mb.module_id, m.name, m.brand, m.price, mb.form_factor, mb.socket, mb.chipset, mb.memory_spec, mb.memory_slots, mb.max_memory_gb, mb.has_video_output
FROM main_boards mb
JOIN modules m ON mb.module_id = m.module_id
WHERE mb.form_factor = 'M-ATX' AND mb.socket = 'AM5'
```

```json
[
 {
  "module_id": 153,
  "name": "ASRock B650M Pro RS",
  "brand": "ASRock",
  "price": 179000,
  "form_factor": "M-ATX",
  "socket": "AM5",
  "chipset": "B650",
  "memory_spec": "DDR5",
  "memory_slots": 4,
  "max_memory_gb": 192,
  "has_video_output": true
 },
 {
  "module_id": 238,
  "name": "ASUS PRIME B850M-A WIFI",
  "brand": "ASUS",
  "price": 229000,
  "form_factor": "M-ATX",
  "socket": "AM5",
  "chipset": "B850",
  "memory_spec": "DDR5",
  "memory_slots": 4,
  "max_memory_gb": 256,
  "has_video_output": true
 },
 {
  "module_id": 240,
  "name": "MSI PRO B850M-A WIFI",
  "brand": "MSI",
  "price": 219000,
  "form_factor": "M-ATX",
  "socket": "AM5",
  "chipset": "B850",
  "memory_spec": "DDR5",
  "memory_slots": 4,
  "max_memory_gb": 256,
  "has_video_output": true
 },
 {
  "module_id": 242,
  "name": "ASRock B850M Pro RS WiFi",
  "brand": "ASRock",
  "price": 199000,
  "form_factor": "M-ATX",
  "socket": "AM5",
  "chipset": "B850",
  "memory_spec": "DDR5",
  "memory_slots": 4,
  "max_memory_gb": 256,
  "has_video_output": true
 },
 {
  "module_id": 243,
  "name": "ASUS PRIME B840M-A WIFI",
  "brand": "ASUS",
  "price": 169000,
  "form_factor": "M-ATX",
  "socket": "AM5",
  "chipset": "B840",
  "memory_spec": "DDR5",
  "memory_slots": 4,
  "max_memory_gb": 256,
  "has_video_output": true
 }
]
```

</details>

<details><summary><b>N22</b> 최대 메모리 192GB 이상 지원하는 보드 — pass · 결과 표 82개</summary>

- 의도: 처음 보는 조회 질문 (일반화 확인)
- 요청: `{"question": "최대 메모리 192GB 이상 지원하는 보드", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.98, "model": "jev-1.14.0", "latency_ms": 179, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 879 ms = 판정 179 + 생성 670 + 실행 1 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "812", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.980", "retry_count": "1", "latency_ms": "853"}
- 결과: 82행, 컬럼 module_id, name, brand, max_memory_gb

```sql
SELECT mb.module_id, m.name, m.brand, mb.max_memory_gb
FROM main_boards mb
JOIN modules m ON mb.module_id = m.module_id
WHERE mb.max_memory_gb >= 192
```

```json
[
 {
  "module_id": 151,
  "name": "MSI MAG B760M 박격포 II",
  "brand": "MSI",
  "max_memory_gb": 192
 },
 {
  "module_id": 152,
  "name": "GIGABYTE Z790 AORUS ELITE AX",
  "brand": "GIGABYTE",
  "max_memory_gb": 192
 },
 {
  "module_id": 153,
  "name": "ASRock B650M Pro RS",
  "brand": "ASRock",
  "max_memory_gb": 192
 },
 {
  "module_id": 154,
  "name": "MSI MAG B650 토마호크 WIFI",
  "brand": "MSI",
  "max_memory_gb": 192
 },
 {
  "module_id": 157,
  "name": "ASUS ROG MAXIMUS Z790 HERO",
  "brand": "ASUS",
  "max_memory_gb": 192
 }
]
```

</details>

<details><summary><b>N23</b> 영상 출력 없는 메인보드 — pass · 결과 표 5개</summary>

- 의도: 처음 보는 조회 질문 (일반화 확인)
- 요청: `{"question": "영상 출력 없는 메인보드", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.98, "model": "jev-1.14.0", "latency_ms": 189, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 836 ms = 판정 189 + 생성 634 + 실행 1 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "813", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.980", "retry_count": "1", "latency_ms": "827"}
- 결과: 5행, 컬럼 module_id, name, brand, price, socket, form_factor, memory_spec, memory_slots, max_memory_gb, chipset

```sql
SELECT mb.module_id, m.name, m.brand, m.price, mb.socket, mb.form_factor, mb.memory_spec, mb.memory_slots, mb.max_memory_gb, mb.chipset
FROM main_boards AS mb
JOIN modules AS m ON mb.module_id = m.module_id
WHERE mb.has_video_output = 0
```

```json
[
 {
  "module_id": 165,
  "name": "MSI MEG Z790 ACE MAX",
  "brand": "MSI",
  "price": 899000,
  "socket": "LGA1700",
  "form_factor": "E-ATX",
  "memory_spec": "DDR5",
  "memory_slots": 4,
  "max_memory_gb": 192,
  "chipset": "Z790"
 },
 {
  "module_id": 170,
  "name": "GIGABYTE Z790 AORUS MASTER X",
  "brand": "GIGABYTE",
  "price": 799000,
  "socket": "LGA1700",
  "form_factor": "E-ATX",
  "memory_spec": "DDR5",
  "memory_slots": 4,
  "max_memory_gb": 192,
  "chipset": "Z790"
 },
 {
  "module_id": 173,
  "name": "ASRock Z790 Taichi Lite",
  "brand": "ASRock",
  "price": 569000,
  "socket": "LGA1700",
  "form_factor": "E-ATX",
  "memory_spec": "DDR5",
  "memory_slots": 4,
  "max_memory_gb": 192,
  "chipset": "Z790"
 },
 {
  "module_id": 251,
  "name": "ASRock X670E Taichi",
  "brand": "ASRock",
  "price": 699000,
  "socket": "AM5",
  "form_factor": "E-ATX",
  "memory_spec": "DDR5",
  "memory_slots": 4,
  "max_memory_gb": 192,
  "chipset": "X670E"
 },
 {
  "module_id": 287,
  "name": "MSI MPG X570 GAMING PLUS",
  "brand": "MSI",
  "price": 199000,
  "socket": "AM4",
  "form_factor": "ATX",
  "memory_spec": "DDR4",
  "memory_slots": 4,
  "max_memory_gb": 128,
  "chipset": "X570"
 }
]
```

</details>

<details><summary><b>N24</b> ASUS 메인보드 전부 — pass · 결과 표 50개</summary>

- 의도: 처음 보는 조회 질문 (일반화 확인)
- 요청: `{"question": "ASUS 메인보드 전부", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.94, "model": "jev-1.14.0", "latency_ms": 198, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 886 ms = 판정 198 + 생성 643 + 실행 1 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "814", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.940", "retry_count": "1", "latency_ms": "845"}
- 결과: 50행, 컬럼 module_id, name, brand, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset

```sql
SELECT m.module_id, m.name, m.brand, mb.socket, mb.form_factor, mb.memory_spec, mb.memory_slots, mb.max_memory_gb, mb.has_video_output, mb.chipset FROM modules m JOIN main_boards mb ON m.module_id = mb.module_id WHERE m.brand = 'ASUS'
```

```json
[
 {
  "module_id": 156,
  "name": "ASUS TUF Gaming B550M-PLUS",
  "brand": "ASUS",
  "socket": "AM4",
  "form_factor": "M-ATX",
  "memory_spec": "DDR4",
  "memory_slots": 4,
  "max_memory_gb": 128,
  "has_video_output": true,
  "chipset": "B550"
 },
 {
  "module_id": 157,
  "name": "ASUS ROG MAXIMUS Z790 HERO",
  "brand": "ASUS",
  "socket": "LGA1700",
  "form_factor": "ATX",
  "memory_spec": "DDR5",
  "memory_slots": 4,
  "max_memory_gb": 192,
  "has_video_output": true,
  "chipset": "Z790"
 },
 {
  "module_id": 158,
  "name": "ASUS ROG STRIX Z790-E GAMING WIFI II",
  "brand": "ASUS",
  "socket": "LGA1700",
  "form_factor": "ATX",
  "memory_spec": "DDR5",
  "memory_slots": 4,
  "max_memory_gb": 192,
  "has_video_output": true,
  "chipset": "Z790"
 },
 {
  "module_id": 159,
  "name": "ASUS ROG STRIX Z790-F GAMING WIFI II",
  "brand": "ASUS",
  "socket": "LGA1700",
  "form_factor": "ATX",
  "memory_spec": "DDR5",
  "memory_slots": 4,
  "max_memory_gb": 192,
  "has_video_output": true,
  "chipset": "Z790"
 },
 {
  "module_id": 160,
  "name": "ASUS ROG STRIX Z790-A GAMING WIFI II",
  "brand": "ASUS",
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

<details><summary><b>N25</b> DDR5 5600 16GB 램 — pass · 결과 표 4개</summary>

- 의도: 처음 보는 조회 질문 (일반화 확인)
- 요청: `{"question": "DDR5 5600 16GB 램", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.94, "model": "jev-1.14.0", "latency_ms": 176, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 883 ms = 판정 176 + 생성 693 + 실행 1 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "815", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.940", "retry_count": "1", "latency_ms": "872"}
- 결과: 4행, 컬럼 module_id, name, brand, price, memory_spec, capacity, clock, package_count

```sql
SELECT m.module_id, m.name, m.brand, m.price, r.memory_spec, r.capacity, r.clock, r.package_count FROM rams r JOIN modules m ON r.module_id = m.module_id WHERE r.memory_spec = 'DDR5' AND r.clock = 5600 AND r.capacity = 16
```

```json
[
 {
  "module_id": 302,
  "name": "삼성전자 DDR5-5600 16GB",
  "brand": "삼성전자",
  "price": 62000,
  "memory_spec": "DDR5",
  "capacity": 16,
  "clock": 5600,
  "package_count": 1
 },
 {
  "module_id": 311,
  "name": "SK하이닉스 DDR5-5600 16GB",
  "brand": "SK하이닉스",
  "price": 71000,
  "memory_spec": "DDR5",
  "capacity": 16,
  "clock": 5600,
  "package_count": 1
 },
 {
  "module_id": 339,
  "name": "마이크론 Crucial DDR5-5600 16GB",
  "brand": "마이크론",
  "price": 71000,
  "memory_spec": "DDR5",
  "capacity": 16,
  "clock": 5600,
  "package_count": 1
 },
 {
  "module_id": 392,
  "name": "Kingston FURY Beast DDR5-5600 CL36 16GB",
  "brand": "Kingston",
  "price": 78000,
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
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.96, "model": "jev-1.14.0", "latency_ms": 185, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1014 ms = 판정 185 + 생성 799 + 실행 1 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "816", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.960", "retry_count": "1", "latency_ms": "988"}
- 결과: 9행, 컬럼 module_id, name, brand, price, capacity, memory_spec, clock, package_count

```sql
SELECT m.module_id, m.name, m.brand, m.price, r.capacity, r.memory_spec, r.clock, r.package_count
FROM modules AS m
JOIN rams AS r ON m.module_id = r.module_id
WHERE r.capacity = 128
```

```json
[
 {
  "module_id": 316,
  "name": "Corsair Vengeance LPX DDR4-3200 CL16 128GB(32Gx4)",
  "brand": "Corsair",
  "price": 391000,
  "capacity": 128,
  "memory_spec": "DDR4",
  "clock": 3200,
  "package_count": 4
 },
 {
  "module_id": 321,
  "name": "Corsair Vengeance LPX DDR4-3600 CL18 128GB(32Gx4)",
  "brand": "Corsair",
  "price": 429000,
  "capacity": 128,
  "memory_spec": "DDR4",
  "clock": 3600,
  "package_count": 4
 },
 {
  "module_id": 363,
  "name": "G.SKILL Ripjaws S5 DDR5-5600 CL28 128GB(32Gx4)",
  "brand": "G.SKILL",
  "price": 592000,
  "capacity": 128,
  "memory_spec": "DDR5",
  "clock": 5600,
  "package_count": 4
 },
 {
  "module_id": 368,
  "name": "G.SKILL Ripjaws S5 DDR5-6000 CL30 128GB(32Gx4)",
  "brand": "G.SKILL",
  "price": 626000,
  "capacity": 128,
  "memory_spec": "DDR5",
  "clock": 6000,
  "package_count": 4
 },
 {
  "module_id": 373,
  "name": "Corsair Vengeance DDR5-5600 CL36 128GB(32Gx4)",
  "brand": "Corsair",
  "price": 617000,
  "capacity": 128,
  "memory_spec": "DDR5",
  "clock": 5600,
  "package_count": 4
 }
]
```

</details>

<details><summary><b>N27</b> DDR4 램 중 1개짜리(단일 모듈) — pass · 결과 표 15개</summary>

- 의도: 처음 보는 조회 질문 (일반화 확인)
- 요청: `{"question": "DDR4 램 중 1개짜리(단일 모듈)", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.94, "model": "jev-1.14.0", "latency_ms": 178, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 865 ms = 판정 178 + 생성 654 + 실행 1 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "817", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.940", "retry_count": "1", "latency_ms": "836"}
- 결과: 15행, 컬럼 module_id, name, brand, price, capacity, clock, package_count

```sql
SELECT m.module_id, m.name, m.brand, m.price, r.capacity, r.clock, r.package_count
FROM modules AS m
JOIN rams AS r ON m.module_id = r.module_id
WHERE r.memory_spec = 'DDR4' AND r.package_count = 1
```

```json
[
 {
  "module_id": 301,
  "name": "삼성전자 DDR4-3200 16GB",
  "brand": "삼성전자",
  "price": 45000,
  "capacity": 16,
  "clock": 3200,
  "package_count": 1
 },
 {
  "module_id": 307,
  "name": "삼성전자 DDR4-3200 8GB",
  "brand": "삼성전자",
  "price": 29000,
  "capacity": 8,
  "clock": 3200,
  "package_count": 1
 },
 {
  "module_id": 308,
  "name": "삼성전자 DDR4-3200 32GB",
  "brand": "삼성전자",
  "price": 91000,
  "capacity": 32,
  "clock": 3200,
  "package_count": 1
 },
 {
  "module_id": 334,
  "name": "삼성전자 DDR4-2666 8GB",
  "brand": "삼성전자",
  "price": 28000,
  "capacity": 8,
  "clock": 2666,
  "package_count": 1
 },
 {
  "module_id": 335,
  "name": "삼성전자 DDR4-2666 16GB",
  "brand": "삼성전자",
  "price": 48000,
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
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.85, "model": "jev-1.14.0", "latency_ms": 180, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 910 ms = 판정 180 + 생성 692 + 실행 1 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "818", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.850", "retry_count": "1", "latency_ms": "876"}
- 결과: 27행, 컬럼 module_id, name, capacity, clock, package_count

```sql
SELECT m.module_id, m.name, r.capacity, r.clock, r.package_count
FROM modules m
JOIN rams r ON m.module_id = r.module_id
WHERE m.brand = 'G.SKILL' AND r.memory_spec = 'DDR5'
```

```json
[
 {
  "module_id": 306,
  "name": "G.SKILL Trident Z5 Neo DDR5-6000 CL30 64GB(32Gx2)",
  "capacity": 64,
  "clock": 6000,
  "package_count": 2
 },
 {
  "module_id": 327,
  "name": "G.SKILL Trident Z5 Neo DDR5-6000 CL30 32GB(16Gx2)",
  "capacity": 32,
  "clock": 6000,
  "package_count": 2
 },
 {
  "module_id": 328,
  "name": "G.SKILL Trident Z5 Neo DDR5-6000 CL30 96GB(48Gx2)",
  "capacity": 96,
  "clock": 6000,
  "package_count": 2
 },
 {
  "module_id": 329,
  "name": "G.SKILL Trident Z5 Neo DDR5-6400 CL32 64GB(32Gx2)",
  "capacity": 64,
  "clock": 6400,
  "package_count": 2
 },
 {
  "module_id": 330,
  "name": "G.SKILL Trident Z5 Neo DDR5-6400 CL32 32GB(16Gx2)",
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
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.82, "model": "jev-1.14.0", "latency_ms": 201, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 811 ms = 판정 201 + 생성 595 + 실행 1 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "819", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.820", "retry_count": "1", "latency_ms": "799"}
- 결과: 12행, 컬럼 module_id, name, brand, price, cores, threads, clock_speed, tdp_watt

```sql
SELECT m.module_id, m.name, m.brand, m.price, c.cores, c.threads, c.clock_speed, c.tdp_watt
FROM modules AS m
JOIN cpus AS c ON m.module_id = c.module_id
WHERE c.cores = 12
```

```json
[
 {
  "module_id": 11,
  "name": "인텔 코어 i7-12700",
  "brand": "인텔",
  "price": 389000,
  "cores": 12,
  "threads": 20,
  "clock_speed": "2.1GHz",
  "tdp_watt": 65
 },
 {
  "module_id": 12,
  "name": "인텔 코어 i7-12700F",
  "brand": "인텔",
  "price": 349000,
  "cores": 12,
  "threads": 20,
  "clock_speed": "2.1GHz",
  "tdp_watt": 65
 },
 {
  "module_id": 13,
  "name": "인텔 코어 i7-12700K",
  "brand": "인텔",
  "price": 409000,
  "cores": 12,
  "threads": 20,
  "clock_speed": "3.6GHz",
  "tdp_watt": 125
 },
 {
  "module_id": 14,
  "name": "인텔 코어 i7-12700KF",
  "brand": "인텔",
  "price": 379000,
  "cores": 12,
  "threads": 20,
  "clock_speed": "3.6GHz",
  "tdp_watt": 125
 },
 {
  "module_id": 23,
  "name": "인텔 코어 i7-12700T",
  "brand": "인텔",
  "price": 379000,
  "cores": 12,
  "threads": 20,
  "clock_speed": "1.4GHz",
  "tdp_watt": 35
 }
]
```

</details>

<details><summary><b>N30</b> AM4 CPU 중 내장그래픽 없는 것 — pass · 결과 표 30개</summary>

- 의도: 처음 보는 조회 질문 (일반화 확인)
- 요청: `{"question": "AM4 CPU 중 내장그래픽 없는 것", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.99, "model": "jev-1.14.0", "latency_ms": 183, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 782 ms = 판정 183 + 생성 578 + 실행 1 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "820", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.990", "retry_count": "1", "latency_ms": "765"}
- 결과: 30행, 컬럼 module_id, name, brand, price, cores, threads, clock_speed, tdp_watt

```sql
SELECT m.module_id, m.name, m.brand, m.price, c.cores, c.threads, c.clock_speed, c.tdp_watt
FROM cpus AS c
JOIN modules AS m ON c.module_id = m.module_id
WHERE c.socket = 'AM4' AND c.has_graphics = 0
```

```json
[
 {
  "module_id": 77,
  "name": "AMD 라이젠3 3100",
  "brand": "AMD",
  "price": 79000,
  "cores": 4,
  "threads": 8,
  "clock_speed": "3.6GHz",
  "tdp_watt": 65
 },
 {
  "module_id": 78,
  "name": "AMD 라이젠3 3300X",
  "brand": "AMD",
  "price": 99000,
  "cores": 4,
  "threads": 8,
  "clock_speed": "3.8GHz",
  "tdp_watt": 65
 },
 {
  "module_id": 81,
  "name": "AMD 라이젠3 4100",
  "brand": "AMD",
  "price": 69000,
  "cores": 4,
  "threads": 8,
  "clock_speed": "3.8GHz",
  "tdp_watt": 65
 },
 {
  "module_id": 82,
  "name": "AMD 라이젠5 3600",
  "brand": "AMD",
  "price": 109000,
  "cores": 6,
  "threads": 12,
  "clock_speed": "3.6GHz",
  "tdp_watt": 65
 },
 {
  "module_id": 83,
  "name": "AMD 라이젠5 3600X",
  "brand": "AMD",
  "price": 129000,
  "cores": 6,
  "threads": 12,
  "clock_speed": "3.8GHz",
  "tdp_watt": 95
 }
]
```

</details>

<details><summary><b>N31</b> TDP 120W 넘는 CPU — pass · 결과 표 28개</summary>

- 의도: 처음 보는 조회 질문 (일반화 확인)
- 요청: `{"question": "TDP 120W 넘는 CPU", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.98, "model": "jev-1.14.0", "latency_ms": 197, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1163 ms = 판정 197 + 생성 946 + 실행 1 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "821", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.980", "retry_count": "1", "latency_ms": "1147"}
- 결과: 28행, 컬럼 module_id, name, brand, tdp_watt

```sql
SELECT m.module_id, m.name, m.brand, c.tdp_watt
FROM modules AS m
JOIN cpus AS c ON m.module_id = c.module_id
WHERE c.tdp_watt > 120
```

```json
[
 {
  "module_id": 9,
  "name": "인텔 코어 i5-12600K",
  "brand": "인텔",
  "tdp_watt": 125
 },
 {
  "module_id": 10,
  "name": "인텔 코어 i5-12600KF",
  "brand": "인텔",
  "tdp_watt": 125
 },
 {
  "module_id": 13,
  "name": "인텔 코어 i7-12700K",
  "brand": "인텔",
  "tdp_watt": 125
 },
 {
  "module_id": 14,
  "name": "인텔 코어 i7-12700KF",
  "brand": "인텔",
  "tdp_watt": 125
 },
 {
  "module_id": 17,
  "name": "인텔 코어 i9-12900K",
  "brand": "인텔",
  "tdp_watt": 125
 }
]
```

</details>

<details><summary><b>N32</b> 스레드 32개 이상 CPU — pass · 결과 표 20개</summary>

- 의도: 처음 보는 조회 질문 (일반화 확인)
- 요청: `{"question": "스레드 32개 이상 CPU", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.96, "model": "jev-1.14.0", "latency_ms": 179, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 697 ms = 판정 179 + 생성 500 + 실행 1 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "822", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.960", "retry_count": "1", "latency_ms": "683"}
- 결과: 20행, 컬럼 module_id, name, brand, price, cores, threads, socket, clock_speed, tdp_watt, overclockable

```sql
SELECT m.module_id, m.name, m.brand, m.price, c.cores, c.threads, c.socket, c.clock_speed, c.tdp_watt, c.overclockable
FROM modules AS m
JOIN cpus AS c ON m.module_id = c.module_id
WHERE c.threads >= 32
```

```json
[
 {
  "module_id": 39,
  "name": "인텔 코어 i9-13900",
  "brand": "인텔",
  "price": 639000,
  "cores": 24,
  "threads": 32,
  "socket": "LGA1700",
  "clock_speed": "2.0GHz",
  "tdp_watt": 65,
  "overclockable": false
 },
 {
  "module_id": 40,
  "name": "인텔 코어 i9-13900F",
  "brand": "인텔",
  "price": 609000,
  "cores": 24,
  "threads": 32,
  "socket": "LGA1700",
  "clock_speed": "2.0GHz",
  "tdp_watt": 65,
  "overclockable": false
 },
 {
  "module_id": 41,
  "name": "인텔 코어 i9-13900K",
  "brand": "인텔",
  "price": 689000,
  "cores": 24,
  "threads": 32,
  "socket": "LGA1700",
  "clock_speed": "3.0GHz",
  "tdp_watt": 125,
  "overclockable": true
 },
 {
  "module_id": 42,
  "name": "인텔 코어 i9-13900KF",
  "brand": "인텔",
  "price": 659000,
  "cores": 24,
  "threads": 32,
  "socket": "LGA1700",
  "clock_speed": "3.0GHz",
  "tdp_watt": 125,
  "overclockable": true
 },
 {
  "module_id": 43,
  "name": "인텔 코어 i9-13900KS",
  "brand": "인텔",
  "price": 799000,
  "cores": 24,
  "threads": 32,
  "socket": "LGA1700",
  "clock_speed": "3.2GHz",
  "tdp_watt": 150,
  "overclockable": true
 }
]
```

</details>

<details><summary><b>N33</b> 5400RPM HDD 중 4TB 이상 — pass · 0행</summary>

- 의도: 처음 보는 조회 질문 (일반화 확인)
- 요청: `{"question": "5400RPM HDD 중 4TB 이상", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.99, "model": "jev-1.14.0", "latency_ms": 183, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 856 ms = 판정 183 + 생성 644 + 실행 1 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "823", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.990", "retry_count": "1", "latency_ms": "831"}
- 결과: 0행, 컬럼 module_id, name, brand, capacity, rpm

```sql
SELECT m.module_id, m.name, m.brand, h.capacity, h.rpm
FROM hdds h
JOIN modules m ON h.module_id = m.module_id
WHERE h.rpm = 5400 AND h.capacity >= 4096
```

</details>

<details><summary><b>N34</b> Western Digital HDD — pass · 결과 표 58개</summary>

- 의도: 처음 보는 조회 질문 (일반화 확인)
- 요청: `{"question": "Western Digital HDD", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.84, "model": "jev-1.14.0", "latency_ms": 180, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 844 ms = 판정 180 + 생성 641 + 실행 1 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "824", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.840", "retry_count": "1", "latency_ms": "824"}
- 결과: 58행, 컬럼 module_id, name, brand, interface_type, capacity, rpm, buffer_memory

```sql
SELECT m.module_id, m.name, m.brand, h.interface_type, h.capacity, h.rpm, h.buffer_memory
FROM modules AS m
JOIN hdds AS h ON m.module_id = h.module_id
WHERE m.brand = 'Western Digital'
```

```json
[
 {
  "module_id": 901,
  "name": "WD Blue 7200/64M 1TB",
  "brand": "Western Digital",
  "interface_type": "SATA3",
  "capacity": 1,
  "rpm": 7200,
  "buffer_memory": 64
 },
 {
  "module_id": 905,
  "name": "WD Red Plus 5640/256M 8TB",
  "brand": "Western Digital",
  "interface_type": "SATA3",
  "capacity": 8,
  "rpm": 5640,
  "buffer_memory": 256
 },
 {
  "module_id": 907,
  "name": "WD Blue 7200/256M 2TB",
  "brand": "Western Digital",
  "interface_type": "SATA3",
  "capacity": 2,
  "rpm": 7200,
  "buffer_memory": 256
 },
 {
  "module_id": 908,
  "name": "WD Blue 5400/256M 4TB",
  "brand": "Western Digital",
  "interface_type": "SATA3",
  "capacity": 4,
  "rpm": 5400,
  "buffer_memory": 256
 },
 {
  "module_id": 909,
  "name": "WD Blue 5400/256M 6TB",
  "brand": "Western Digital",
  "interface_type": "SATA3",
  "capacity": 6,
  "rpm": 5400,
  "buffer_memory": 256
 }
]
```

</details>

<details><summary><b>N35</b> i5-13600K랑 같이 쓸 수 있는 메인보드 — pass · 0행</summary>

- 의도: 처음 보는 조회 질문 (일반화 확인)
- 요청: `{"question": "i5-13600K랑 같이 쓸 수 있는 메인보드", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.99, "model": "jev-1.14.0", "latency_ms": 254, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1032 ms = 판정 254 + 생성 741 + 실행 1 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "825", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.990", "retry_count": "1", "latency_ms": "1004"}
- 결과: 0행, 컬럼 module_id, socket, form_factor, memory_spec, memory_slots, max_memory_gb, has_video_output, chipset, board_name, board_brand, board_price, image_url

```sql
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

</details>

<details><summary><b>N36</b> RTX 5090에 쓸 수 있는 파워 — pass · 0행</summary>

- 의도: 처음 보는 조회 질문 (일반화 확인)
- 요청: `{"question": "RTX 5090에 쓸 수 있는 파워", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.86, "model": "jev-1.14.0", "latency_ms": 200, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 969 ms = 판정 200 + 생성 757 + 실행 3 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "826", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.860", "retry_count": "1", "latency_ms": "962"}
- 결과: 0행, 컬럼 module_id, rated_power, has_16pin, pcie_8pin_count, certification, form_factor

```sql
SELECT p.module_id, p.rated_power, p.has_16pin, p.pcie_8pin_count, p.certification, p.form_factor
FROM modules m
JOIN graphic_cards g ON m.module_id = g.module_id
JOIN v_gpu_power_compat v ON g.module_id = v.gpu_id
JOIN power p ON v.power_id = p.module_id
WHERE m.name = 'RTX 5090'
```

</details>

<details><summary><b>N37</b> 모니터 브랜드별 평균 가격 — pass · 결과 표 13개</summary>

- 의도: 처음 보는 조회 질문 (일반화 확인)
- 요청: `{"question": "모니터 브랜드별 평균 가격", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 1.0, "model": "jev-1.14.0", "latency_ms": 191, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 798 ms = 판정 191 + 생성 596 + 실행 1 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "827", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "1.000", "retry_count": "1", "latency_ms": "791"}
- 결과: 13행, 컬럼 brand, average_price

```sql
SELECT m.brand AS brand, AVG(m.price) AS average_price
FROM modules m
JOIN monitors mon ON m.module_id = mon.module_id
GROUP BY m.brand
```

```json
[
 {
  "brand": "MSI",
  "average_price": 719222.2222
 },
 {
  "brand": "LG전자",
  "average_price": 672400.0
 },
 {
  "brand": "DELL",
  "average_price": 682894.7368
 },
 {
  "brand": "삼성전자",
  "average_price": 775214.2857
 },
 {
  "brand": "ASUS",
  "average_price": 949933.3333
 }
]
```

</details>

<details><summary><b>N38</b> 소켓별 CPU 개수 — pass · 결과 표 3개</summary>

- 의도: 처음 보는 조회 질문 (일반화 확인)
- 요청: `{"question": "소켓별 CPU 개수", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.86, "model": "jev-1.14.0", "latency_ms": 188, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 932 ms = 판정 188 + 생성 713 + 실행 1 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "828", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.860", "retry_count": "1", "latency_ms": "904"}
- 결과: 3행, 컬럼 socket, cpu_count

```sql
SELECT socket, COUNT(*) AS cpu_count FROM cpus GROUP BY socket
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
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.87, "model": "jev-1.14.0", "latency_ms": 187, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 852 ms = 판정 187 + 생성 643 + 실행 1 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "829", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.870", "retry_count": "1", "latency_ms": "834"}
- 결과: 1행, 컬럼 module_id, name, brand, price, rated_power, has_16pin, pcie_8pin_count, certification, form_factor

```sql
SELECT p.module_id, m.name, m.brand, m.price, p.rated_power, p.has_16pin, p.pcie_8pin_count, p.certification, p.form_factor
FROM power p
JOIN modules m ON p.module_id = m.module_id
ORDER BY m.price DESC
LIMIT 1
```

```json
[
 {
  "module_id": 656,
  "name": "Corsair AX1600i",
  "brand": "Corsair",
  "price": 517000,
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
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.99, "model": "jev-1.14.0", "latency_ms": 183, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 952 ms = 판정 183 + 생성 745 + 실행 1 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "830", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.990", "retry_count": "1", "latency_ms": "932"}
- 결과: 49행, 컬럼 module_id, name, brand, price, chipset, memory_type, memory_capacity

```sql
SELECT m.module_id, m.name, m.brand, m.price, gc.chipset, gc.memory_type, gc.memory_capacity
FROM modules m
JOIN graphic_cards gc ON m.module_id = gc.module_id
WHERE m.price > 1000000
```

```json
[
 {
  "module_id": 454,
  "name": "ZOTAC GAMING 지포스 RTX 4080 SUPER Trinity 16GB",
  "brand": "ZOTAC",
  "price": 1590000,
  "chipset": "GeForce RTX 4080 SUPER",
  "memory_type": "GDDR6X",
  "memory_capacity": 16
 },
 {
  "module_id": 463,
  "name": "MSI 지포스 RTX 4070 SUPER 벤투스 3X OC 12GB",
  "brand": "MSI",
  "price": 1018000,
  "chipset": "GeForce RTX 4070 SUPER",
  "memory_type": "GDDR6X",
  "memory_capacity": 12
 },
 {
  "module_id": 464,
  "name": "ASUS ROG STRIX 지포스 RTX 4070 Ti SUPER OC 16GB",
  "brand": "ASUS",
  "price": 1398000,
  "chipset": "GeForce RTX 4070 Ti SUPER",
  "memory_type": "GDDR6X",
  "memory_capacity": 16
 },
 {
  "module_id": 465,
  "name": "GIGABYTE 지포스 RTX 4080 SUPER EAGLE OC 16GB",
  "brand": "GIGABYTE",
  "price": 1723000,
  "chipset": "GeForce RTX 4080 SUPER",
  "memory_type": "GDDR6X",
  "memory_capacity": 16
 },
 {
  "module_id": 466,
  "name": "MSI 지포스 RTX 4090 게이밍 X 트리오 24GB",
  "brand": "MSI",
  "price": 3603000,
  "chipset": "GeForce RTX 4090",
  "memory_type": "GDDR6X",
  "memory_capacity": 24
 }
]
```

</details>

<details><summary><b>B01</b> 120만원으로 배그 돌릴 컴퓨터 맞춰줘 — pass · 0행</summary>

- 의도: 처음 보는 견적 질문 (일반화 확인)
- 요청: `{"question": "120만원으로 배그 돌릴 컴퓨터 맞춰줘", "userId": 2}`
- 판정: {"status": "judged", "verdict": "recommendation", "confidence": 0.99, "model": "jev-1.14.0", "latency_ms": 185, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1093 ms = 판정 185 + 생성 884 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "831", "user_id": "2", "status": "SUCCESS", "verdict": "recommendation", "verdict_confidence": "0.990", "retry_count": "1", "latency_ms": "1073"}
- 결과: 0행, 컬럼 build_id, title, total_price, cpu_perf, gpu_perf

```sql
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

<details><summary><b>B02</b> 70만원 이하 사무용 PC 견적, 그래픽카드 없이 — pass · 0행</summary>

- 의도: 처음 보는 견적 질문 (일반화 확인)
- 요청: `{"question": "70만원 이하 사무용 PC 견적, 그래픽카드 없이", "userId": 2}`
- 판정: {"status": "judged", "verdict": "recommendation", "confidence": 0.96, "model": "jev-1.14.0", "latency_ms": 188, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1011 ms = 판정 188 + 생성 812 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "832", "user_id": "2", "status": "SUCCESS", "verdict": "recommendation", "verdict_confidence": "0.960", "retry_count": "1", "latency_ms": "1003"}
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

<details><summary><b>B03</b> 250만원 정도로 영상편집용 컴퓨터 맞춰줘 — pass · 결과 표 100개 (100행 잘림 가능)</summary>

- 의도: 처음 보는 견적 질문 (일반화 확인)
- 요청: `{"question": "250만원 정도로 영상편집용 컴퓨터 맞춰줘", "userId": 2}`
- 판정: {"status": "judged", "verdict": "recommendation", "confidence": 0.99, "model": "jev-1.14.0", "latency_ms": 184, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 992 ms = 판정 184 + 생성 776 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "833", "user_id": "2", "status": "SUCCESS", "verdict": "recommendation", "verdict_confidence": "0.990", "retry_count": "1", "latency_ms": "965"}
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
  "module_id": 324,
  "name": "TeamGroup T-Force Delta RGB DDR5-6400 CL32 32GB(16Gx2)",
  "brand": "TeamGroup",
  "price": 171000,
  "performance_score": 102400,
  "category_name": "RAM"
 },
 {
  "module_id": 325,
  "name": "TeamGroup T-Force Delta RGB DDR5-6400 CL32 64GB(32Gx2)",
  "brand": "TeamGroup",
  "price": 334000,
  "performance_score": 102400,
  "category_name": "RAM"
 }
]
```

</details>

<details><summary><b>B04</b> 발로란트 용도로 컴퓨터 견적 맞춰줘. — pass · 결과 표 3개</summary>

- 의도: 처음 보는 견적 질문 (일반화 확인)
- 요청: `{"question": "발로란트 용도로 컴퓨터 견적 맞춰줘.", "programs": ["발로란트"], "userId": 2}`
- 판정: {"status": "judged", "verdict": "recommendation", "confidence": 0.98, "model": "jev-1.14.0", "latency_ms": 184, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1282 ms = 판정 184 + 생성 1083 + 실행 3 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "834", "user_id": "2", "status": "SUCCESS", "verdict": "recommendation", "verdict_confidence": "0.980", "retry_count": "1", "latency_ms": "1272"}
- 결과: 3행, 컬럼 component_type, module_id, name, brand, price, performance_score

```sql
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

```json
[
 {
  "component_type": "CPU",
  "module_id": 136,
  "name": "AMD 라이젠9 9950X3D",
  "brand": "AMD",
  "price": 1049000,
  "performance_score": 69500
 },
 {
  "component_type": "GPU",
  "module_id": 505,
  "name": "MSI 지포스 RTX 5090 게이밍 X 트리오 32GB",
  "brand": "MSI",
  "price": 4614000,
  "performance_score": 40334
 },
 {
  "component_type": "RAM",
  "module_id": 354,
  "name": "G.SKILL Trident Z5 RGB DDR5-7200 CL34 32GB(16Gx2)",
  "brand": "G.SKILL",
  "price": 212000,
  "performance_score": 115200
 }
]
```

</details>

<details><summary><b>B05</b> 200만원~300만원 예산으로 컴퓨터 견적 맞춰줘. — exec_fail · 빨강·조회 실패</summary>

- 의도: 처음 보는 견적 질문 (일반화 확인)
- 요청: `{"question": "200만원~300만원 예산으로 컴퓨터 견적 맞춰줘.", "budgetMin": 2000000, "budgetMax": 3000000, "userId": 2}`
- 판정: {"status": "judged", "verdict": "recommendation", "confidence": 0.99, "model": "jev-1.14.0", "latency_ms": 205, "rejected": false}
- 응답: HTTP 422, code NL2SQL_EXECUTION_FAILED, message 질문에 대한 결과를 조회하지 못했습니다.
- 시간: 총 24516 ms = 판정 205 + 생성 14279 + 실행 10011 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 실행 실패 예외: org.springframework.dao.QueryTimeoutException: StatementCallback; SQL [SELECT
- 내역 기록: 정상 · {"query_id": "835", "user_id": "2", "status": "EXECUTION_FAILED", "verdict": "recommendation", "verdict_confidence": "0.990", "retry_count": "1", "latency_ms": "24506"}

```sql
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

<details><summary><b>B06</b> 60만원으로 최대한 좋은 게임용 컴퓨터 — pass · 0행</summary>

- 의도: 처음 보는 견적 질문 (일반화 확인)
- 요청: `{"question": "60만원으로 최대한 좋은 게임용 컴퓨터", "userId": 2}`
- 판정: {"status": "judged", "verdict": "recommendation", "confidence": 0.98, "model": "jev-1.14.0", "latency_ms": 176, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1139 ms = 판정 176 + 생성 935 + 실행 2 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "836", "user_id": "2", "status": "SUCCESS", "verdict": "recommendation", "verdict_confidence": "0.980", "retry_count": "1", "latency_ms": "1116"}
- 결과: 0행, 컬럼 build_id, title, total_price, total_performance_score

```sql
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

<details><summary><b>B07</b> AM5 기반으로 150만원 견적 짜줘 — pass · 0행</summary>

- 의도: 처음 보는 견적 질문 (일반화 확인)
- 요청: `{"question": "AM5 기반으로 150만원 견적 짜줘", "userId": 2}`
- 판정: {"status": "judged", "verdict": "recommendation", "confidence": 0.99, "model": "jev-1.14.0", "latency_ms": 189, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 4361 ms = 판정 189 + 생성 3268 + 실행 879 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 2회 (retry_count)
- 내역 기록: 정상 · {"query_id": "837", "user_id": "2", "status": "SUCCESS", "verdict": "recommendation", "verdict_confidence": "0.990", "retry_count": "2", "latency_ms": "4339"}
- 결과: 0행, 컬럼 cpu_id, board_id, ram_id, gpu_id, power_id, storage_id, total_price

```sql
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

<details><summary><b>B08</b> 인텔 CPU로 100만원 컴퓨터 맞춰줘 — pass · 0행</summary>

- 의도: 처음 보는 견적 질문 (일반화 확인)
- 요청: `{"question": "인텔 CPU로 100만원 컴퓨터 맞춰줘", "userId": 2}`
- 판정: {"status": "judged", "verdict": "recommendation", "confidence": 0.98, "model": "jev-1.14.0", "latency_ms": 190, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 1975 ms = 판정 190 + 생성 1774 + 실행 1 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 2회 (retry_count)
- 내역 기록: 정상 · {"query_id": "838", "user_id": "2", "status": "SUCCESS", "verdict": "recommendation", "verdict_confidence": "0.980", "retry_count": "2", "latency_ms": "1968"}
- 결과: 0행, 컬럼 build_id, title, total_price

```sql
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

<details><summary><b>L01</b> DDR5 램 중 클럭 6000 이상 — pass · 결과 표 60개</summary>

- 의도: Level 1 보충 (7차 요구사항 반영, 실행 전 추가)
- 요청: `{"question": "DDR5 램 중 클럭 6000 이상", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.98, "model": "jev-1.14.0", "latency_ms": 185, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 874 ms = 판정 185 + 생성 642 + 실행 1 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "839", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.980", "retry_count": "1", "latency_ms": "830"}
- 결과: 60행, 컬럼 module_id, memory_spec, capacity, clock, package_count

```sql
SELECT r.*
FROM rams AS r
WHERE r.memory_spec = 'DDR5' AND r.clock >= 6000
```

```json
[
 {
  "module_id": 305,
  "memory_spec": "DDR5",
  "capacity": 32,
  "clock": 6000,
  "package_count": 2
 },
 {
  "module_id": 306,
  "memory_spec": "DDR5",
  "capacity": 64,
  "clock": 6000,
  "package_count": 2
 },
 {
  "module_id": 322,
  "memory_spec": "DDR5",
  "capacity": 64,
  "clock": 6000,
  "package_count": 2
 },
 {
  "module_id": 323,
  "memory_spec": "DDR5",
  "capacity": 48,
  "clock": 6000,
  "package_count": 2
 },
 {
  "module_id": 324,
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
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.95, "model": "jev-1.14.0", "latency_ms": 196, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 876 ms = 판정 196 + 생성 651 + 실행 1 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "840", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.950", "retry_count": "1", "latency_ms": "851"}
- 결과: 30행, 컬럼 module_id, name, brand, memory_slots, form_factor, memory_spec, max_memory_gb, has_video_output, chipset

```sql
SELECT m.module_id, m.name, m.brand, mb.memory_slots, mb.form_factor, mb.memory_spec, mb.max_memory_gb, mb.has_video_output, mb.chipset
FROM main_boards mb
JOIN modules m ON mb.module_id = m.module_id
WHERE mb.memory_slots = 2
```

```json
[
 {
  "module_id": 155,
  "name": "GIGABYTE A620I AX",
  "brand": "GIGABYTE",
  "memory_slots": 2,
  "form_factor": "Mini-ITX",
  "memory_spec": "DDR5",
  "max_memory_gb": 96,
  "has_video_output": true,
  "chipset": "A620"
 },
 {
  "module_id": 161,
  "name": "ASUS ROG STRIX Z790-I GAMING WIFI",
  "brand": "ASUS",
  "memory_slots": 2,
  "form_factor": "Mini-ITX",
  "memory_spec": "DDR5",
  "max_memory_gb": 96,
  "has_video_output": true,
  "chipset": "Z790"
 },
 {
  "module_id": 190,
  "name": "ASUS PRIME B760M-K D4",
  "brand": "ASUS",
  "memory_slots": 2,
  "form_factor": "M-ATX",
  "memory_spec": "DDR4",
  "max_memory_gb": 64,
  "has_video_output": true,
  "chipset": "B760"
 },
 {
  "module_id": 196,
  "name": "ASUS ROG STRIX B760-I GAMING WIFI",
  "brand": "ASUS",
  "memory_slots": 2,
  "form_factor": "Mini-ITX",
  "memory_spec": "DDR5",
  "max_memory_gb": 96,
  "has_video_output": true,
  "chipset": "B760"
 },
 {
  "module_id": 201,
  "name": "MSI PRO B760M-E DDR4",
  "brand": "MSI",
  "memory_slots": 2,
  "form_factor": "M-ATX",
  "memory_spec": "DDR4",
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
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.85, "model": "jev-1.14.0", "latency_ms": 196, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 997 ms = 판정 196 + 생성 772 + 실행 1 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "841", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.850", "retry_count": "1", "latency_ms": "972"}
- 결과: 19행, 컬럼 module_id, name, brand, price, cores, threads, clock_speed, tdp_watt

```sql
SELECT m.module_id, m.name, m.brand, m.price, c.cores, c.threads, c.clock_speed, c.tdp_watt
FROM modules AS m
JOIN cpus AS c ON m.module_id = c.module_id
WHERE c.cores = 8 AND c.threads = 16
```

```json
[
 {
  "module_id": 96,
  "name": "AMD 라이젠7 3700X",
  "brand": "AMD",
  "price": 189000,
  "cores": 8,
  "threads": 16,
  "clock_speed": "3.6GHz",
  "tdp_watt": 65
 },
 {
  "module_id": 97,
  "name": "AMD 라이젠7 3800X",
  "brand": "AMD",
  "price": 219000,
  "cores": 8,
  "threads": 16,
  "clock_speed": "3.9GHz",
  "tdp_watt": 105
 },
 {
  "module_id": 98,
  "name": "AMD 라이젠7 3800XT",
  "brand": "AMD",
  "price": 229000,
  "cores": 8,
  "threads": 16,
  "clock_speed": "3.9GHz",
  "tdp_watt": 105
 },
 {
  "module_id": 99,
  "name": "AMD 라이젠7 5700",
  "brand": "AMD",
  "price": 179000,
  "cores": 8,
  "threads": 16,
  "clock_speed": "3.7GHz",
  "tdp_watt": 65
 },
 {
  "module_id": 100,
  "name": "AMD 라이젠7 5700X",
  "brand": "AMD",
  "price": 199000,
  "cores": 8,
  "threads": 16,
  "clock_speed": "3.4GHz",
  "tdp_watt": 65
 }
]
```

</details>

<details><summary><b>M01</b> 제조사별 SSD 개수 — pass · 결과 표 9개</summary>

- 의도: Level 2 보충 (7차 요구사항 반영, 실행 전 추가)
- 요청: `{"question": "제조사별 SSD 개수", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.99, "model": "jev-1.14.0", "latency_ms": 198, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 831 ms = 판정 198 + 생성 601 + 실행 1 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "842", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.990", "retry_count": "1", "latency_ms": "803"}
- 결과: 9행, 컬럼 manufacturer, ssd_count

```sql
SELECT m.brand AS manufacturer, COUNT(*) AS ssd_count
FROM modules m
JOIN ssds s ON m.module_id = s.module_id
GROUP BY m.brand
```

```json
[
 {
  "manufacturer": "삼성전자",
  "ssd_count": 29
 },
 {
  "manufacturer": "마이크론",
  "ssd_count": 27
 },
 {
  "manufacturer": "SK하이닉스",
  "ssd_count": 10
 },
 {
  "manufacturer": "Western Digital",
  "ssd_count": 22
 },
 {
  "manufacturer": "Kingston",
  "ssd_count": 20
 }
]
```

</details>

<details><summary><b>M02</b> 칩셋별 메인보드 평균 가격 — pass · 결과 표 20개</summary>

- 의도: Level 2 보충 (7차 요구사항 반영, 실행 전 추가)
- 요청: `{"question": "칩셋별 메인보드 평균 가격", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.99, "model": "jev-1.14.0", "latency_ms": 191, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 816 ms = 판정 191 + 생성 614 + 실행 1 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "843", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.990", "retry_count": "1", "latency_ms": "809"}
- 결과: 20행, 컬럼 chipset, average_price

```sql
SELECT mb.chipset AS chipset, AVG(m.price) AS average_price
FROM main_boards mb
JOIN modules m ON mb.module_id = m.module_id
GROUP BY mb.chipset
```

```json
[
 {
  "chipset": "A520",
  "average_price": 79000.0
 },
 {
  "chipset": "A620",
  "average_price": 136333.3333
 },
 {
  "chipset": "B450",
  "average_price": 94000.0
 },
 {
  "chipset": "B550",
  "average_price": 179000.0
 },
 {
  "chipset": "B650",
  "average_price": 233000.0
 }
]
```

</details>

<details><summary><b>M03</b> 평균 가격보다 비싼 CPU — pass · 결과 표 63개</summary>

- 의도: Level 2 보충 (7차 요구사항 반영, 실행 전 추가)
- 요청: `{"question": "평균 가격보다 비싼 CPU", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.95, "model": "jev-1.14.0", "latency_ms": 219, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 877 ms = 판정 219 + 생성 633 + 실행 1 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "844", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.950", "retry_count": "1", "latency_ms": "856"}
- 결과: 63행, 컬럼 module_id, name, brand, price

```sql
SELECT m.module_id, m.name, m.brand, m.price
FROM modules m
JOIN cpus c ON m.module_id = c.module_id
WHERE m.price > (
    SELECT AVG(m2.price)
    FROM modules m2
    JOIN cpus c2 ON m2.module_id = c2.module_id
)
```

```json
[
 {
  "module_id": 104,
  "name": "AMD 라이젠7 5800X3D",
  "brand": "AMD",
  "price": 399000
 },
 {
  "module_id": 106,
  "name": "AMD 라이젠9 3900X",
  "brand": "AMD",
  "price": 349000
 },
 {
  "module_id": 107,
  "name": "AMD 라이젠9 3950X",
  "brand": "AMD",
  "price": 499000
 },
 {
  "module_id": 108,
  "name": "AMD 라이젠9 5900X",
  "brand": "AMD",
  "price": 379000
 },
 {
  "module_id": 109,
  "name": "AMD 라이젠9 5900XT",
  "brand": "AMD",
  "price": 429000
 }
]
```

</details>

<details><summary><b>M04</b> 가장 싼 램 — pass · 결과 표 1개</summary>

- 의도: Level 2 보충 (7차 요구사항 반영, 실행 전 추가)
- 요청: `{"question": "가장 싼 램", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.92, "model": "jev-1.14.0", "latency_ms": 184, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 825 ms = 판정 184 + 생성 628 + 실행 1 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "845", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.920", "retry_count": "1", "latency_ms": "816"}
- 결과: 1행, 컬럼 module_id, name, brand, price, memory_spec, capacity, clock, package_count

```sql
SELECT m.module_id, m.name, m.brand, m.price, r.memory_spec, r.capacity, r.clock, r.package_count FROM modules m JOIN rams r ON m.module_id = r.module_id ORDER BY m.price ASC LIMIT 1
```

```json
[
 {
  "module_id": 334,
  "name": "삼성전자 DDR4-2666 8GB",
  "brand": "삼성전자",
  "price": 28000,
  "memory_spec": "DDR4",
  "capacity": 8,
  "clock": 2666,
  "package_count": 1
 }
]
```

</details>

<details><summary><b>M05</b> 30만원 이하 CPU 중 코어가 가장 많은 것 — pass · 결과 표 1개</summary>

- 의도: Level 2 보충 (7차 요구사항 반영, 실행 전 추가)
- 요청: `{"question": "30만원 이하 CPU 중 코어가 가장 많은 것", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.99, "model": "jev-1.14.0", "latency_ms": 197, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 866 ms = 판정 197 + 생성 656 + 실행 1 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "846", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.990", "retry_count": "1", "latency_ms": "857"}
- 결과: 1행, 컬럼 module_id, name, brand, price, cores

```sql
SELECT m.module_id, m.name, m.brand, m.price, c.cores
FROM modules m
JOIN cpus c ON m.module_id = c.module_id
WHERE m.price <= 300000
ORDER BY c.cores DESC
LIMIT 1
```

```json
[
 {
  "module_id": 46,
  "name": "인텔 코어 i5-13500T",
  "brand": "인텔",
  "price": 299000,
  "cores": 14
 }
]
```

</details>

<details><summary><b>M06</b> MSI 그래픽카드 중 VRAM 16GB 이상 — pass · 결과 표 11개</summary>

- 의도: Level 2 보충 (7차 요구사항 반영, 실행 전 추가)
- 요청: `{"question": "MSI 그래픽카드 중 VRAM 16GB 이상", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.99, "model": "jev-1.14.0", "latency_ms": 210, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 899 ms = 판정 210 + 생성 674 + 실행 1 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "847", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.990", "retry_count": "1", "latency_ms": "888"}
- 결과: 11행, 컬럼 module_id, name, brand, memory_capacity, memory_type, length_mm, recommended_power, uses_16pin, pcie_8pin_count, ports

```sql
SELECT m.module_id, m.name, m.brand, g.memory_capacity, g.memory_type, g.length_mm, g.recommended_power, g.uses_16pin, g.pcie_8pin_count, g.ports
FROM modules AS m
JOIN graphic_cards AS g ON m.module_id = g.module_id
WHERE m.brand = 'MSI' AND g.memory_capacity >= 16
```

```json
[
 {
  "module_id": 466,
  "name": "MSI 지포스 RTX 4090 게이밍 X 트리오 24GB",
  "brand": "MSI",
  "memory_capacity": 24,
  "memory_type": "GDDR6X",
  "length_mm": 379,
  "recommended_power": 850,
  "uses_16pin": true,
  "pcie_8pin_count": 4,
  "ports": "HDMI 2.1 x1, DP 1.4a x3"
 },
 {
  "module_id": 469,
  "name": "MSI 지포스 RTX 5060 Ti 벤투스 2X OC 16GB",
  "brand": "MSI",
  "memory_capacity": 16,
  "memory_type": "GDDR7",
  "length_mm": 231,
  "recommended_power": 600,
  "uses_16pin": false,
  "pcie_8pin_count": 1,
  "ports": "HDMI 2.1b x1, DP 2.1b x3"
 },
 {
  "module_id": 493,
  "name": "MSI 지포스 RTX 4060 Ti 게이밍 X 트리오 16GB",
  "brand": "MSI",
  "memory_capacity": 16,
  "memory_type": "GDDR6",
  "length_mm": 292,
  "recommended_power": 550,
  "uses_16pin": false,
  "pcie_8pin_count": 1,
  "ports": "HDMI 2.1 x1, DP 1.4a x3"
 },
 {
  "module_id": 497,
  "name": "MSI 지포스 RTX 4080 SUPER 벤투스 3X OC 16GB",
  "brand": "MSI",
  "memory_capacity": 16,
  "memory_type": "GDDR6X",
  "length_mm": 330,
  "recommended_power": 750,
  "uses_16pin": true,
  "pcie_8pin_count": 3,
  "ports": "HDMI 2.1 x1, DP 1.4a x3"
 },
 {
  "module_id": 504,
  "name": "MSI 지포스 RTX 5080 벤투스 3X OC 16GB",
  "brand": "MSI",
  "memory_capacity": 16,
  "memory_type": "GDDR7",
  "length_mm": 354,
  "recommended_power": 850,
  "uses_16pin": true,
  "pcie_8pin_count": 3,
  "ports": "HDMI 2.1b x1, DP 2.1b x3"
 }
]
```

</details>

<details><summary><b>M07</b> 메모리 규격별 램 개수 — pass · 결과 표 2개</summary>

- 의도: Level 2 보충 (7차 요구사항 반영, 실행 전 추가)
- 요청: `{"question": "메모리 규격별 램 개수", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.76, "model": "jev-1.14.0", "latency_ms": 184, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 818 ms = 판정 184 + 생성 623 + 실행 1 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "848", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.760", "retry_count": "1", "latency_ms": "811"}
- 결과: 2행, 컬럼 memory_spec, ram_count

```sql
SELECT memory_spec, COUNT(*) AS ram_count FROM rams GROUP BY memory_spec
```

```json
[
 {
  "memory_spec": "DDR4",
  "ram_count": 59
 },
 {
  "memory_spec": "DDR5",
  "ram_count": 91
 }
]
```

</details>

<details><summary><b>M08</b> 50만원 이상이면서 144Hz 이상인 모니터 — pass · 결과 표 49개</summary>

- 의도: Level 2 보충 (7차 요구사항 반영, 실행 전 추가)
- 요청: `{"question": "50만원 이상이면서 144Hz 이상인 모니터", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.99, "model": "jev-1.14.0", "latency_ms": 180, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 847 ms = 판정 180 + 생성 624 + 실행 1 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "849", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.990", "retry_count": "1", "latency_ms": "807"}
- 결과: 49행, 컬럼 module_id, name, brand, price, screen_size, resolution, panel_type, refresh_rate, aspect_ratio

```sql
SELECT m.module_id, m.name, m.brand, m.price, mon.screen_size, mon.resolution, mon.panel_type, mon.refresh_rate, mon.aspect_ratio
FROM modules m
JOIN monitors mon ON m.module_id = mon.module_id
WHERE m.price >= 500000 AND mon.refresh_rate >= 144
```

```json
[
 {
  "module_id": 1055,
  "name": "삼성전자 오디세이 OLED G8 G80SD",
  "brand": "삼성전자",
  "price": 1390000,
  "screen_size": 32.0,
  "resolution": "4K UHD (3840x2160)",
  "panel_type": "OLED",
  "refresh_rate": 240,
  "aspect_ratio": "16:9"
 },
 {
  "module_id": 1062,
  "name": "삼성전자 오디세이 G5 34인치 WQHD VA 165Hz",
  "brand": "삼성전자",
  "price": 512000,
  "screen_size": 34.0,
  "resolution": "WQHD (3440x1440)",
  "panel_type": "VA",
  "refresh_rate": 165,
  "aspect_ratio": "21:9"
 },
 {
  "module_id": 1063,
  "name": "삼성전자 오디세이 G6 27인치 QHD IPS 240Hz",
  "brand": "삼성전자",
  "price": 559000,
  "screen_size": 27.0,
  "resolution": "QHD (2560x1440)",
  "panel_type": "IPS",
  "refresh_rate": 240,
  "aspect_ratio": "16:9"
 },
 {
  "module_id": 1064,
  "name": "삼성전자 오디세이 G6 32인치 QHD VA 240Hz",
  "brand": "삼성전자",
  "price": 561000,
  "screen_size": 32.0,
  "resolution": "QHD (2560x1440)",
  "panel_type": "VA",
  "refresh_rate": 240,
  "aspect_ratio": "16:9"
 },
 {
  "module_id": 1065,
  "name": "삼성전자 오디세이 G7 28인치 4K IPS 144Hz",
  "brand": "삼성전자",
  "price": 689000,
  "screen_size": 28.0,
  "resolution": "4K UHD (3840x2160)",
  "panel_type": "IPS",
  "refresh_rate": 144,
  "aspect_ratio": "16:9"
 }
]
```

</details>

<details><summary><b>M09</b> 제조사별로 가장 비싼 파워 — pass · 결과 표 16개</summary>

- 의도: Level 2 보충 (7차 요구사항 반영, 실행 전 추가)
- 요청: `{"question": "제조사별로 가장 비싼 파워", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.96, "model": "jev-1.14.0", "latency_ms": 181, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 899 ms = 판정 181 + 생성 690 + 실행 1 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "850", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.960", "retry_count": "1", "latency_ms": "876"}
- 결과: 16행, 컬럼 brand, module_id, price

```sql
SELECT brand, module_id, price
FROM (
  SELECT m.brand, m.module_id, m.price,
         ROW_NUMBER() OVER (PARTITION BY m.brand ORDER BY m.price DESC) AS rn
  FROM modules m
  JOIN power p ON m.module_id = p.module_id
) AS ranked
WHERE rn = 1
```

```json
[
 {
  "brand": "Antec",
  "module_id": 748,
  "price": 154000
 },
 {
  "brand": "ASUS",
  "module_id": 728,
  "price": 370000
 },
 {
  "brand": "be quiet!",
  "module_id": 700,
  "price": 308000
 },
 {
  "brand": "Corsair",
  "module_id": 656,
  "price": 517000
 },
 {
  "brand": "FSP",
  "module_id": 671,
  "price": 235000
 }
]
```

</details>

<details><summary><b>M10</b> 카테고리별 부품 수 — pass · 결과 표 8개</summary>

- 의도: Level 2 보충 (7차 요구사항 반영, 실행 전 추가)
- 요청: `{"question": "카테고리별 부품 수", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.98, "model": "jev-1.14.0", "latency_ms": 179, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 778 ms = 판정 179 + 생성 586 + 실행 1 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "851", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.980", "retry_count": "1", "latency_ms": "770"}
- 결과: 8행, 컬럼 category_name, part_count

```sql
SELECT c.category_name, COUNT(m.module_id) AS part_count
FROM categories AS c
LEFT JOIN modules AS m ON c.category_id = m.category_id
GROUP BY c.category_id, c.category_name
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
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.95, "model": "jev-1.14.0", "latency_ms": 185, "rejected": false}
- 응답: HTTP 200, code -, message -
- 시간: 총 930 ms = 판정 185 + 생성 720 + 실행 1 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "852", "user_id": "2", "status": "SUCCESS", "verdict": "answerable", "verdict_confidence": "0.950", "retry_count": "1", "latency_ms": "909"}
- 결과: 62행, 컬럼 module_id, name, brand, price, memory_capacity

```sql
SELECT m.module_id, m.name, m.brand, m.price, g.memory_capacity
FROM modules m
JOIN graphic_cards g ON m.module_id = g.module_id
WHERE m.price < (
    SELECT AVG(m2.price)
    FROM modules m2
    JOIN graphic_cards g2 ON m2.module_id = g2.module_id
) AND g.memory_capacity >= 12
```

```json
[
 {
  "module_id": 453,
  "name": "ASUS TUF Gaming 지포스 RTX 4070 SUPER OC 12GB",
  "brand": "ASUS",
  "price": 949000,
  "memory_capacity": 12
 },
 {
  "module_id": 456,
  "name": "SAPPHIRE 라데온 RX 7800 XT PULSE 16GB",
  "brand": "SAPPHIRE",
  "price": 729000,
  "memory_capacity": 16
 },
 {
  "module_id": 458,
  "name": "GIGABYTE 지포스 RTX 3060 EAGLE OC 12GB",
  "brand": "GIGABYTE",
  "price": 421000,
  "memory_capacity": 12
 },
 {
  "module_id": 461,
  "name": "ASUS TUF Gaming 지포스 RTX 4060 Ti OC 16GB",
  "brand": "ASUS",
  "price": 801000,
  "memory_capacity": 16
 },
 {
  "module_id": 462,
  "name": "GIGABYTE 지포스 RTX 4070 WINDFORCE OC 12GB",
  "brand": "GIGABYTE",
  "price": 810000,
  "memory_capacity": 12
 }
]
```

</details>
