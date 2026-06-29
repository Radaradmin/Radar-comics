from pydantic import BaseModel, Field


class Opportunity(BaseModel):
    title: str
    issue: str | None = None
    publisher: str
    artist: str | None = None
    cover_type: str | None = None
    reason: str
    score: int = Field(ge=0, le=100)
    risk: str
    source: str
