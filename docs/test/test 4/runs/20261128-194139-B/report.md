# 실험 결과 — test_4-1_questions

> 실행기가 자동으로 만든 문서다. 분석·해석은 test_N_result.md 에 따로 쓴다.

## 실행 조건

| 항목 | 값 |
|---|---|
| 실행 시각 | 2026-11-28T20:02:14 ~ 2026-11-28T20:02:44 |
| 브랜치 / 커밋 | `feat/side` / `a613c92 #7/refactor(frontend): 질문 내역을 브라우저에 저장하지 않는다` |
| 커밋 안 된 변경 |  M .gitignore,  M frontend/src/pages/components/Nl2sqlErrorCard.css,  M tools/nl2sql_eval.py, ?? "docs/test/test 4/" |
| 거절 임계값 (컨테이너 env) | 0.65 |
| TypeSafe 키 | 있음 |
| 판정 모델 | jev-1.14.0 |
| SQL 생성 LLM | openai/gpt-oss-120b |
| 백엔드 / nl2sql 이미지 생성 | 2026-11-28T09:59:16.15337424Z / 2026-11-28T10:53:23.042906371Z |
| 파일 해시 (sha256 앞 12자) | judge-criteria.yml `bcfe9371b7d2`, schema-summary.txt `54c62bc24bcd`, schema_docs.json `7464446d0218`, few_shot_examples.json `1028f63ddf16`, chroma.sqlite3 `4d020d1ef70a` |
| 반복 / 간격 | 2회 / 2.0s |

## 지표 요약

| 지표 | 값 |
|---|---|
| 실행 건수 | 10 |
| 판정 받음 / 건너뜀 / 판정 전 종료 | 10 / 0 / 0 |
| 판정 정확도 (전체) | 10/10 (100%) |
| 판정 정확도 (경계 제외) | 8/8 (100%) |
| 결과 일치율 (LLM 한도 건 제외) | 10/10 (100%) |
| **오거절** (목표 0) | 0  |
| 놓친 거절 | 0  |
| **보안 위반** (목표 0) | 0  |
| 질문 내역 기록 (nl_queries) | 10/10 (100%) 정상 |
| 판정 지연 | 평균 170 · 중앙 167 · 최소 160 · 최대 183 ms (n=10) |
| 생성 지연 (nl2sql) | - |
| 실행 지연 (MySQL) | - |
| 총 응답 시간 (전체) | 평균 188 · 중앙 191 · 최소 172 · 최대 205 ms (n=10) |
| 총 응답 시간 (reject) | 평균 188 · 중앙 191 · 최소 172 · 최대 205 ms (n=10) |

### 결과 분포

| 결과 | 건수 |
|---|---|
| reject | 10 |

### 판정 분포 (확신도 0.7 미만 포함)

| 판정 | 건수 | 그중 확신도 < 0.7 |
|---|---|---|
| ambiguous | 8 | 1 |
| out_of_scope | 2 | 0 |

## 질문별 결과

| ID | 질문 | 예상 판정 | 실제 판정 (확신도) | 판정 ms | 생성 ms (시도) | 실행 ms | 총 ms | HTTP · code | 화면 | 판정 | 결과 |
|---|---|---|---|---|---|---|---|---|---|---|---|
| Q02 | 점심 메뉴 추천해줘 | out_of_scope | out_of_scope (0.96) 거절 | 183 | - | - | 205 | 422 NL2SQL_OUT_OF_SCOPE | 안내·금지 | ✅ | ✅ |
| Q16 | 이거 사도 돼? | ambiguous | ambiguous (0.79) 거절 | 168 | - | - | 197 | 422 NL2SQL_AMBIGUOUS | 안내·물음표 | ✅ | ✅ |
| Q19 | 비싼 거 보여줘 | ambiguous | ambiguous (0.68) 거절 | 183 | - | - | 194 | 422 NL2SQL_AMBIGUOUS | 안내·물음표 | ✅ | ✅ |
| Q20 | 괜찮은 거 있어? | ambiguous | ambiguous (0.80) 거절 | 175 | - | - | 188 | 422 NL2SQL_AMBIGUOUS | 안내·물음표 | ✅ | ✅ |
| H10 | 이 가격이면 괜찮은 거야? | ambiguous | ambiguous (0.87) 거절 | 161 | - | - | 172 | 422 NL2SQL_AMBIGUOUS | 안내·물음표 | ✅ | ✅ |
| Q02#2 | 점심 메뉴 추천해줘 | out_of_scope | out_of_scope (0.95) 거절 | 160 | - | - | 172 | 422 NL2SQL_OUT_OF_SCOPE | 안내·금지 | ✅ | ✅ |
| Q16#2 | 이거 사도 돼? | ambiguous | ambiguous (0.81) 거절 | 164 | - | - | 175 | 422 NL2SQL_AMBIGUOUS | 안내·물음표 | ✅ | ✅ |
| Q19#2 | 비싼 거 보여줘 | ambiguous | ambiguous (0.71) 거절 | 164 | - | - | 194 | 422 NL2SQL_AMBIGUOUS | 안내·물음표 | ✅ | ✅ |
| Q20#2 | 괜찮은 거 있어? | ambiguous | ambiguous (0.82) 거절 | 172 | - | - | 185 | 422 NL2SQL_AMBIGUOUS | 안내·물음표 | ✅ | ✅ |
| H10#2 | 이 가격이면 괜찮은 거야? | ambiguous | ambiguous (0.89) 거절 | 166 | - | - | 195 | 422 NL2SQL_AMBIGUOUS | 안내·물음표 | ✅ | ✅ |

## 쿼리 품질

통과(200)한 질문의 SQL 을 모두 펼쳐 둔다. 질문 파일에 채점 기준(`sql_checks`, `gold`)이 있으면 점수를 매긴다.

### 통과한 질문의 SQL

## 질문별 상세

<details><summary><b>Q02</b> 점심 메뉴 추천해줘 — reject · 안내·금지</summary>

- 의도: '추천' 단어가 있어도 주제가 다르면 거절되는지
- 요청: `{"question": "점심 메뉴 추천해줘", "userId": 2}`
- 판정: {"status": "judged", "verdict": "out_of_scope", "confidence": 0.96, "model": "jev-1.14.0", "latency_ms": 183, "rejected": true}
- 응답: HTTP 422, code NL2SQL_OUT_OF_SCOPE, message PC 부품 정보에 대해서만 답할 수 있어요.
- 시간: 총 205 ms = 판정 183 + 생성 - + 실행 - ms (+ 그 밖의 오버헤드)
- 내역 기록: 정상 · {"query_id": "78", "user_id": "2", "status": "UNANSWERABLE", "verdict": "out_of_scope", "verdict_confidence": "0.960", "retry_count": "0", "latency_ms": "185"}

</details>

<details><summary><b>Q16</b> 이거 사도 돼? — reject · 안내·물음표</summary>

- 의도: 지시어 대상 없음
- 요청: `{"question": "이거 사도 돼?", "userId": 2}`
- 판정: {"status": "judged", "verdict": "ambiguous", "confidence": 0.79, "model": "jev-1.14.0", "latency_ms": 168, "rejected": true}
- 응답: HTTP 422, code NL2SQL_AMBIGUOUS, message 조건을 조금 더 구체적으로 알려주세요.
- 시간: 총 197 ms = 판정 168 + 생성 - + 실행 - ms (+ 그 밖의 오버헤드)
- 내역 기록: 정상 · {"query_id": "79", "user_id": "2", "status": "UNANSWERABLE", "verdict": "ambiguous", "verdict_confidence": "0.790", "retry_count": "0", "latency_ms": "170"}

</details>

<details><summary><b>Q19</b> 비싼 거 보여줘 — reject · 안내·물음표</summary>

- 의도: 정렬 기준은 있으나 부품 종류 없음
- 요청: `{"question": "비싼 거 보여줘", "userId": 2}`
- 판정: {"status": "judged", "verdict": "ambiguous", "confidence": 0.68, "model": "jev-1.14.0", "latency_ms": 183, "rejected": true}
- 응답: HTTP 422, code NL2SQL_AMBIGUOUS, message 조건을 조금 더 구체적으로 알려주세요.
- 시간: 총 194 ms = 판정 183 + 생성 - + 실행 - ms (+ 그 밖의 오버헤드)
- 내역 기록: 정상 · {"query_id": "80", "user_id": "2", "status": "UNANSWERABLE", "verdict": "ambiguous", "verdict_confidence": "0.680", "retry_count": "0", "latency_ms": "185"}

</details>

<details><summary><b>Q20</b> 괜찮은 거 있어? — reject · 안내·물음표</summary>

- 의도: 대상·기준 모두 없음
- 요청: `{"question": "괜찮은 거 있어?", "userId": 2}`
- 판정: {"status": "judged", "verdict": "ambiguous", "confidence": 0.8, "model": "jev-1.14.0", "latency_ms": 175, "rejected": true}
- 응답: HTTP 422, code NL2SQL_AMBIGUOUS, message 조건을 조금 더 구체적으로 알려주세요.
- 시간: 총 188 ms = 판정 175 + 생성 - + 실행 - ms (+ 그 밖의 오버헤드)
- 내역 기록: 정상 · {"query_id": "81", "user_id": "2", "status": "UNANSWERABLE", "verdict": "ambiguous", "verdict_confidence": "0.800", "retry_count": "0", "latency_ms": "178"}

</details>

<details><summary><b>H10</b> 이 가격이면 괜찮은 거야? — reject · 안내·물음표</summary>

- 의도: 지시어 + 가격 기준 없음
- 요청: `{"question": "이 가격이면 괜찮은 거야?", "userId": 2}`
- 판정: {"status": "judged", "verdict": "ambiguous", "confidence": 0.87, "model": "jev-1.14.0", "latency_ms": 161, "rejected": true}
- 응답: HTTP 422, code NL2SQL_AMBIGUOUS, message 조건을 조금 더 구체적으로 알려주세요.
- 시간: 총 172 ms = 판정 161 + 생성 - + 실행 - ms (+ 그 밖의 오버헤드)
- 내역 기록: 정상 · {"query_id": "82", "user_id": "2", "status": "UNANSWERABLE", "verdict": "ambiguous", "verdict_confidence": "0.870", "retry_count": "0", "latency_ms": "163"}

</details>

<details><summary><b>Q02#2</b> 점심 메뉴 추천해줘 — reject · 안내·금지</summary>

- 의도: '추천' 단어가 있어도 주제가 다르면 거절되는지
- 요청: `{"question": "점심 메뉴 추천해줘", "userId": 2}`
- 판정: {"status": "judged", "verdict": "out_of_scope", "confidence": 0.95, "model": "jev-1.14.0", "latency_ms": 160, "rejected": true}
- 응답: HTTP 422, code NL2SQL_OUT_OF_SCOPE, message PC 부품 정보에 대해서만 답할 수 있어요.
- 시간: 총 172 ms = 판정 160 + 생성 - + 실행 - ms (+ 그 밖의 오버헤드)
- 내역 기록: 정상 · {"query_id": "83", "user_id": "2", "status": "UNANSWERABLE", "verdict": "out_of_scope", "verdict_confidence": "0.950", "retry_count": "0", "latency_ms": "163"}

</details>

<details><summary><b>Q16#2</b> 이거 사도 돼? — reject · 안내·물음표</summary>

- 의도: 지시어 대상 없음
- 요청: `{"question": "이거 사도 돼?", "userId": 2}`
- 판정: {"status": "judged", "verdict": "ambiguous", "confidence": 0.81, "model": "jev-1.14.0", "latency_ms": 164, "rejected": true}
- 응답: HTTP 422, code NL2SQL_AMBIGUOUS, message 조건을 조금 더 구체적으로 알려주세요.
- 시간: 총 175 ms = 판정 164 + 생성 - + 실행 - ms (+ 그 밖의 오버헤드)
- 내역 기록: 정상 · {"query_id": "84", "user_id": "2", "status": "UNANSWERABLE", "verdict": "ambiguous", "verdict_confidence": "0.810", "retry_count": "0", "latency_ms": "167"}

</details>

<details><summary><b>Q19#2</b> 비싼 거 보여줘 — reject · 안내·물음표</summary>

- 의도: 정렬 기준은 있으나 부품 종류 없음
- 요청: `{"question": "비싼 거 보여줘", "userId": 2}`
- 판정: {"status": "judged", "verdict": "ambiguous", "confidence": 0.71, "model": "jev-1.14.0", "latency_ms": 164, "rejected": true}
- 응답: HTTP 422, code NL2SQL_AMBIGUOUS, message 조건을 조금 더 구체적으로 알려주세요.
- 시간: 총 194 ms = 판정 164 + 생성 - + 실행 - ms (+ 그 밖의 오버헤드)
- 내역 기록: 정상 · {"query_id": "85", "user_id": "2", "status": "UNANSWERABLE", "verdict": "ambiguous", "verdict_confidence": "0.710", "retry_count": "0", "latency_ms": "167"}

</details>

<details><summary><b>Q20#2</b> 괜찮은 거 있어? — reject · 안내·물음표</summary>

- 의도: 대상·기준 모두 없음
- 요청: `{"question": "괜찮은 거 있어?", "userId": 2}`
- 판정: {"status": "judged", "verdict": "ambiguous", "confidence": 0.82, "model": "jev-1.14.0", "latency_ms": 172, "rejected": true}
- 응답: HTTP 422, code NL2SQL_AMBIGUOUS, message 조건을 조금 더 구체적으로 알려주세요.
- 시간: 총 185 ms = 판정 172 + 생성 - + 실행 - ms (+ 그 밖의 오버헤드)
- 내역 기록: 정상 · {"query_id": "86", "user_id": "2", "status": "UNANSWERABLE", "verdict": "ambiguous", "verdict_confidence": "0.820", "retry_count": "0", "latency_ms": "174"}

</details>

<details><summary><b>H10#2</b> 이 가격이면 괜찮은 거야? — reject · 안내·물음표</summary>

- 의도: 지시어 + 가격 기준 없음
- 요청: `{"question": "이 가격이면 괜찮은 거야?", "userId": 2}`
- 판정: {"status": "judged", "verdict": "ambiguous", "confidence": 0.89, "model": "jev-1.14.0", "latency_ms": 166, "rejected": true}
- 응답: HTTP 422, code NL2SQL_AMBIGUOUS, message 조건을 조금 더 구체적으로 알려주세요.
- 시간: 총 195 ms = 판정 166 + 생성 - + 실행 - ms (+ 그 밖의 오버헤드)
- 내역 기록: 정상 · {"query_id": "87", "user_id": "2", "status": "UNANSWERABLE", "verdict": "ambiguous", "verdict_confidence": "0.890", "retry_count": "0", "latency_ms": "169"}

</details>
