"""The app. Run: .venv/bin/uvicorn drivers_app.main:app --app-dir src --host 0.0.0.0 --port 8000 --reload

A new module (e.g. trucks) = a new folder like `drivers/` plus one `api.include_router` line.
"""
from contextlib import asynccontextmanager

from fastapi import APIRouter, FastAPI
from fastapi.middleware.cors import CORSMiddleware

from drivers_app.config import get_settings
from drivers_app.db import create_db_and_tables
from drivers_app.drivers.router import router as drivers_router
from drivers_app.responses.handler import register_exception_handlers


@asynccontextmanager
async def lifespan(_: FastAPI):
    create_db_and_tables()
    yield


app = FastAPI(title="Drivers App", lifespan=lifespan)

# The one place an ApiException becomes a response — see drivers_app/responses/handler.py.
# Registered before the routers so it is in place for anything they raise.
register_exception_handlers(app)


# CORS
#
# Browsers treat "localhost" and "127.0.0.1" as different origins, so both spellings of the web
# dev server are listed.
LOCAL_DEV_ORIGINS = (
    "http://localhost:5173",
    "http://127.0.0.1:5173",
)


def build_cors_origins(raw: str) -> list[str]:
    """Turn the FRONTEND_ORIGINS setting into the list handed to CORSMiddleware.

    "*" is returned untouched, and allow_credentials is disabled in that case — a wildcard that
    also claims to allow credentials is rejected by browsers, so the two must stay in step.
    """

    origins = [origin.strip() for origin in raw.split(",") if origin.strip()]
    if not origins or origins == ["*"]:
        return ["*"]
    for local_origin in LOCAL_DEV_ORIGINS:
        if local_origin not in origins:
            origins.append(local_origin)
    return origins


frontend_origins = build_cors_origins(get_settings().frontend_origins)

app.add_middleware(
    CORSMiddleware,
    allow_origins=frontend_origins,
    allow_credentials=frontend_origins != ["*"],
    allow_methods=["*"],
    allow_headers=["*"],
)

api = APIRouter(prefix="/api/v1")
api.include_router(drivers_router)

app.include_router(api)
