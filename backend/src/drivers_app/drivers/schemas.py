"""What the API accepts and returns. Separate from the table."""
from datetime import datetime
from typing import Annotated

from pydantic import BaseModel, StringConstraints

from drivers_app.drivers.models import DriverStatus

Name = Annotated[str, StringConstraints(strip_whitespace=True, min_length=1, max_length=100)]
Phone = Annotated[str, StringConstraints(strip_whitespace=True, min_length=1, max_length=30)]


class DriverCreate(BaseModel):
    name: Name
    phone: Phone


class DriverUpdate(BaseModel):
    """Every field optional: send only what changes."""

    name: Name | None = None
    phone: Phone | None = None
    status: DriverStatus | None = None


class DriverResponse(BaseModel):
    id: int
    name: str
    phone: str
    status: DriverStatus
    created_at: datetime
