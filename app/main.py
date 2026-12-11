from contextlib import asynccontextmanager
from fastapi import FastAPI, status
from fastapi.middleware.cors import CORSMiddleware
from loguru import logger

from app.routers import chat
from db.engines import app_engine, ai_engine

@asynccontextmanager
async def lifespan(app: FastAPI):
    yield
    app_engine.dispose()
    ai_engine.dispose()


app = FastAPI(title="Production Agent App", version="0.1.0", lifespan=lifespan)


app.include_router(chat.router, prefix="/api/v1/chat", tags=["items"])

@app.get("/health", status_code=status.HTTP_200_OK, tags=["System"])
async def health_check():
    return {"status": "ok"}