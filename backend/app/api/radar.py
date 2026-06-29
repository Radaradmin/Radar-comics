from fastapi import APIRouter

from app.models.opportunity import Opportunity
from app.services.radar_service import get_today_opportunities

router = APIRouter()


@router.get("", response_model=list[Opportunity])
def radar_today() -> list[Opportunity]:
    """Return today's first radar opportunities.

    This endpoint currently uses curated demo data so the frontend can connect
    before the crawler is attached to real sources.
    """
    return get_today_opportunities()
