import os

from dotenv import load_dotenv
from langchain_groq import ChatGroq

load_dotenv()

MODEL = 'openai/gpt-oss-120b'
CEREBRAS_MODEL = 'gpt-oss-120b'
CEREBRAS_BASE_URL = 'https://api.cerebras.ai/v1'

# 이 모델은 추론 토큰도 완성 토큰에 포함된다. 기본값으로는 프로그램 권장 사양과
# 부품별 예산 상한까지 붙은 프롬프트에서 JSON 을 끝내기 전에 한도에 걸려
# groq 가 json_validate_failed(400) 를 돌려준다.
MAX_TOKENS = 8192


def _cerebras_key():
    """같은 모델(gpt-oss-120b)을 Cerebras 에서 쓸 키. 없으면 빈 문자열.

    CEREBRAS_API_KEY 가 우선이고, GROQ_API_KEY 자리에 Cerebras 키(csk-)를 넣어도 알아본다.
    """
    key = os.getenv('CEREBRAS_API_KEY', '').strip()
    if key:
        return key
    groq_key = os.getenv('GROQ_API_KEY', '').strip()
    return groq_key if groq_key.startswith('csk-') else ''


def _build_llm():
    cerebras_key = _cerebras_key()
    if cerebras_key:
        # Cerebras 는 OpenAI 호환 API 라서 OpenAI 클라이언트로 부른다.
        from langchain_openai import ChatOpenAI

        print(f'LLM 제공사: cerebras ({CEREBRAS_MODEL})', flush=True)
        return ChatOpenAI(
            model=CEREBRAS_MODEL,
            base_url=CEREBRAS_BASE_URL,
            api_key=cerebras_key,
            temperature=0,
            max_tokens=MAX_TOKENS,
        )

    print(f'LLM 제공사: groq ({MODEL})', flush=True)
    return ChatGroq(model=MODEL, temperature=0, max_tokens=MAX_TOKENS)


_llm = _build_llm()

def get_llm():
    return _llm
