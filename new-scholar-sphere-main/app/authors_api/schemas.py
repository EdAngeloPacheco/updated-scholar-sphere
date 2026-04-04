from pydantic import BaseModel, Field


class AuthorBase(BaseModel):
    author_name: str = Field(min_length=1, max_length=255)


class AuthorCreate(AuthorBase):
    pass


class AuthorResponse(AuthorBase):
    author_id: int
