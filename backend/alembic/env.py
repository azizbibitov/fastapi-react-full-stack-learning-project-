"""Alembic environment."""

from __future__ import annotations

import importlib
import sys
from logging.config import fileConfig
from pathlib import Path

from sqlalchemy import engine_from_config, pool
from sqlmodel import SQLModel

from alembic import context

# ensure backend/src is on the path so we can import drivers_app
CURRENT_DIR = Path(__file__).resolve().parent
sys.path.append(str(CURRENT_DIR.parent / "src"))

from drivers_app.config import get_settings

# Single Alembic registry point: import model modules once so SQLModel metadata
# is fully populated for autogenerate and metadata-based migrations.
_ALEMBIC_MODEL_REGISTRY = (importlib.import_module("drivers_app.drivers.models"),)

config = context.config


def _set_sqlalchemy_url(url: str) -> None:
    """Set sqlalchemy.url, escaping % for Alembic's ConfigParser.

    Alembic stores main options in a ConfigParser, which treats % as interpolation syntax, so a
    URL-encoded password would otherwise raise "ValueError: invalid interpolation syntax".
    ConfigParser turns %% back into a literal % when the value is read.
    """
    config.set_main_option("sqlalchemy.url", url.replace("%", "%%"))


_set_sqlalchemy_url(get_settings().database_url)

if config.config_file_name is not None:
    fileConfig(config.config_file_name)

target_metadata = SQLModel.metadata


def run_migrations_offline() -> None:
    url = config.get_main_option("sqlalchemy.url")
    context.configure(
        url=url,
        target_metadata=target_metadata,
        literal_binds=True,
        dialect_opts={"paramstyle": "named"},
    )
    with context.begin_transaction():
        context.run_migrations()


def run_migrations_online() -> None:
    connectable = engine_from_config(
        config.get_section(config.config_ini_section),
        prefix="sqlalchemy.",
        poolclass=pool.NullPool,
    )

    with connectable.connect() as connection:
        context.configure(
            connection=connection,
            target_metadata=target_metadata,
            compare_type=True,
            render_as_batch=bool(connection.dialect.__dict__.get("name") == "sqlite"),
        )
        with context.begin_transaction():
            context.run_migrations()


if context.is_offline_mode():
    run_migrations_offline()
else:
    run_migrations_online()
