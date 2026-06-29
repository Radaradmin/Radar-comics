from app.models.comic import NormalizedComic
from app.scoring.crs import ComicRadarScorer


def test_score_rewards_exclusive_ratio_and_limited_run():
    comic = NormalizedComic(
        canonical_title="Test Comic #1",
        source="test",
        source_url="https://example.com/test",
        is_exclusive=True,
        ratio="1:25",
        limited_print_run=500,
        price=19.99,
    )
    assert ComicRadarScorer().score(comic) >= 90
