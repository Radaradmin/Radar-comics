from fastapi import APIRouter, Depends
from sqlalchemy.orm import Session
from app.core.pipeline import RadarPipeline
from app.db.repository import list_opportunities
from app.db.session import SessionLocal

router = APIRouter(prefix="/radar", tags=["radar"])


def get_db():
    db = SessionLocal()
    try:
        yield db
    finally:
        db.close()


@router.post("/crawl")
async def crawl_once(db: Session = Depends(get_db)):
    return await RadarPipeline().run_once(db)


@router.get("/opportunities")
def opportunities(limit: int = 50, db: Session = Depends(get_db)):
    rows = list_opportunities(db, limit=limit)
    return [
        {
            "id": row.id,
            "title": row.canonical_title,
            "publisher": row.publisher,
            "issue_number": row.issue_number,
            "release_date": row.release_date,
            "price": row.price,
            "currency": row.currency,
            "source": row.source,
            "source_url": row.source_url,
            "variant_type": row.variant_type,
            "ratio": row.ratio,
            "is_exclusive": row.is_exclusive,
            "is_signed": row.is_signed,
            "limited_print_run": row.limited_print_run,
            "radar_score": row.radar_score,
        }
        for row in rows
    ]
