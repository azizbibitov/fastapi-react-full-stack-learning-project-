"""The mechanism behind every API error.

* `ApiError` — a frozen value describing one failure: a stable error code, an HTTP status and a
  caller-facing message. Calling it produces an `ApiException`.
* `ApiException` — the one exception type routes raise. `handler.api_exception_handler` is the only
  thing that turns it into a response, so no route decides a status code, a body shape or an error code.
"""

from __future__ import annotations

from dataclasses import dataclass
from enum import StrEnum


class ErrorCodeEnum(StrEnum):
    """Base for the catalogue's error-code enum. Empty on purpose, so it can be subclassed."""


class ApiException(Exception):
    """Raised at the call site, serialized by exactly one handler."""

    __slots__ = ("error", "message")

    def __init__(self, error: ApiError) -> None:
        self.error = error
        self.message = error.message
        super().__init__(self.message)

    @property
    def code(self) -> ErrorCodeEnum:
        return self.error.code

    @property
    def status(self) -> int:
        return self.error.status

    def public_body(self) -> dict[str, str]:
        """The response body."""

        return {"code": self.code.value, "message": self.message, "detail": self.message}


@dataclass(frozen=True, slots=True, kw_only=True)
class ApiError:
    """One failure the API can return. Calling it mints the `ApiException` to raise."""

    code: ErrorCodeEnum
    status: int
    message: str

    def __call__(self) -> ApiException:
        return ApiException(self)
