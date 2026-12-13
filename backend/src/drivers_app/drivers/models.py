"""The `drivers` table."""
from enum import StrEnum

from sqlmodel import Field, SQLModel


class DriverStatus(StrEnum):
    ACTIVE = "active"
    INACTIVE = "inactive"


class Driver(SQLModel, table=True):
    __tablename__ = "drivers"

    id: int | None = Field(default=None, primary_key=True)
    name: str = Field(max_length=100)
    phone: str = Field(max_length=30)
    status: DriverStatus = Field(default=DriverStatus.ACTIVE)
