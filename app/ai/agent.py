import os
from langchain.agents import create_agent
from langgraph.graph.state import CompiledStateGraph
from langchain.messages import HumanMessage

from .models import _create_agent_model
from .prompts import BASE_PROMPT
from .memory import _create_checkpointer

def _create_agent() -> CompiledStateGraph:
    llm = _create_agent_model()
    agent = create_agent(llm, tools=[], system_prompt=BASE_PROMPT, checkpointer=_create_checkpointer())
    return agent


_agent = _create_agent()