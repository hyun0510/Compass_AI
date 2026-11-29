from src.state import GraphState
from langchain_core.prompts import ChatPromptTemplate
from src.chatmodel import get_llm
from pydantic import Field, BaseModel
from tools.budget import BUDGET_RATIOS
from src.prompt_mode import is_simple

class UsageResult(BaseModel):
    usage: str = Field(default="", description="질문과 프로그램으로 판단한 PC 용도. 판단할 수 없으면 빈 문자열")


USAGE_PROMPT = """사용자의 질문과 PC로 사용할 프로그램을 보고 PC 용도를 하나만 고르세요.

용도 후보: {usages}
질문: {question}
프로그램: {programs}
권장 사양:
{program_specs}

다음 규칙을 따르세요.
1. 용도는 후보에 있는 값을 그대로 출력하세요.
2. 질문에 용도가 명시돼 있으면(예: "게임용", "영상 편집할 PC", "코딩용", "사무용 견적") 그 용도를 고르세요.
   질문에 적힌 용도는 프로그램보다 우선합니다.
3. 질문에 용도가 없으면 프로그램을 기준으로 고르세요.
   프로그램이 여러 개면 가장 높은 사양이 필요한 프로그램을 기준으로 고르세요.
4. 로컬 AI 모델 실행(딥러닝, LLM 구동 등)은 3D·CAD로 고르세요.
5. 질문에 용도가 없고 프로그램도 없으면 추측하지 말고 빈 문자열을 출력하세요.
6. 출력은 반드시 json 형태로 {{"usage": "용도"}}처럼 작성하세요.
"""

def usage_classifier(state: GraphState):
    """
    사용자의 질문에 명시된 용도나 입력한 프로그램으로 PC 용도를 판단하는 노드

    Args:
        state: GraphState

    Returns:
        usage: 판단한 용도. 최대 예산이 없거나 판단하지 못했거나 후보에 없는 값이면 빈 문자열
    """
    # 최대 예산이 없으면 부품별 상한을 계산할 수 없으므로 LLM을 호출하지 않음
    if state.get("budget_max") is None:
        return {"usage": ""}
    # Simple Prompting 은 용도별 예산 규칙을 쓰지 않으므로 판단할 필요가 없다.
    if is_simple():
        return {"usage": ""}

    chain = ChatPromptTemplate.from_messages([("human", USAGE_PROMPT)]) | get_llm().with_structured_output(UsageResult, method="json_mode")

    result : UsageResult = chain.invoke({
        "usages": ", ".join(BUDGET_RATIOS),
        "question": state.get("question") or "",
        "programs": ", ".join(state.get("programs") or []) or "없음",
        "program_specs": state.get("program_specs") or "없음"
    })

    return {"usage": result.usage if result.usage in BUDGET_RATIOS else ""}
