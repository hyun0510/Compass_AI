import json
import os
from pathlib import Path

# 평가에서 두 Prompting 방식을 비교하려고 둔 스위치 (docs/test/평가-요구사항.md).
# - schema: Schema·업무 규칙 보강 Prompting. 지금까지의 기본 동작
# - simple: Simple Prompting. 테이블명·컬럼명·타입만 주고 설명·규칙·예시는 넣지 않는다
PROMPT_MODE = os.getenv('NL2SQL_PROMPT_MODE', 'schema').strip().lower()
if PROMPT_MODE not in ('schema', 'simple'):
    PROMPT_MODE = 'schema'

# 부품과 관계없는 민감 테이블은 Simple 스키마에도 넣지 않는다.
SIMPLE_EXCLUDED_TABLES = {'users'}

SCHEMA_DOCS_PATH = Path(__file__).resolve().parent.parent / 'data' / 'schema_docs.json'

print(f'프롬프트 모드: {PROMPT_MODE}', flush=True)


def is_simple():
    return PROMPT_MODE == 'simple'


def _build_basic_schema():
    """schema_docs.json 에서 테이블명과 컬럼명·타입만 뽑아 한 줄에 한 테이블로 만든다."""
    tables = json.loads(SCHEMA_DOCS_PATH.read_text(encoding='utf-8'))
    lines = []
    for table in tables:
        if table['table'] in SIMPLE_EXCLUDED_TABLES:
            continue
        columns = ', '.join(f"{column['name']} {column['type']}" for column in table['columns'])
        lines.append(f"{table['table']}: {columns}")
    return '\n'.join(lines)


BASIC_SCHEMA = _build_basic_schema()
