from datetime import date
from app.models.comic import RawComicItem
from app.sources.base import ComicSource


class DemoPrivateFeedSource(ComicSource):
    """Fuente controlada para comprobar el pipeline antes de conectar webs reales."""

    name = "demo_private_feed"

    async def fetch_items(self) -> list[RawComicItem]:
        return [
            RawComicItem(
                source=self.name,
                source_url="https://example.local/radar/amazing-spider-man-1-variant",
                title="Amazing Spider-Man #1 Exclusive Variant",
                publisher="Marvel",
                issue_number="1",
                release_date=date(2026, 7, 15),
                writer="Demo Writer",
                artist="Demo Artist",
                cover_artist="Demo Cover Artist",
                price=19.99,
                variant_type="exclusive variant",
                is_exclusive=True,
                limited_print_run=800,
            ),
            RawComicItem(
                source=self.name,
                source_url="https://example.local/radar/batman-1-25-ratio",
                title="Batman #1 1:25 Ratio Variant",
                publisher="DC",
                issue_number="1",
                release_date=date(2026, 7, 22),
                cover_artist="Demo Cover Artist",
                price=34.99,
                variant_type="ratio variant",
                ratio="1:25",
            ),
        ]
