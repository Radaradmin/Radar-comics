from app.models.opportunity import Opportunity


def get_today_opportunities() -> list[Opportunity]:
    """Temporary curated data for the private beta API contract.

    The next commit will replace this with data produced by the first crawler
    connector and Atlas normalizer.
    """
    return [
        Opportunity(
            title="Ultimate Spider-Man",
            issue="#12",
            publisher="Marvel",
            artist="Marco Checchetto",
            cover_type="Main cover",
            reason="Strong current demand, key creative team and high collector attention.",
            score=92,
            risk="medium",
            source="demo",
        ),
        Opportunity(
            title="Transformers",
            issue="#21",
            publisher="Image / Skybound",
            artist="Daniel Warren Johnson",
            cover_type="Variant watch",
            reason="Energetic franchise momentum and strong artist-driven collector demand.",
            score=88,
            risk="medium",
            source="demo",
        ),
        Opportunity(
            title="Something is Killing the Children",
            issue="#41",
            publisher="BOOM! Studios",
            artist="Werther Dell'Edera",
            cover_type="Series watch",
            reason="Long-term collector base and continued interest in horror comics.",
            score=84,
            risk="medium-high",
            source="demo",
        ),
    ]
