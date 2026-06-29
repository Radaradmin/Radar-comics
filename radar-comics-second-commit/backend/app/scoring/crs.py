from app.models.comic import NormalizedComic


class ComicRadarScorer:
    def score(self, comic: NormalizedComic) -> int:
        score = 40

        if comic.is_exclusive:
            score += 15
        if comic.is_signed:
            score += 12
        if comic.ratio:
            score += 15
        if comic.limited_print_run:
            if comic.limited_print_run <= 500:
                score += 18
            elif comic.limited_print_run <= 1500:
                score += 10
        if comic.cover_artist:
            score += 5
        if comic.variant_type:
            score += 5
        if comic.price and comic.price <= 25:
            score += 5

        return max(0, min(score, 100))
