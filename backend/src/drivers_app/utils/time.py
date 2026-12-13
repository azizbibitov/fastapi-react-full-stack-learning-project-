"""Time helpers."""

from datetime import datetime, timezone


def now_utc() -> datetime:
    """Return current UTC datetime with tzinfo."""
    return datetime.now(timezone.utc)
