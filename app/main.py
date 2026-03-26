"""FastAPI application entry point."""

from __future__ import annotations

import logging
import os
from contextlib import asynccontextmanager
from pathlib import Path

from fastapi import FastAPI
from fastapi.staticfiles import StaticFiles
from fastapi.templating import Jinja2Templates

from app.config import get_settings
from app.db import close_pool, init_pool
from app.routers import api, pages

# ── Logging ──────────────────────────────────────────────────────────────
logging.basicConfig(
    level=logging.INFO,
    format="%(asctime)s  %(levelname)-8s  %(name)s  %(message)s",
)
logger = logging.getLogger(__name__)


# ── Paths ────────────────────────────────────────────────────────────────
BASE_DIR = Path(__file__).resolve().parent
TEMPLATES_DIR = BASE_DIR / "templates"
STATIC_DIR = BASE_DIR / "static"


# ── Lifespan (startup / shutdown) ────────────────────────────────────────
@asynccontextmanager
async def lifespan(app: FastAPI):
    """Manage startup and shutdown resources."""
    # Startup
    try:
        await init_pool()
        logger.info("Database pool initialised.")
    except Exception:
        logger.warning(
            "Could not connect to database – the app will start but queries will fail. "
            "Set DB_HOST, DB_PORT, DB_NAME, DB_USER, DB_PASSWORD environment variables."
        )
    yield
    # Shutdown
    await close_pool()


# ── FastAPI App ──────────────────────────────────────────────────────────
settings = get_settings()

app = FastAPI(
    title=settings.app_title,
    description="Natural-language analytics for university learning data, powered by AlloyDB AI.",
    version="1.0.0",
    lifespan=lifespan,
)

# Mount static files
app.mount("/static", StaticFiles(directory=str(STATIC_DIR)), name="static")

# Attach Jinja2 templates to app state for use in routers
app.state.templates = Jinja2Templates(directory=str(TEMPLATES_DIR))

# Include routers
app.include_router(pages.router)
app.include_router(api.router)


# ── Development entry-point ─────────────────────────────────────────────
if __name__ == "__main__":
    import uvicorn

    port = int(os.environ.get("PORT", 8080))
    uvicorn.run(
        "app.main:app",
        host="0.0.0.0",
        port=port,
        reload=True,
    )
