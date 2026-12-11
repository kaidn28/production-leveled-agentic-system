from sqlmodel import create_engine

from app.config import settings

app_engine = create_engine(settings.DB_APP_URI)

ai_engine = create_engine(settings.DB_AI_URI)

