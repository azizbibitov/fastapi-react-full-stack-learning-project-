"""The app. Run: .venv/bin/uvicorn drivers_app.main:app --app-dir src --host 0.0.0.0 --port 8000 --reload

A new module (e.g. trucks) = a new folder like `drivers/` plus one `include_router` line.
"""
from contextlib import asynccontextmanager

from fastapi import FastAPI

from drivers_app.db import create_db_and_tables
from drivers_app.drivers.router import router as drivers_router


@asynccontextmanager
async def lifespan(_: FastAPI):
    create_db_and_tables()
    yield


app = FastAPI(title="Drivers App", lifespan=lifespan)
app.include_router(drivers_router, prefix="/api/v1")
