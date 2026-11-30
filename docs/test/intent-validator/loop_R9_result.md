# 의도 검증기 개선 루프 R9 — 결과 (진행 중)

- 계획: [loop_R9_plan.md](loop_R9_plan.md) (실행 전 커밋 `56c747d`)
- 모델: Cerebras `gpt-oss-120b`, temperature 0. 수정 파일: `nl2sql/src/prompts/intent_validator_prompt.py` 만.

## B. 회귀 20개

| 묶음 | 프롬프트 | 결과 |
|---|---|---|
| [134428](runs/20261130-134428/report.md) (10) | v8 | 정상 6 통과, C012·C075·C035 거부, **C023 통과 (실제 결함 놓침)** |
| [143928](runs/20261130-143928/report.md) (9, 재평가) | v9 | C012·C075·C023·C035 거부 4/4, 정상 5 통과 (사무용 C003 C061 포함) |
| [144150](runs/20261130-144150/report.md) (8) | v9 | 정상 6 통과, budget_only 3 통과 |

- v8 이 C023(램을 `v_ram_board_compat` 없이 고름)을 통과 → 기준 "결함 4/4 거부" 이탈 → **v9** (`30d1d03`):
  3번 호환 항목을 메인보드·램·파워 칸별 점검으로 바꾸고 램 칸 결함 예시를 넣음. GPU 없는 견적은 파워 줄을 보지 않음.
- v9 기준 B 최종: 정상 12/12 통과, budget_only 4/4 통과, 결함 4/4 거부 → 기준 충족.

## A. 형식 위험 새 견적 8개 — v9, 실제 파이프라인

2026-11-30 15:56, 원자료 [pipeline/r9a/results.json](pipeline/r9a/results.json)

| ID | 질문 | Jev | retry | 결과 | 문자열 조건 / 원인 |
|---|---|---|---|---|---|
| S1 | 라데온 그래픽카드로 150만원 게임용 | recommendation | 1 | 6칸 ✅ | `g.chipset LIKE '%Radeon%'` ✅ |
| S2 | 지포스 RTX 넣어서 200만원 | recommendation | 1 | 6칸 ✅ | `g.chipset LIKE 'GeForce RTX%'` ✅ |
| S3 | AMD CPU로 100만원 | recommendation | 1 | 4칸 (GPU·파워 빔) | `brand = 'AMD'` ✅ / GPU 상한 20만 < 최저가 25.5만 (범위 밖) |
| S4 | DDR5 램으로 120만원 | answerable 0.55 | 1 | 4칸 (보드·램 빔) | `memory_spec = 'DDR5'` ✅ / CPU 를 DDR5 와 무관하게 골라 맞는 DDR5 보드가 없음 (실행해야 보임) |
| S5 | 파워 골드 등급 이상 180만원 | answerable 0.74 | 1 | 6칸 ✅ | `certification IN ('80PLUS GOLD','80PLUS PLATINUM','80PLUS TITANIUM')` ✅ |
| S6 | M-ATX 메인보드로 100만원 | recommendation | 1 | 6칸 ✅ | `form_factor = 'M-ATX'` ✅ |
| S7 | SSD 1TB 이상으로 130만원 게임용 | answerable 0.79 | 1 | **SSD 목록 100행** | 견적을 부품 조회로 처리. 검증기도 [A] 조회로 보고 통과 |
| S8 | 인텔 CPU, 그래픽카드 없이 60만원 사무용 | recommendation | — | 422 | **Cerebras 하루 토큰 소진(429)** → 무효, 재실행 |

- 형식 위험 5종(칩셋 회사 2, 제조사, 메모리 규격, 인증 등급, 보드 크기)은 생성기가 모두 저장값대로 썼다. v8 의 형식 항목이 거부할 일이 없었다.
- **S7** 은 SQL 만 보고 알 수 있는 결함(견적인데 칸이 SSD 하나)이 최종 결과에 남아 기준을 벗어났다 → v10.
- 참고(범위 밖): 토큰 소진(429) 이 사용자에게 "질문을 이해하지 못했습니다" 로 보인다. 원인과 다른 안내라 백엔드·nl2sql 오류 매핑 쪽 이슈로 남긴다.

### v10 (평가 전)

- 바꾼 것: 질문 분류에 "부품 사양 하나 + PC 용도 + PC 한 대 수준의 예산이면 PC 견적, 부품 하나의 목록만 내면 [B] 2번 결함" 추가.
- 확인 예정: S7 재전송(검증기가 거부해 견적으로 재생성되는지), S8 재실행, 부품 조회 질문이 견적으로 오분류되지 않는지 회귀.
