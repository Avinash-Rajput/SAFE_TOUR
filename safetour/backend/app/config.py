from pydantic_settings import BaseSettings
from pydantic import Field
from typing import List
import json


class Settings(BaseSettings):
    # Firebase
    firebase_credentials_json: str = Field(..., env="FIREBASE_CREDENTIALS_JSON")

    # Supabase
    supabase_url: str = Field(..., env="SUPABASE_URL")
    supabase_service_key: str = Field(..., env="SUPABASE_SERVICE_KEY")

    # Database
    database_url: str = Field(..., env="DATABASE_URL")

    # Google
    google_maps_api_key: str = Field(default="", env="GOOGLE_MAPS_API_KEY")

    # Twilio
    twilio_account_sid: str = Field(default="", env="TWILIO_ACCOUNT_SID")
    twilio_auth_token: str = Field(default="", env="TWILIO_AUTH_TOKEN")
    twilio_phone_number: str = Field(default="", env="TWILIO_PHONE_NUMBER")
    twilio_whatsapp_number: str = Field(default="", env="TWILIO_WHATSAPP_NUMBER")

    # LLM
    gemini_api_key: str = Field(default="", env="GEMINI_API_KEY")
    openai_api_key: str = Field(default="", env="OPENAI_API_KEY")

    # App
    app_env: str = Field(default="development", env="APP_ENV")
    allowed_origins: List[str] = Field(
        default=["*"], env="ALLOWED_ORIGINS"
    )
    live_share_base_url: str = Field(
        default="https://safetour.app/live", env="LIVE_SHARE_BASE_URL"
    )

    @property
    def firebase_credentials_dict(self) -> dict:
        return json.loads(self.firebase_credentials_json)

    @property
    def is_production(self) -> bool:
        return self.app_env == "production"

    class Config:
        env_file = ".env"
        extra = "ignore"


settings = Settings()
