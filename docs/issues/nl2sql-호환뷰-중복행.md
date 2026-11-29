# nl2sql: 호환 뷰로 부품 목록을 낼 때 DISTINCT 가 빠져 같은 부품이 반복된다

> 우선순위: 중간 · 근거: [8차 결과 3-3절](../test/test%208/test_8_result.md)

#### 배경

8차 N36 "RTX 5090에 쓸 수 있는 파워"의 생성 SQL:

```sql
SELECT m.*, p.rated_power, ...
FROM v_gpu_power_compat v
JOIN graphic_cards g ON g.module_id = v.gpu_id
JOIN modules m ON m.module_id = v.power_id
JOIN power p ON p.module_id = v.power_id
WHERE g.chipset = 'GeForce RTX 5090'
ORDER BY m.price ASC
```

- 호환 뷰는 **(GPU, 파워) 쌍 단위**다. RTX 5090 카드가 14개라 파워 하나가 최대 14번 나온다. 전체 1,582행, 고유 파워 113개.
- 100행에서 잘려 화면에는 **고유 파워 8개가 10번 넘게 반복**된 목록이 갔다.
- 데이터가 1,200개일 때는 카드가 5~6개라 드러나지 않았다. 3,000개로 늘면서 생긴 문제다.
- 같은 구조의 질문(CPU 호환 보드, 보드 호환 램 등)에 모두 생길 수 있다.

#### todo

- [ ] 생성 규칙(`nl2sql/src/prompts/query_generator_prompt.py`)에 추가: 호환 뷰(`v_*_compat`)는 부품 쌍 단위이므로, 한쪽 부품의 목록을 낼 때는 `DISTINCT` 또는 `WHERE module_id IN (SELECT ... FROM v_..._compat ...)` 를 쓴다
- [ ] 스키마 설명(`nl2sql/data/schema_docs.json`)의 호환 뷰 설명에도 "쌍 단위, 목록은 중복 제거" 를 적는다
- [ ] few-shot 예시에 호환 뷰 목록 조회 예를 하나 넣는다
- [ ] 판정 기준 요약(`backend/.../nl2sql/schema-summary.txt`)과 어긋나지 않는지 확인한다

#### 완료 기준

- "○○에 쓸 수 있는 △△" 형태의 질문 결과에 같은 `module_id` 가 두 번 나오지 않는다
- 이 질문들은 8·9차에서 결과를 본 질문이므로, 확인은 고정 세트(4-2) 또는 새 질문으로 한다
