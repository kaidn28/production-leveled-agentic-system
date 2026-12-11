from collections.abc import AsyncIterable, Iterable
from fastapi import APIRouter, Request, Response, status
from fastapi.sse import EventSourceResponse, ServerSentEvent
from langchain.messages import HumanMessage

from app.schemas.chat import ChatRequest, ChatResponse 
from app.ai import stream_agent_answer

router = APIRouter(prefix="/v1/chat")

@router.post("/stream/", tags=['agent'], status_code=status.HTTP_200_OK, response_class=EventSourceResponse)
def stream_chat_completion(chat_request: ChatRequest) -> Iterable[ServerSentEvent]:
    for data in stream_agent_answer(chat_request.content, chat_request.session_id):
        yield ServerSentEvent(data=data, event="token")

    yield ServerSentEvent(raw_data="[DONE]", event="done")
