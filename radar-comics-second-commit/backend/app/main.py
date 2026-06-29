from fastapi import FastAPI
from app.api.radar import router as radar_router
from app.db.session import Base, engine
from app.db import tables  # noqa: F401

Base.metadata.create_all(bind=engine)

app = FastAPI(title="Radar Comics API", version="0.1.0")
app.include_router(radar_router)


@app.get("/")
def health():
    return {"status": "ok", "project": "Radar Comics", "version": "0.1.0"}
