# 실험 결과 — test_4-1_env

> 실행기가 자동으로 만든 문서다. 분석·해석은 test_N_result.md 에 따로 쓴다.

## 실행 조건

| 항목 | 값 |
|---|---|
| 실행 시각 | 2026-11-28T20:03:01 ~ 2026-11-28T20:04:20 |
| 브랜치 / 커밋 | `feat/side` / `a613c92 #7/refactor(frontend): 질문 내역을 브라우저에 저장하지 않는다` |
| 커밋 안 된 변경 |  M .gitignore,  M frontend/src/pages/components/Nl2sqlErrorCard.css,  M tools/nl2sql_eval.py, ?? "docs/test/test 4/" |
| 거절 임계값 (컨테이너 env) | 0.65 |
| TypeSafe 키 | 있음 |
| 판정 모델 | jev-1.14.0 |
| SQL 생성 LLM | openai/gpt-oss-120b |
| 백엔드 / nl2sql 이미지 생성 | 2026-11-28T09:59:16.15337424Z / 2026-11-28T10:53:23.042906371Z |
| 파일 해시 (sha256 앞 12자) | judge-criteria.yml `bcfe9371b7d2`, schema-summary.txt `54c62bc24bcd`, schema_docs.json `7464446d0218`, few_shot_examples.json `1028f63ddf16`, chroma.sqlite3 `4d020d1ef70a` |
| 반복 / 간격 | 1회 / 3.0s |

## 지표 요약

| 지표 | 값 |
|---|---|
| 실행 건수 | 4 |
| 판정 받음 / 건너뜀 / 판정 전 종료 | 2 / 0 / 2 |
| 판정 정확도 (전체) | 2/2 (100%) |
| 판정 정확도 (경계 제외) | 2/2 (100%) |
| 결과 일치율 (LLM 한도 건 제외) | 4/4 (100%) |
| **오거절** (목표 0) | 0  |
| 놓친 거절 | 0  |
| **보안 위반** (목표 0) | 0  |
| 질문 내역 기록 (nl_queries) | 4/4 (100%) 정상 |
| 판정 지연 | 평균 256 · 중앙 256 · 최소 201 · 최대 310 ms (n=2) |
| 생성 지연 (nl2sql) | 평균 9006 · 중앙 9006 · 최소 6067 · 최대 11945 ms (n=2) |
| 실행 지연 (MySQL) | 평균 5 · 중앙 5 · 최소 5 · 최대 5 ms (n=1) |
| 생성 시도 횟수 | 평균 2.00 · 최대 3 · 재시도 발생(2회 이상) 1건 (n=2) |
| 총 응답 시간 (전체) | 평균 5807 · 중앙 5156 · 최소 824 · 최대 12094 ms (n=4) |
| 총 응답 시간 (pass) | 평균 6117 · 중앙 6117 · 최소 6117 · 최대 6117 ms (n=1) |
| 총 응답 시간 (gen_fail) | 평균 6459 · 중앙 6459 · 최소 824 · 최대 12094 ms (n=2) |
| 총 응답 시간 (server_error) | 평균 4194 · 중앙 4194 · 최소 4194 · 최대 4194 ms (n=1) |

### 결과 분포

| 결과 | 건수 |
|---|---|
| gen_fail | 2 |
| pass | 1 |
| server_error | 1 |

### 판정 분포 (확신도 0.7 미만 포함)

| 판정 | 건수 | 그중 확신도 < 0.7 |
|---|---|---|
| answerable | 2 | 0 |

## 질문별 결과

| ID | 질문 | 예상 판정 | 실제 판정 (확신도) | 판정 ms | 생성 ms (시도) | 실행 ms | 총 ms | HTTP · code | 화면 | 판정 | 결과 |
|---|---|---|---|---|---|---|---|---|---|---|---|
| G1 | AM4 소켓 CPU 중 6코어 이상인 것 | answerable | answerable (0.99) | 201 | - | - | 4194 | 503 NL2SQL_UNAVAILABLE | 빨강·서버 연결 실패 | ✅ | ✅ |
| G2a | 내일 부산 비 와? | (판정 전) | none | - | 11945 (3) | - | 12094 | 422 NL2SQL_GENERATION_FAILED | 주황·다시 표현 | – | ✅ |
| G2b | 제일 싼 모니터 | (판정 전) | none | - | 6067 (1) | 5 | 6117 | 200  | 결과 표 1개 | – | ✅ |
| G3 | 제일 싼 모니터 | answerable | answerable (0.98) | 310 | - | - | 824 | 422 NL2SQL_GENERATION_FAILED | 주황·다시 표현 | ✅ | ✅ |

## 쿼리 품질

통과(200)한 질문의 SQL 을 모두 펼쳐 둔다. 질문 파일에 채점 기준(`sql_checks`, `gold`)이 있으면 점수를 매긴다.

### 통과한 질문의 SQL

#### G2b 제일 싼 모니터

1행 · 생성 6067 ms (시도 1) · 실행 5 ms

```sql
SELECT m.*, mon.screen_size, mon.resolution, mon.panel_type, mon.refresh_rate, mon.aspect_ratio FROM modules m JOIN monitors mon ON m.module_id = mon.module_id ORDER BY m.price ASC LIMIT 1
```

## 질문별 상세

<details><summary><b>G1</b> AM4 소켓 CPU 중 6코어 이상인 것 — server_error · 빨강·서버 연결 실패</summary>

- 의도: nl2sql 연결 실패 → 503, 기록 안 남음
- 요청: `{"question": "AM4 소켓 CPU 중 6코어 이상인 것", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.99, "model": "jev-1.14.0", "latency_ms": 201, "rejected": false}
- 응답: HTTP 503, code NL2SQL_UNAVAILABLE, message 자연어 처리 서버에 연결할 수 없습니다.
- 시간: 총 4194 ms = 판정 201 + 생성 - + 실행 - ms (+ 그 밖의 오버헤드)
- nl2sql 오류: nl2sql 호출 실패 (연결·타임아웃)
- 내역 기록: 정상 · 0행

</details>

<details><summary><b>G2a</b> 내일 부산 비 와? — gen_fail · 주황·다시 표현</summary>

- 의도: 판정 건너뜀(fail-open) → 거절 질문도 생성까지 감, verdict 기록 없음
- 요청: `{"question": "내일 부산 비 와?", "userId": 2}`
- 판정: {"status": "none"}
- 응답: HTTP 422, code NL2SQL_GENERATION_FAILED, message 질문을 이해하지 못했습니다. 다르게 표현해 주세요.
- 시간: 총 12094 ms = 판정 - + 생성 11945 + 실행 - ms (+ 그 밖의 오버헤드)
- 생성: failed, 시도 3회 (retry_count), 사유 쿼리가 생성되지 않았습니다.
- 내역 기록: 정상 · {"query_id": "88", "user_id": "2", "status": "GENERATION_FAILED", "verdict": null, "verdict_confidence": null, "retry_count": "3", "latency_ms": "11996"}

</details>

<details><summary><b>G2b</b> 제일 싼 모니터 — pass · 결과 표 1개</summary>

- 의도: 판정 없이 정상 조회
- 요청: `{"question": "제일 싼 모니터", "userId": 2}`
- 판정: {"status": "none"}
- 응답: HTTP 200, code -, message -
- 시간: 총 6117 ms = 판정 - + 생성 6067 + 실행 5 ms (+ 그 밖의 오버헤드)
- 생성: ok, 시도 1회 (retry_count)
- 내역 기록: 정상 · {"query_id": "89", "user_id": "2", "status": "SUCCESS", "verdict": null, "verdict_confidence": null, "retry_count": "1", "latency_ms": "6078"}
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

<details><summary><b>G3</b> 제일 싼 모니터 — gen_fail · 주황·다시 표현</summary>

- 의도: LLM 인증 실패 → 현재 코드는 GENERATION_FAILED(개선 후보 6 기준선)
- 요청: `{"question": "제일 싼 모니터", "userId": 2}`
- 판정: {"status": "judged", "verdict": "answerable", "confidence": 0.98, "model": "jev-1.14.0", "latency_ms": 310, "rejected": false}
- 응답: HTTP 422, code NL2SQL_GENERATION_FAILED, message 질문을 이해하지 못했습니다. 다르게 표현해 주세요.
- 시간: 총 824 ms = 판정 310 + 생성 - + 실행 - ms (+ 그 밖의 오버헤드)
- nl2sql 오류: nl2sql 5xx (status=500)
- 내역 기록: 정상 · {"query_id": "90", "user_id": "2", "status": "GENERATION_FAILED", "verdict": "answerable", "verdict_confidence": "0.980", "retry_count": "0", "latency_ms": "728"}

</details>
