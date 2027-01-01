"""Public, factual Radar item schema for the Beta 1.0 API.

The beta intentionally exposes observed facts only: no scores, predictions,
or buy/sell recommendations.
"""
from datetime import datetime
from pydantic import BaseModel, ConfigDict, Field


class RadarItem(BaseModel):
    model_config = ConfigDict(extra="forbid")

    id: str
    title: str
    issue: str | None = None
    publisher: str | None = None
    artist: str | None = None
    cover_type: str | None = None
    store: str | None = None
    price: float | None = Field(default=None, ge=0)
    currency: str | None = None
    availability: str | None = None
    status: str
    release_date: str | None = None
    source_name: str
    source_url: str | None = None
    observed_at: datetime
    updated_at: datetime | None = None
    change_type: str | None = None
    summary: str
    is_demo: bool = True
