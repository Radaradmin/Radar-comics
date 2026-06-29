from abc import ABC, abstractmethod
from app.models.comic import RawComicItem


class ComicSource(ABC):
    name: str

    @abstractmethod
    async def fetch_items(self) -> list[RawComicItem]:
        raise NotImplementedError
