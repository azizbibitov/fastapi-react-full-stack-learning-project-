"""The `drivers` table."""
from datetime import datetime
from enum import StrEnum

import sqlalchemy as sa
from sqlmodel import Field, SQLModel

from drivers_app.utils.time import now_utc


class DriverStatus(StrEnum):
    ACTIVE = "active"
    INACTIVE = "inactive"


class Driver(SQLModel, table=True):
    __tablename__ = "drivers"

    id: int | None = Field(default=None, primary_key=True)
    name: str = Field(max_length=100)
    phone: str = Field(max_length=30)
    status: DriverStatus = Field(default=DriverStatus.ACTIVE)
    created_at: datetime = Field(
        default_factory=now_utc, sa_column=sa.Column(sa.DateTime(timezone=True), nullable=False)
    )
