"""Tests run against the `drivers_app_test` Postgres database, recreated before each test."""
import os

# Set before the app import below: `db.py` builds its engine from DATABASE_URL on import.
os.environ["DATABASE_URL"] = "postgresql+psycopg://localhost/drivers_app_test"

import pytest  # noqa: E402
from fastapi.testclient import TestClient  # noqa: E402
from sqlmodel import SQLModel  # noqa: E402

from drivers_app.db import engine  # noqa: E402
from drivers_app.main import app  # noqa: E402


@pytest.fixture()
def client():
    SQLModel.metadata.drop_all(engine)
    with TestClient(app) as client:  # entering runs the lifespan, which creates the table
        yield client
