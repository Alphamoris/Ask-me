"""Async database connection pool using asyncpg."""

from __future__ import annotations

import logging
from contextlib import asynccontextmanager
from typing import AsyncIterator

import asyncpg

from app.config import get_settings

logger = logging.getLogger(__name__)

# Module-level pool reference (set during lifespan startup)
_pool: asyncpg.Pool | None = None


async def init_pool() -> asyncpg.Pool:
    """Create the global connection pool. Called once at app startup."""
    global _pool
    settings = get_settings()
    logger.info("Connecting to AlloyDB at %s:%s/%s", settings.db_host, settings.db_port, settings.db_name)

    ssl_mode = settings.db_ssl_mode
    ssl_param = ssl_mode if ssl_mode not in ("", "disable") else None

    _pool = await asyncpg.create_pool(
        host=settings.db_host,
        port=settings.db_port,
        database=settings.db_name,
        user=settings.db_user,
        password=settings.db_password,
        ssl=ssl_param,
        min_size=2,
        max_size=10,
        command_timeout=60,
    )
    logger.info("Database pool created successfully.")
    return _pool


async def close_pool() -> None:
    """Gracefully close the pool. Called at app shutdown."""
    global _pool
    if _pool is not None:
        await _pool.close()
        _pool = None
        logger.info("Database pool closed.")


def get_pool() -> asyncpg.Pool:
    """Return the current pool (raises if not initialised)."""
    if _pool is None:
        raise RuntimeError("Database pool is not initialised. Call init_pool() first.")
    return _pool


@asynccontextmanager
async def acquire() -> AsyncIterator[asyncpg.Connection]:
    """Convenience context manager to acquire a connection from the pool."""
    pool = get_pool()
    async with pool.acquire() as conn:
        yield conn
