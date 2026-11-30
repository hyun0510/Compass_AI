# 의도 검증기 평가 — 20261130-174646

- 프롬프트: `nl2sql/src/prompts/intent_validator_prompt.py` (sha256 앞 12자 `1f497ffeb2d9`)
- 케이스: 78개 — 견적 검사 전부 통과(ok) 44, 구조 결함(structural) 6, 예산 합계만 어긋남(budget_only) 28
- 모델: Cerebras `gpt-oss-120b`, temperature 0, json 모드
- 목표: **정상인데 거부 → 0 에 가깝게, 구조 결함인데 통과 → 늘리지 않기.** 예산 합계는 검증기가 SQL 만 보고 알 수 없어 참고로만 본다.

| 판정 | 지금 프롬프트 | 기록 당시 검증기 |
|---|---|---|
| **정상인데 거부** (너무 엄격 → 재생성 루프) | 1 | 42 |
| **구조 결함인데 통과** (품질 하한 붕괴) | 2 | 0 |
| 맞게 통과 | 43 | 2 |
| 맞게 거부 (구조 결함) | 4 | 6 |
| 예산 합계만 어긋남 → 통과 | 27 | 2 |
| 예산 합계만 어긋남 → 거부 | 1 | 26 |
| 오류 (LLM) | 0 | |

## 틀린 케이스

| ID | 분류 | 질문 | 판정 | 검증기 사유 |
|---|---|---|---|---|
| C014 | structural | AM5 기반으로 150만원 견적 짜줘 | 구조 결함인데 통과 |  |
| C031 | structural | 인텔 CPU로 100만원 컴퓨터 맞춰줘 | 구조 결함인데 통과 |  |
| C035 | ok | 70만원 이하 사무용 PC 견적, 그래픽카드 없이 | 정상인데 거부 | Mainboard selection lacks the required condition has_video_output = 1 (needed when no graphics card is used). Add a filter on the main board (e.g., WHERE m.has_video_output = 1) in the board CTE. |
