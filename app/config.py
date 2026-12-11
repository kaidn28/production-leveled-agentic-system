from pydantic_settings import BaseSettings, SettingsConfigDict

class Settings(BaseSettings):
    APP_NAME: str = "Production Agent App"
    CORS_ORIGINS: list[str] = ["http://localhost:3000"]

    BASE_URL: str = "https://api.deepseek.com/anthropic"
    AGENT_API_KEY: str = ""
    GUARD_API_KEY: str = ""
    AGENT_MODEL: str = "deepseek-flash"
    GUARD_MODEL: str = "deepseek-flash"
    
    DB_HOST: str = "localhost"
    DB_PORT: int = 5432
    DB_NAME: str = "app"
    
    DB_APP_SCHEMA: str = "app"
    DB_AI_INTERACT_SCHEMA: str = "aii"
    DB_CHECKPOINT_SCHEMA: str = "chpt"

    DB_APP_USER: str = "app_user"
    DB_APP_PASSWORD: str = "app_password"

    DB_AI_USER: str = "ai_user"
    DB_AI_PASSWORD: str = "ai_password"

    @property
    def DB_APP_URI(self):
        return f"postgresql+psycopg://{self.DB_APP_USER}:{self.DB_APP_PASSWORD}@{self.DB_HOST}:{self.DB_PORT}/{self.DB_NAME}"

    @property
    def DB_AI_URI(self):
        return f"postgresql://{self.DB_AI_USER}:{self.DB_AI_PASSWORD}@{self.DB_HOST}:{self.DB_PORT}/{self.DB_NAME}"

    model_config = SettingsConfigDict(
        env_file=".env",
        env_file_encoding="utf-8",
        extra="ignore",
    )

settings = Settings()    