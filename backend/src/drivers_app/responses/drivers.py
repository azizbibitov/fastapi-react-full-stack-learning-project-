"""Canonical API responses — drivers domain."""

from __future__ import annotations

from fastapi import status

from drivers_app.responses.base import ApiError
from drivers_app.responses.codes import ErrorCode


class Drivers:
    """Every response the drivers domain can produce. Reached as `R.Drivers.<NAME>`."""

    DRIVER_NOT_FOUND = ApiError(
        code=ErrorCode.DRIVERS_DRIVER_NOT_FOUND,
        status=status.HTTP_404_NOT_FOUND,
        message="Driver not found.",
    )
    # Use when: a driver_id doesn't resolve to a driver.
