from datetime import date, datetime
from typing import Optional
from pydantic import BaseModel, Field, HttpUrl


class RawComicItem(BaseModel):
    source: str
    source_url: str
    title: str
    publisher: Optional[str] = None
    issue_number: Optional[str] = None
    release_date: Optional[date] = None
    writer: Optional[str] = None
    artist: Optional[str] = None
    cover_artist: Optional[str] = None
    price: Optional[float] = None
    currency: str = "USD"
    image_url: Optional[str] = None
    variant_type: Optional[str] = None
    ratio: Optional[str] = None
    is_exclusive: bool = False
    is_signed: bool = False
    limited_print_run: Optional[int] = None
    collected_at: datetime = Field(default_factory=datetime.utcnow)


class NormalizedComic(BaseModel):
    canonical_title: str
    publisher: Optional[str] = None
    issue_number: Optional[str] = None
    release_date: Optional[date] = None
    writer: Optional[str] = None
    artist: Optional[str] = None
    cover_artist: Optional[str] = None
    price: Optional[float] = None
    currency: str = "USD"
    source: str
    source_url: str
    image_url: Optional[str] = None
    variant_type: Optional[str] = None
    ratio: Optional[str] = None
    is_exclusive: bool = False
    is_signed: bool = False
    limited_print_run: Optional[int] = None
    radar_score: Optional[int] = None
