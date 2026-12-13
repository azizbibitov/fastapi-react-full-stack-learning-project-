"""The mechanism behind every API error.

* `ApiError` — a frozen value describing one failure: a stable error code, an HTTP status and a
  caller-facing message. Calling it produces an `ApiException`.
* `ApiException` — the one exception type routes raise. `handler.api_exception_handler` is the only
  thing that turns it into a response, so no route decides a status code, a body shape or an error code.

`log_context` is logged server-side and never appears in the response body.
"""

from __future__ import annotations

from collections.abc import Mapping
from dataclasses import dataclass
from enum import StrEnum
from typing import Any

LogContext = Mapping[str, Any]


class ErrorCodeEnum(StrEnum):
    """Base for the catalogue's error-code enum. Empty on purpose, so it can be subclassed."""


class ApiException(Exception):
    """Raised at the call site, serialized by exactly one handler."""

    __slots__ = ("error", "log_context", "message")

    def __init__(self, error: ApiError, *, log_context: LogContext | None = None) -> None:
        self.error = error
        self.log_context = dict(log_context) if log_context else {}
        self.message = error.message
        # Exception.args carries the caller-facing message only, so `str(exc)` cannot leak `log_context`.
        super().__init__(self.message)

    @property
    def code(self) -> ErrorCodeEnum:
        return self.error.code

    @property
    def status(self) -> int:
        return self.error.status

    def public_body(self) -> dict[str, str]:
        """The response body. `log_context` is structurally absent, not filtered out."""

        return {"code": self.code.value, "message": self.message, "detail": self.message}

    def __repr__(self) -> str:
        return f"ApiException(code={self.code.value!r}, status={self.status}, message={self.message!r})"


@dataclass(frozen=True, slots=True, kw_only=True)
class ApiError:
    """One failure the API can return. Calling it mints the `ApiException` to raise."""

    code: ErrorCodeEnum
    status: int
    message: str

    def __call__(self, *, log_context: LogContext | None = None) -> ApiException:
        return ApiException(self, log_context=log_context)
