from langchain.messages import HumanMessage

from .agent import _agent

def stream_agent_answer(message, session_id):
    for chunk, metadata in _agent.stream(
        {"messages": [HumanMessage(message)]},
        config={"configurable": {"thread_id": session_id}},
        stream_mode="messages"
        ):
        if chunk.content:
            yield chunk.content