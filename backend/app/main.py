from fastapi import FastAPI
from fastapi.middleware.cors import CORSMiddleware

from app.api.radar import router as radar_router
from app.api.beta import router as beta_router

app = FastAPI(
    title="Radar Comics API",
    description="Private beta backend for Comic Radar opportunities.",
    version="1.0.0-beta.1",
)

app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"],
    allow_credentials=False,
    allow_methods=["*"],
    allow_headers=["*"],
)

# Legacy demo endpoint retained temporarily for backwards compatibility.
app.include_router(radar_router, prefix="/radar", tags=["legacy-demo"])
# Beta 1.0 registry: manually curated records with explicit verification state.
app.include_router(beta_router, prefix="/v1", tags=["beta-1.0"])


@app.get("/")
def root() -> dict[str, str]:
    return {"status": "ok", "project": "Radar Comics", "version": "1.0.0-beta.1"}
