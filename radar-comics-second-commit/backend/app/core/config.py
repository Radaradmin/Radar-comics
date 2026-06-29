from pydantic_settings import BaseSettings


class Settings(BaseSettings):
    database_url: str = "sqlite:///./radar_comics.db"
    crawler_user_agent: str = "RadarComicsPrivateBeta/0.1"

    class Config:
        env_file = ".env"


settings = Settings()
