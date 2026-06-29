import re
from app.models.comic import RawComicItem, NormalizedComic


def clean_title(title: str) -> str:
    cleaned = re.sub(r"\s+", " ", title).strip()
    cleaned = cleaned.replace("–", "-")
    return cleaned


class AtlasNormalizer:
    def normalize(self, item: RawComicItem) -> NormalizedComic:
        return NormalizedComic(
            canonical_title=clean_title(item.title),
            publisher=item.publisher,
            issue_number=item.issue_number,
            release_date=item.release_date,
            writer=item.writer,
            artist=item.artist,
            cover_artist=item.cover_artist,
            price=item.price,
            currency=item.currency,
            source=item.source,
            source_url=item.source_url,
            image_url=item.image_url,
            variant_type=item.variant_type,
            ratio=item.ratio,
            is_exclusive=item.is_exclusive,
            is_signed=item.is_signed,
            limited_print_run=item.limited_print_run,
        )
