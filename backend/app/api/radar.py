from fastapi import APIRouter

from app.models.opportunity import RadarItem
from app.services.radar_service import get_today_opportunities

router = APIRouter()


@router.get("", response_model=list[RadarItem])
@router.get("/items", response_model=list[RadarItem])
def radar_today() -> list[RadarItem]:
    """Return observed Radar records.

    The current repository implementation returns clearly marked demo records.
    No scores, forecasts, or purchase recommendations are part of Beta 1.0.
    """
    return get_today_opportunities()
