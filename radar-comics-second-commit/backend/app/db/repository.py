from sqlalchemy.orm import Session
from app.db.tables import ComicOpportunity
from app.models.comic import NormalizedComic


def upsert_opportunity(db: Session, comic: NormalizedComic) -> ComicOpportunity:
    existing = db.query(ComicOpportunity).filter_by(source_url=comic.source_url).first()
    data = comic.model_dump()
    if existing:
        for key, value in data.items():
            setattr(existing, key, value)
        db.add(existing)
        db.commit()
        db.refresh(existing)
        return existing

    row = ComicOpportunity(**data)
    db.add(row)
    db.commit()
    db.refresh(row)
    return row


def list_opportunities(db: Session, limit: int = 50) -> list[ComicOpportunity]:
    return db.query(ComicOpportunity).order_by(ComicOpportunity.radar_score.desc()).limit(limit).all()
