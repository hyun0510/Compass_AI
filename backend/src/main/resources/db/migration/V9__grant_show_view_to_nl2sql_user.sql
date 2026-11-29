-- V8 의 조회 전용 계정에 호환·경고 뷰의 SHOW VIEW 권한을 더한다.
--
-- 왜: nl2sql 은 생성한 SQL 을 실행하기 전에 EXPLAIN 으로 검증한다 (nl2sql/tools/db_executor.py validate_sql).
--     MySQL 은 뷰가 들어간 쿼리에 EXPLAIN 을 하려면 그 뷰의 SELECT 외에 SHOW VIEW 권한도 요구한다.
--     V8 은 SELECT 만 줘서, 호환 뷰를 쓰는 질문(견적 전부, "○○에 쓸 수 있는 △△")이 검증에서
--     ERROR 1345 (EXPLAIN/SHOW can not be issued; lacking privileges for underlying table) 로 실패했다
--     (9차 첫 실행, docs/test/test 9/runs/*-invalid-v8-showview).
--
-- SHOW VIEW 는 뷰 정의(어떤 테이블을 어떻게 조인하는지)를 보는 권한이다. 데이터 접근 범위는 바뀌지 않는다.
-- 뷰 정의에 들어 있는 테이블은 모두 V8 에서 SELECT 를 준 부품·조회 테이블이다.

GRANT SHOW VIEW ON v_cpu_board_compat TO '${nl2sql_db_user}'@'%';
GRANT SHOW VIEW ON v_ram_board_compat TO '${nl2sql_db_user}'@'%';
GRANT SHOW VIEW ON v_cpu_ram_compat TO '${nl2sql_db_user}'@'%';
GRANT SHOW VIEW ON v_gpu_power_compat TO '${nl2sql_db_user}'@'%';
GRANT SHOW VIEW ON v_cpu_board_warnings TO '${nl2sql_db_user}'@'%';
GRANT SHOW VIEW ON v_cpu_ram_warnings TO '${nl2sql_db_user}'@'%';
