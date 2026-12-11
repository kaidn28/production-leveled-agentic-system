from pydantic import BaseModel, Field

class ChatRequest(BaseModel):
    session_id: str = Field("chat session id")
    content: str = Field("user prompt")

class ChatResponse(BaseModel):
    response: str = Field("AI's response")
