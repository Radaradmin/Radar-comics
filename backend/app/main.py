from fastapi import FastAPI
from fastapi.middleware.cors import CORSMiddleware

from app.api.radar import router as radar_router

app = FastAPI(
    title="Radar Comics API",
    description="Radar Comics Beta 1.0 — factual comic-market observations.",
    version="1.0.0-beta.1",
)

app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"],
    allow_credentials=False,
    allow_methods=["GET", "OPTIONS"],
    allow_headers=["*"],
)

app.include_router(radar_router, prefix="/api/v1/radar", tags=["radar"])
# Compatibility route for the original prototype.
app.include_router(radar_router, prefix="/radar", tags=["legacy"])


@app.get("/health", tags=["system"])
def health() -> dict[str, str]:
    return {"status": "ok", "service": "radar-comics-api", "version": app.version}


@app.get("/", tags=["system"])
def root() -> dict[str, str]:
    return {"status": "ok", "project": "Radar Comics", "version": app.version}
