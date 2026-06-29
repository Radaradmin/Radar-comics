from fastapi import FastAPI
from fastapi.middleware.cors import CORSMiddleware

from app.api.radar import router as radar_router

app = FastAPI(
    title="Radar Comics API",
    description="Private beta backend for Comic Radar opportunities.",
    version="0.1.0",
)

app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"],
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)

app.include_router(radar_router, prefix="/radar", tags=["radar"])


@app.get("/")
def root() -> dict[str, str]:
    return {"status": "ok", "project": "Radar Comics"}
