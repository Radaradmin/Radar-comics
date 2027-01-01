"""Verified-opportunity API for the private Beta 1.0.

This first iteration uses SQLite and manual curation. It deliberately has no
crawler and never labels demo fixtures as real opportunities.
"""
from contextlib import contextmanager
from datetime import datetime, timezone
from enum import Enum
from pathlib import Path
import sqlite3

from fastapi import APIRouter, HTTPException, Query
from pydantic import BaseModel, ConfigDict, Field, HttpUrl

router = APIRouter()
DB_PATH = Path(__file__).resolve().parents[2] / "radar_beta.sqlite3"


class VerificationStatus(str, Enum):
    verified = "verified"
    pending_review = "pending_review"
    unavailable = "unavailable"
    historical = "historical"


class OpportunityInput(BaseModel):
    model_config = ConfigDict(str_strip_whitespace=True)
    title: str = Field(min_length=1, max_length=240)
    issue: str | None = Field(default=None, max_length=40)
    publisher: str = Field(min_length=1, max_length=120)
    artist: str | None = Field(default=None, max_length=160)
    store: str = Field(min_length=1, max_length=160)
    variant: str | None = Field(default=None, max_length=240)
    price: float | None = Field(default=None, ge=0)
    currency: str | None = Field(default=None, min_length=3, max_length=3)
    availability: str | None = Field(default=None, max_length=100)
    source_url: HttpUrl
    source_name: str = Field(min_length=1, max_length=160)
    checked_at: datetime
    status: VerificationStatus = VerificationStatus.pending_review
    notes: str | None = Field(default=None, max_length=2000)


class Opportunity(OpportunityInput):
    id: int


@contextmanager
def connect():
    """Open a short-lived SQLite connection and always close it."""
    DB_PATH.parent.mkdir(parents=True, exist_ok=True)
    conn = sqlite3.connect(DB_PATH)
    conn.row_factory = sqlite3.Row
    try:
        conn.execute("""
            CREATE TABLE IF NOT EXISTS opportunities (
                id INTEGER PRIMARY KEY AUTOINCREMENT,
                title TEXT NOT NULL, issue TEXT, publisher TEXT NOT NULL,
                artist TEXT, store TEXT NOT NULL, variant TEXT, price REAL,
                currency TEXT, availability TEXT, source_url TEXT NOT NULL,
                source_name TEXT NOT NULL, checked_at TEXT NOT NULL,
                status TEXT NOT NULL, notes TEXT
            )
        """)
        conn.commit()
        try:
            yield conn
            conn.commit()
        except Exception:
            conn.rollback()
            raise
    finally:
        conn.close()


@router.get("/opportunities", response_model=list[Opportunity])
def list_opportunities(
    q: str | None = Query(default=None, max_length=120),
    status: VerificationStatus | None = None,
    store: str | None = Query(default=None, max_length=160),
    artist: str | None = Query(default=None, max_length=160),
):
    with connect() as conn:
        sql = "SELECT * FROM opportunities WHERE 1=1"
        args: list[str] = []
        if q:
            sql += " AND (title LIKE ? OR publisher LIKE ? OR variant LIKE ?)"
            term = f"%{q}%"
            args.extend([term, term, term])
        if status:
            sql += " AND status = ?"
            args.append(status.value)
        if store:
            sql += " AND store LIKE ?"
            args.append(f"%{store}%")
        if artist:
            sql += " AND artist LIKE ?"
            args.append(f"%{artist}%")
        sql += " ORDER BY checked_at DESC, id DESC"
        return [dict(row) for row in conn.execute(sql, args).fetchall()]


@router.post("/opportunities", response_model=Opportunity, status_code=201)
def create_opportunity(item: OpportunityInput):
    if item.price is not None and not item.currency:
        raise HTTPException(422, "Indica la moneda cuando se informa un precio.")
    if item.checked_at.tzinfo is None:
        raise HTTPException(422, "checked_at debe incluir zona horaria.")
    payload = item.model_dump(mode="json")
    with connect() as conn:
        columns = ", ".join(payload.keys())
        placeholders = ", ".join("?" for _ in payload)
        cursor = conn.execute(
            f"INSERT INTO opportunities ({columns}) VALUES ({placeholders})",
            list(payload.values()),
        )
        row = conn.execute(
            "SELECT * FROM opportunities WHERE id = ?", (cursor.lastrowid,)
        ).fetchone()
        return dict(row)


@router.get("/opportunities/{opportunity_id}", response_model=Opportunity)
def get_opportunity(opportunity_id: int):
    with connect() as conn:
        row = conn.execute(
            "SELECT * FROM opportunities WHERE id = ?", (opportunity_id,)
        ).fetchone()
        if row is None:
            raise HTTPException(404, "Oportunidad no encontrada.")
        return dict(row)


@router.get("/sources/status")
def sources_status():
    return {
        "mode": "manual_curation",
        "connectors": [],
        "message": "Aún no hay conectores reales activos. Los registros deben introducirse y verificarse manualmente.",
        "checked_at": datetime.now(timezone.utc).isoformat(),
    }
