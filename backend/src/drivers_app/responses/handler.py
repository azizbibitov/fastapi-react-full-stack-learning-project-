"""The single place an `ApiException` becomes an HTTP response.

Registered once in `drivers_app.main`. The body is::

    {"code": "drivers_driver_not_found", "message": "Driver not found.", "detail": "Driver not found."}
"""

from __future__ import annotations

import logging

from fastapi import FastAPI, Request
from fastapi.responses import JSONResponse

from drivers_app.responses.base import ApiException

logger = logging.getLogger("drivers_app.responses")


async def api_exception_handler(request: Request, exc: ApiException) -> JSONResponse:
    """Log the failure with its server-side context, then return the canonical body."""

    log = logger.error if exc.status >= 500 else logger.info
    log(
        "api_error code=%s status=%s %s %s context=%s",
        exc.code.value,
        exc.status,
        request.method,
        request.url.path,
        exc.log_context or "{}",
    )
    return JSONResponse(status_code=exc.status, content=exc.public_body())


def register_exception_handlers(app: FastAPI) -> None:
    """Wire the one handler. Called from `main`."""

    app.add_exception_handler(ApiException, api_exception_handler)  # type: ignore[arg-type]
