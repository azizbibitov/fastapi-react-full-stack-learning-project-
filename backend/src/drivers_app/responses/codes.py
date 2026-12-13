"""Every error code the API can return, and the only place they are defined
.

Member names are `<DOMAIN>_<ENTRY>`. A value is a published identifier a client may branch on, so
changing one is a contract change.
"""

from __future__ import annotations

from drivers_app.responses.base import ErrorCodeEnum


class ErrorCode(ErrorCodeEnum):
    DRIVERS_DRIVER_NOT_FOUND = "drivers_driver_not_found"
