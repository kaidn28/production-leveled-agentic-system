from langchain_anthropic import ChatAnthropic
from ..config import settings

def _create_agent_model():
    return ChatAnthropic(
        base_url=settings.BASE_URL,
        api_key=settings.AGENT_API_KEY,
        model=settings.AGENT_MODEL
    )

def _create_guard_model():
    return ChatAnthropic(
        base_url=settings.BASE_URL,
        api_key=settings.GUARD_API_KEY,
        model=settings.GUARD_MODEL
    )
