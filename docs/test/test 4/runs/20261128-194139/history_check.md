# 질문 내역 API 확인

- 유저 2, 남의 유저 1, 실행 폴더 `20261128-194139`

| 결과 | 단계 | 내용 |
|---|---|---|
| ✅ | 목록 200 | HTTP 200  |
| ✅ | 목록에 이번 실행의 최신 기록 포함 | 이번 실행 61건(최신 76) 중 목록에 36건, 목록 50건 |
| ✅ | 목록 최신순 | 앞 5개 [87, 86, 85, 84, 83] |
| ✅ | 목록 50건 이하 | 50건 |
| ✅ | 상세 EXECUTION_FAILED (query 54) | HTTP 200, status=EXECUTION_FAILED, rowCount=None, error=NL2SQL_EXECUTION_FAILED / 응답 때 code=NL2SQL_EXECUTION_FAILED, rows=None |
| ✅ | 상세 GENERATION_FAILED (query 27) | HTTP 200, status=GENERATION_FAILED, rowCount=None, error=NL2SQL_GENERATION_FAILED / 응답 때 code=NL2SQL_GENERATION_FAILED, rows=None |
| ✅ | 상세 SUCCESS (query 35) | HTTP 200, status=SUCCESS, rowCount=100, error=None / 응답 때 code=None, rows=100 |
| ✅ | 상세 UNANSWERABLE (query 11) | HTTP 200, status=UNANSWERABLE, rowCount=None, error=NL2SQL_OUT_OF_SCOPE / 응답 때 code=NL2SQL_OUT_OF_SCOPE, rows=None |
| ✅ | 남의 userId 로 상세 → 404 | HTTP 404 NL_QUERY_NOT_FOUND |
| ✅ | 남의 userId 로 삭제 → 404, 원래 기록은 남음 | 삭제 HTTP 404 NL_QUERY_NOT_FOUND, 이후 본인 조회 HTTP 200 |
| ✅ | 본인 삭제 (query 76) → 204, 이후 상세 404, 목록에서 빠짐 | 삭제 HTTP 204, 상세 HTTP 404 NL_QUERY_NOT_FOUND, 목록에 없음 |
| ✅ | 삭제는 소프트 삭제 (행은 남고 deleted_at 설정) | 행 있음, deleted_at 설정=1 |
| ✅ | 없는 userId 로 목록 (기록만) | HTTP 200 0건 |
| ✅ | [한계] 인증 없이 남의 userId 로 목록 조회 가능 (기록만) | HTTP 200, 0건 — 질문 문장은 출력하지 않는다 |
