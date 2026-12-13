"""Fixtures for tests.

SQLite by default: one file database for the run, rows wiped before each test.
Opt-in PostgreSQL: DRIVERS_APP_TEST_POSTGRES_SERVER_URL names a PostgreSQL server; its database is used
only to connect. The run creates its own database, drivers_app_pytest_<random>, runs only tests marked
`postgres` there, and drops it at the end, so nothing else on the server is touched.
"""

import os
import warnings
from collections.abc import Generator
from uuid import uuid4

import pytest
from fastapi.testclient import TestClient
from sqlalchemy import create_engine, text
from sqlalchemy.engine import make_url
from sqlmodel import SQLModel

_POSTGRES_SERVER_URL = os.environ.get("DRIVERS_APP_TEST_POSTGRES_SERVER_URL")
_POSTGRES_URL = (
    make_url(_POSTGRES_SERVER_URL)
    .set(database=f"drivers_app_pytest_{uuid4().hex[:12]}")
    .render_as_string(hide_password=False)
    if _POSTGRES_SERVER_URL
    else None
)
# Set before the app import below: `get_settings()` reads DATABASE_URL once and caches it.
os.environ["DATABASE_URL"] = _POSTGRES_URL or "sqlite:///./test_drivers_app.db"

from drivers_app.db import get_engine, reset_engine  # noqa: E402
from drivers_app.main import app  # noqa: E402


def pytest_configure(config: pytest.Config) -> None:
    config.addinivalue_line(
        "markers", "postgres: needs PostgreSQL; runs only when DRIVERS_APP_TEST_POSTGRES_SERVER_URL is set"
    )


def pytest_collection_modifyitems(config: pytest.Config, items: list[pytest.Item]) -> None:
    if _POSTGRES_URL:
        # The rest of the suite is written for SQLite; on PostgreSQL run only what needs it.
        unmarked = [item for item in items if item.get_closest_marker("postgres") is None]
        items[:] = [item for item in items if item.get_closest_marker("postgres") is not None]
        config.hook.pytest_deselected(items=unmarked)
    else:
        for item in items:
            if item.get_closest_marker("postgres") is not None:
                item.add_marker(pytest.mark.skip(reason="needs PostgreSQL"))


def _wipe_sqlite_rows(engine) -> None:
    """Delete all rows from every mapped table. Much faster than drop_all/create_all before each test."""
    with engine.begin() as conn:
        conn.execute(text("PRAGMA foreign_keys=OFF"))
        try:
            for table in reversed(SQLModel.metadata.sorted_tables):
                conn.execute(table.delete())
        finally:
            conn.execute(text("PRAGMA foreign_keys=ON"))


def _require_own_database(conn) -> None:
    """Stop before any write unless the live connection is in the database this run created."""
    expected = make_url(_POSTGRES_URL).database
    actual = conn.execute(text("SELECT current_database()")).scalar_one()
    if actual != expected:
        pytest.fail(f"PostgreSQL tests are connected to {actual!r}, not their own {expected!r}; nothing was written")


def _wipe_postgres_rows(engine) -> None:
    tables = ", ".join(engine.dialect.identifier_preparer.format_table(t) for t in SQLModel.metadata.sorted_tables)
    with engine.begin() as conn:
        _require_own_database(conn)
        conn.execute(text(f"TRUNCATE {tables} RESTART IDENTITY CASCADE"))


def _postgres_test_db(engine) -> Generator[None, None, None]:
    if engine.dialect.name != "postgresql":
        pytest.fail("DRIVERS_APP_TEST_POSTGRES_SERVER_URL must be a PostgreSQL URL")
    server = create_engine(_POSTGRES_SERVER_URL, isolation_level="AUTOCOMMIT")
    name = engine.dialect.identifier_preparer.quote(engine.url.database)
    with server.connect() as conn:
        # Fails if the name exists, so the run never adopts a database it did not create.
        conn.execute(text(f"CREATE DATABASE {name}"))
    try:
        with engine.connect() as conn:
            _require_own_database(conn)
        SQLModel.metadata.create_all(engine)
        yield
    finally:
        engine.dispose()
        reset_engine()
        with server.connect() as conn:
            conn.execute(text(f"DROP DATABASE IF EXISTS {name} WITH (FORCE)"))
        server.dispose()


@pytest.fixture(scope="session", autouse=True)
def _sqlite_test_db() -> Generator[None, None, None]:
    """Create SQLite schema once per session; per-test isolation uses row wipes."""
    reset_engine()
    engine = get_engine()
    if _POSTGRES_URL:
        yield from _postgres_test_db(engine)
        return
    if engine.dialect.name != "sqlite":
        pytest.fail("Backend tests expect DATABASE_URL to use SQLite")
    with warnings.catch_warnings():
        warnings.filterwarnings("ignore", message="Can't sort tables for DROP")
        SQLModel.metadata.drop_all(engine)
    SQLModel.metadata.create_all(engine)
    yield
    with warnings.catch_warnings():
        warnings.filterwarnings("ignore", message="Can't sort tables for DROP")
        SQLModel.metadata.drop_all(engine)
    engine.dispose()
    reset_engine()


@pytest.fixture(autouse=True)
def reset_db(_sqlite_test_db: None) -> Generator[None, None, None]:
    (_wipe_postgres_rows if _POSTGRES_URL else _wipe_sqlite_rows)(get_engine())
    yield


@pytest.fixture()
def client() -> Generator[TestClient, None, None]:
    with TestClient(app) as test_client:
        yield test_client
