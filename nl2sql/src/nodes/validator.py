from langchain_core.prompts import ChatPromptTemplate
from pydantic import BaseModel, Field

from src.chatmodel import get_llm
from src.prompt_mode import is_simple
from src.prompts.intent_validator_prompt import INTENT_SYSTEM_PROMPT, INTENT_HUMAN_PROMPT
from src.state import GraphState
from tools.budget import format_part_budgets
from tools.db_executor import validate_sql


class IntentResult(BaseModel):
    match: bool = Field(default=True, description="SQL 이 사용자 질문의 의도와 맞는지")
    reason: str = Field(default="", description="맞지 않으면 어긋난 항목과 고치는 방법")


def validator(state: GraphState):
    """
    생성된 쿼리문을 두 단계로 검증

    1. 문법 검증: DB를 조작하는 명령문이 없는지, EXPLAIN 이 성공하는지
    2. 의도 검증: LLM 으로 SQL 이 사용자 질문의 의도와 맞는지

    실패하면 사유를 error 에 담아 재생성 단계로 넘긴다.
    """
    is_valid, error_msg = validate_sql(state["query"])
    if not is_valid:
        return {'error': error_msg}

    # Simple Prompting 은 비교 기준선이라 보강 단계인 의도 검증을 하지 않는다. 두 가지 방식의 prompting 비교를 위한 코드
    if is_simple():
        return {'error': ''}

    is_match, reason = _check_intent(state)
    if not is_match:
        return {'error': f"질문 의도와 맞지 않는 쿼리입니다: {reason}"}

    return {'error': ''}


def _check_intent(state: GraphState) -> tuple[bool, str]:
    """
    SQL 이 사용자 질문의 의도와 맞는지 LLM 으로 판정

    판정 호출이 실패하면(429, 응답 형식 오류 등) 통과시킨다(fail-open).
    의도 검증은 품질 개선 장치라서, 판정이 안 된다고 질의 자체를 막으면 안 된다.
    """
    budget_min = state.get("budget_min")
    budget_max = state.get("budget_max")
    usage = state.get("usage", "")

    part_budgets = ""
    if usage and budget_max is not None:
        part_budgets = f"- 용도: {usage}\n- 부품별 가격 상한:\n{format_part_budgets(usage, budget_max)}"

    chain = ChatPromptTemplate.from_messages([
        ("system", INTENT_SYSTEM_PROMPT),
        ("human", INTENT_HUMAN_PROMPT)
    ]) | get_llm().with_structured_output(IntentResult, method="json_mode")

    try:
        result: IntentResult = chain.invoke({
            "schema_info": state.get("schema_info") or "없음",
            "question": state["question"],
            "programs": ", ".join(state.get("programs") or []) or "없음",
            "budget_min": f"{budget_min}원" if budget_min is not None else "제한 없음",
            "budget_max": f"{budget_max}원" if budget_max is not None else "제한 없음",
            "part_budgets": part_budgets,
            "query": state["query"]
        })
    except Exception as e:
        print(f"의도 검증 실패, 통과 처리: {type(e).__name__}: {e}", flush=True)
        return True, ""

    if result.match:
        return True, ""
    return False, result.reason or "사유 없음"
