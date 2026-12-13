"""create the drivers table

Adds `drivers`, the table behind `drivers_app.drivers.models.Driver`.

Revision ID: 0001_create_drivers
Revises:
Create Date: 2026-12-13
"""

from __future__ import annotations

import sqlalchemy as sa
from alembic import op
from sqlalchemy import inspect as sa_inspect

revision = "0001_create_drivers"
down_revision = None
branch_labels = None
depends_on = None


def _table_names(bind) -> set[str]:
    return set(sa_inspect(bind).get_table_names())


def upgrade() -> None:
    bind = op.get_bind()
    tables = _table_names(bind)

    # Guarded rather than unconditional because the schema has two sources of truth: an
    # existing database may already carry this table from `SQLModel.metadata.create_all`
    # at app startup.
    if "drivers" not in tables:
        op.create_table(
            "drivers",
            sa.Column("id", sa.Integer(), nullable=False),
            sa.Column("name", sa.String(length=100), nullable=False),
            sa.Column("phone", sa.String(length=30), nullable=False),
            sa.Column("status", sa.Enum("ACTIVE", "INACTIVE", name="driverstatus"), nullable=False),
            sa.Column("created_at", sa.DateTime(timezone=True), nullable=False),
            sa.PrimaryKeyConstraint("id"),
        )


def downgrade() -> None:
    bind = op.get_bind()
    tables = _table_names(bind)

    if "drivers" in tables:
        op.drop_table("drivers")
    sa.Enum(name="driverstatus").drop(bind, checkfirst=True)
