"""Engine and session."""
import os
from collections.abc import Generator

from sqlmodel import Session, SQLModel, create_engine

engine = create_engine(os.environ.get("DATABASE_URL", "postgresql+psycopg://localhost/drivers_app"))


def create_db_and_tables() -> None:
    SQLModel.metadata.create_all(engine)


def get_session() -> Generator[Session]:
    """FastAPI dependency: one database session per request."""
    with Session(engine) as session:
        yield session
