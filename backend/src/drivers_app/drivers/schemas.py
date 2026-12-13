"""What the API accepts. Separate from the table, as in Plata."""
from typing import Annotated

from pydantic import BaseModel, StringConstraints

from drivers_app.drivers.models import DriverStatus

Name = Annotated[str, StringConstraints(strip_whitespace=True, min_length=1, max_length=100)]
Phone = Annotated[str, StringConstraints(strip_whitespace=True, min_length=1, max_length=30)]


class DriverCreate(BaseModel):
    name: Name
    phone: Phone


class DriverUpdate(BaseModel):
    status: DriverStatus
