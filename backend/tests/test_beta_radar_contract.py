import unittest

from app.main import app
from app.services.radar_service import get_today_opportunities


class BetaRadarContractTests(unittest.TestCase):
    def test_feed_contains_only_explicit_demo_records(self):
        items = get_today_opportunities()
        self.assertTrue(items)
        self.assertTrue(all(item.is_demo for item in items))
        self.assertTrue(all(item.source_name for item in items))
        self.assertTrue(all(item.observed_at for item in items))

    def test_feed_schema_has_no_score_or_recommendation_fields(self):
        item = get_today_opportunities()[0].model_dump()
        self.assertNotIn("score", item)
        self.assertNotIn("radar_score", item)
        self.assertNotIn("recommendation", item)

    def test_versioned_radar_and_health_routes_exist(self):
        paths = app.openapi()["paths"]
        self.assertIn("/api/v1/radar", paths)
        self.assertIn("/health", paths)


if __name__ == "__main__":
    unittest.main()
