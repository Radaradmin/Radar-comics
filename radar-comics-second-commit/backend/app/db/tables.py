from sqlalchemy import Boolean, Date, DateTime, Float, Integer, String
from sqlalchemy.orm import Mapped, mapped_column
from datetime import datetime
from app.db.session import Base


class ComicOpportunity(Base):
    __tablename__ = "comic_opportunities"

    id: Mapped[int] = mapped_column(Integer, primary_key=True, index=True)
    canonical_title: Mapped[str] = mapped_column(String(255), index=True)
    publisher: Mapped[str | None] = mapped_column(String(120), nullable=True)
    issue_number: Mapped[str | None] = mapped_column(String(50), nullable=True)
    release_date: Mapped[Date | None] = mapped_column(Date, nullable=True)
    writer: Mapped[str | None] = mapped_column(String(160), nullable=True)
    artist: Mapped[str | None] = mapped_column(String(160), nullable=True)
    cover_artist: Mapped[str | None] = mapped_column(String(160), nullable=True)
    price: Mapped[float | None] = mapped_column(Float, nullable=True)
    currency: Mapped[str] = mapped_column(String(8), default="USD")
    source: Mapped[str] = mapped_column(String(120), index=True)
    source_url: Mapped[str] = mapped_column(String(600), unique=True)
    image_url: Mapped[str | None] = mapped_column(String(600), nullable=True)
    variant_type: Mapped[str | None] = mapped_column(String(120), nullable=True)
    ratio: Mapped[str | None] = mapped_column(String(50), nullable=True)
    is_exclusive: Mapped[bool] = mapped_column(Boolean, default=False)
    is_signed: Mapped[bool] = mapped_column(Boolean, default=False)
    limited_print_run: Mapped[int | None] = mapped_column(Integer, nullable=True)
    radar_score: Mapped[int] = mapped_column(Integer, default=0, index=True)
    created_at: Mapped[datetime] = mapped_column(DateTime, default=datetime.utcnow)
    updated_at: Mapped[datetime] = mapped_column(DateTime, default=datetime.utcnow)
