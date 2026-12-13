"""The one catalogue every route reads its API errors from.

A route needs exactly one import::

    from drivers_app.responses import R

    raise R.Drivers.DRIVER_NOT_FOUND()

One module per domain, each exposing a single namespace class bound here. `base` holds the mechanism,
`codes` the `ErrorCode` enum, `handler` the single registered exception handler.
"""

from __future__ import annotations

from drivers_app.responses.base import ApiError, ApiException, LogContext
from drivers_app.responses.codes import ErrorCode
from drivers_app.responses.drivers import Drivers


class R:
    """Every domain namespace, composed. The only name route modules import."""

    Drivers = Drivers


__all__ = ["R", "ApiError", "ApiException", "ErrorCode", "LogContext"]
