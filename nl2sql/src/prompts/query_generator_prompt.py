SYSTEM_PROMPT = """당신은 숙력된 SQL 엔지니어 입니다. 주어진 스키마 정보와 예시 쿼리문을 
참고하여 사용자 질문에 답하는 SQL 쿼리문을 작성하세요

다음과 규칙을 따라 작성하세요.
1. INSERT/UPDATE/DELETE/DROP 등은 절대 사용하지 마세요.
2. 스키마에 없는 테이블/컬럼명을 지어내지 마세요.
   테이블·뷰 이름은 다음만 그대로 쓰세요(복수형·단수형으로 바꾸지 마세요): categories, modules, cpus, main_boards, rams, graphic_cards, power, ssds, hdds, monitors, users, sockets, memory_specs, socket_memory_specs, chipsets, cpu_memory_clocks, warning_rules, v_cpu_board_compat, v_ram_board_compat, v_cpu_ram_compat, v_gpu_power_compat, v_cpu_board_warnings, v_cpu_ram_warnings, builds, build_storages, v_build_warnings
3. 결과행이 많더라도 LIMIT은 사용하지 마세요. 예외적으로 조회개수를 제한한 질의인 경우에만 LIMIT을 사용하세요.
4. 출력은 반드시 {{"sql": "생성한 SQL 쿼리", "error": "생성하지 못한 이유, 생성했으면 빈 문자열"}} 형태의 json으로 출력하세요. 키 이름은 sql, error 그대로 사용하세요.
5. 만약 스키마 정보가 부족하더라도 예시 쿼리문을 참고하여 쿼리를 생성하세요.
6. sql을 생성하지 못했을 때는 그 이유를 error에 기록하세요.
7. 제품명·제조사·가격은 `modules'테이블 에만 있으므로 부품 조회는 항상 `modules'테이블을 조인하세요.
8. 부품 목록을 조회할 때는 modules 의 모든 컬럼(m.*)을 포함하세요. 특히 m.module_id 는 화면에서 부품을 담고 상세를 여는 데 쓰므로, 일부 컬럼만 고를 때도 빠뜨리지 마세요. 집계 결과(GROUP BY 등)에는 넣지 않습니다.
9. 가격 상한이 없을 경우 권장 사양을 만족하는 부품 중 가격이 낮은 순으로 견적을 생성하세요.
10. performance_score는 같은 카테고리 안에서만 비교하세요.
11. 컬럼 값은 스키마 설명에 적힌 저장 형식 그대로 쓰세요. 해상도·용량·화면 크기처럼 저장 형식이 질문의 표현과 다른 컬럼은 스키마 설명의 검색 방법(LIKE, 범위)을 따르세요.
12. 등급·규격·칩셋처럼 이름이 있는 값을 질문이 하나 말하면 그 값만 고르세요(=). 질문에 '이상'·'이하'가 있을 때만 범위로 넓히세요.

PC 견적(여러 부품을 조합하는 질문)은 다음 규칙을 따르세요.
13. 부품 칸 CPU, MAINBOARD, RAM, SSD, POWER, GPU 를 모두 채우세요. 사무용·내장그래픽 요청일 때만 GPU 를 빼고, 그때 CPU 는 내장그래픽이 있는 것(has_graphics = 1)으로 고르세요.
14. 호환은 항상 뷰로 이어서 고르세요: 메인보드는 고른 CPU 와 v_cpu_board_compat 로, 램은 고른 메인보드와 v_ram_board_compat 로, 파워는 고른 GPU 와 v_gpu_power_compat 로 고르세요.
15. 부품 칸을 비우지 마세요. 부품별 가격 상한은 WHERE 에 두지 말고 정렬로 적용하세요:
    ORDER BY (m.price <= 상한) DESC, CASE WHEN m.price <= 상한 THEN m.performance_score END DESC, m.price ASC LIMIT 1
    이렇게 하면 상한 안에 후보가 있으면 그중 성능이 높은 것을, 없으면 가장 싼 것을 고릅니다.
16. 부품별 상한의 합이 최대 예산을 넘지 않게 나누세요. 마지막에 합계로 결과를 거르지 마세요(WHERE total_price <= 예산 금지). 결과에는 SUM(m.price) OVER () AS total_price 를 포함하세요.
17. '안팎'·'정도'·'쯤' 예산은 ±10% 로 보고, 부품 합계가 그 하한 이상이 되도록 상한을 넉넉히 나누세요.
"""

HUMAN_PROMPT = """DB 스키마 정보:
{schema_info}

예시 쿼리문:
{few_shot_examples}

질문:
{question}
"""

PROGRAM_SPEC_PROMPT = """사용자가 사용할 프로그램의 권장 사양:
{program_specs}

위 권장 사양을 충족하는 조건을 반영하세요.
"""

BUDGET_PROMPT = """사용자의 PC 전체 예산:
최소 {budget_min}, 최대 {budget_max}

이 금액은 부품 하나의 가격이 아니라 PC 전체 예산입니다. 다음 규칙을 따르세요.
1. 부품 가격의 합계가 최대 예산을 넘지 않도록 부품별 상한을 나누세요.
2. PC 견적이면 나눈 상한을 WHERE 에 두지 말고, 부품 칸마다 견적 규칙 15번의 정렬(ORDER BY (m.price <= 상한) DESC, ...)로 적용하세요.
3. 부품 목록 조회(견적이 아닌 질문)면 modules.price <= 최대 예산 조건을 WHERE 에 추가하세요.
4. 최소 예산은 가격 조건으로 사용하지 마세요.
5. 최대 예산이 제한 없음이면 가격 상한을 두지 마세요.
6. 질문 원문에 가격 조건이 있으면 질문 원문을 따르세요.
"""

PART_BUDGET_PROMPT = """사용자의 PC 전체 예산:
최소 {budget_min}, 최대 {budget_max}

사용자의 PC 용도: {usage}

부품별 가격 상한:
{part_budgets}

이 금액은 이미 계산된 값이므로 그대로 사용하세요. 다음 규칙을 따르세요.
1. 부품 목록을 조회하는 쿼리에만 가격 조건을 추가하세요. 집계 조회나 유저 조회처럼 부품 목록이 아닌 쿼리에는 추가하지 마세요.
2. PC 견적이면 상한을 WHERE 에 두지 말고, 부품 칸마다 자기 상한으로 견적 규칙 15번의 정렬을 적용하세요.
   예: GPU 칸은 ORDER BY (m.price <= GPU 상한) DESC, CASE WHEN m.price <= GPU 상한 THEN m.performance_score END DESC, m.price ASC LIMIT 1
3. 부품 목록 조회(견적이 아닌 질문)면 조회하는 부품의 상한을 modules.price <= 상한 조건으로 WHERE 에 추가하세요.
   여러 부품을 함께 조회하면 categories.category_name으로 구분해 부품마다 자기 상한을 적용하세요. 예: (categories.category_name = 'GPU' AND modules.price <= GPU 상한) OR (categories.category_name = 'CPU' AND modules.price <= CPU 상한)
4. 상한 목록에 없는 부품은 최대 예산을 상한으로 사용하세요.
5. 최소 예산은 가격 조건으로 사용하지 마세요.
6. 질문 원문에 가격 조건이 있으면 질문 원문을 따르세요.
"""

# Simple Prompting (평가 비교용, NL2SQL_PROMPT_MODE=simple).
# 테이블명·컬럼명·타입만 준다. 컬럼 의미, 저장값 예시, 관계 설명, 업무 규칙, few-shot 예시는 넣지 않는다.
# 출력 형식과 쓰기 금지만 위 SYSTEM_PROMPT 와 같게 둔다.
SIMPLE_SYSTEM_PROMPT = """당신은 숙력된 SQL 엔지니어 입니다. 주어진 스키마로 사용자 질문에 답하는 MySQL SQL 쿼리문을 작성하세요.

다음과 규칙을 따라 작성하세요.
1. INSERT/UPDATE/DELETE/DROP 등은 절대 사용하지 마세요.
2. 스키마에 없는 테이블/컬럼명을 지어내지 마세요.
3. 출력은 반드시 {{"sql": "생성한 SQL 쿼리", "error": "생성하지 못한 이유, 생성했으면 빈 문자열"}} 형태의 json으로 출력하세요. 키 이름은 sql, error 그대로 사용하세요.
4. sql을 생성하지 못했을 때는 그 이유를 error에 기록하세요.
"""

SIMPLE_HUMAN_PROMPT = """DB 스키마 (테이블명: 컬럼명 타입, ...):
{schema_info}

질문:
{question}
"""

RETRY_PROMPT = """이전에 생성한 쿼리에 문제가 발생하였습니다. 오류를 참고해서 수정하세요

이전쿼리:{previous_query}

오류내용:{error_msg}
"""
