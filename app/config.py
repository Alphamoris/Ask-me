"""Application configuration loaded from environment variables."""

from __future__ import annotations

from functools import lru_cache

from pydantic_settings import BaseSettings


class Settings(BaseSettings):
    """All settings are read from environment variables (or a `.env` file)."""

    # ── Database ────────────────────────────────────────────────
    db_host: str = "127.0.0.1"
    db_port: int = 5432
    db_name: str = "learning_analytics"
    db_user: str = "postgres"
    db_password: str = ""
    db_ssl_mode: str = "prefer"          # "require" for production

    # ── AlloyDB AI NL Configuration ─────────────────────────────
    alloydb_nl_config_id: str = "learning_analytics_config"

    # ── App ─────────────────────────────────────────────────────
    app_title: str = "Learning Analytics Explorer"
    debug: bool = False

    @property
    def dsn(self) -> str:
        """Return an asyncpg-compatible DSN string."""
        ssl = f"?ssl={self.db_ssl_mode}" if self.db_ssl_mode not in ("", "disable") else ""
        return (
            f"postgresql://{self.db_user}:{self.db_password}"
            f"@{self.db_host}:{self.db_port}/{self.db_name}{ssl}"
        )

    model_config = {
        "env_file": ".env",
        "env_file_encoding": "utf-8",
        "case_sensitive": False,
    }


@lru_cache
def get_settings() -> Settings:
    """Cached singleton so settings are parsed once."""
    return Settings()
