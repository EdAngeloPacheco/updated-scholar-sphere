from fastapi import HTTPException
from psycopg2 import Error

from app.db_errors import raise_db_http_error
from database.database import fetch_all, fetch_one


def create_author(db, payload):
    try:
        row = fetch_one(
            db,
            """
            INSERT INTO authors (author_name)
            VALUES (%s)
            RETURNING author_id, author_name
            """,
            (payload.author_name.strip(),),
        )
        db.commit()
        return row
    except Error as exc:
        raise_db_http_error(db, exc, conflict_detail="Author already exists")


def list_authors(db, search: str | None, skip: int, limit: int):
    search_pattern = f"%{search.strip()}%" if search else None
    return fetch_all(
        db,
        """
        SELECT author_id, author_name
        FROM authors
        WHERE (%s IS NULL OR author_name ILIKE %s)
        ORDER BY author_name ASC, author_id ASC
        OFFSET %s LIMIT %s
        """,
        (search, search_pattern, skip, limit),
    )


def get_author(db, author_id: int):
    row = fetch_one(
        db,
        "SELECT author_id, author_name FROM authors WHERE author_id = %s",
        (author_id,),
    )
    if not row:
        raise HTTPException(status_code=404, detail="Author not found")
    return row
