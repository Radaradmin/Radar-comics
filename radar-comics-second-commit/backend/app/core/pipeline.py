from sqlalchemy.orm import Session
from app.db.repository import upsert_opportunity
from app.normalizer.atlas import AtlasNormalizer
from app.scoring.crs import ComicRadarScorer
from app.sources.demo_private_feed import DemoPrivateFeedSource


class RadarPipeline:
    def __init__(self) -> None:
        self.sources = [DemoPrivateFeedSource()]
        self.normalizer = AtlasNormalizer()
        self.scorer = ComicRadarScorer()

    async def run_once(self, db: Session) -> dict:
        saved = 0
        for source in self.sources:
            raw_items = await source.fetch_items()
            for item in raw_items:
                normalized = self.normalizer.normalize(item)
                normalized.radar_score = self.scorer.score(normalized)
                upsert_opportunity(db, normalized)
                saved += 1
        return {"sources": len(self.sources), "saved": saved}
