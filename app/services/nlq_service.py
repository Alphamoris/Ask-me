"""Service layer for AlloyDB AI natural-language→SQL queries."""

from __future__ import annotations

import logging
import re
from dataclasses import dataclass, field

import asyncpg

from app.config import get_settings
from app.db import acquire

logger = logging.getLogger(__name__)

# ---------------------------------------------------------------------------
# Data classes for clean results
# ---------------------------------------------------------------------------

@dataclass
class QueryResult:
    """Holds everything returned from a natural-language query."""

    question: str
    generated_sql: str = ""
    columns: list[str] = field(default_factory=list)
    rows: list[list] = field(default_factory=list)
    error: str = ""
    row_count: int = 0

    @property
    def success(self) -> bool:
        return self.error == "" and self.generated_sql != ""


# ---------------------------------------------------------------------------
# Safety helpers
# ---------------------------------------------------------------------------

_DISALLOWED_PATTERN = re.compile(
    r"\b(INSERT|UPDATE|DELETE|DROP|ALTER|TRUNCATE|CREATE|GRANT|REVOKE|EXECUTE)\b",
    re.IGNORECASE,
)


def _is_safe_select(sql: str) -> bool:
    """Return True only if the SQL is a read-only SELECT statement."""
    stripped = sql.strip().rstrip(";").strip()
    if not stripped.upper().startswith("SELECT"):
        return False
    if _DISALLOWED_PATTERN.search(stripped):
        return False
    return True


# ---------------------------------------------------------------------------
# Public API
# ---------------------------------------------------------------------------

async def ask_question(question: str) -> QueryResult:
    """
    End-to-end flow:
      1. Send the natural-language question to AlloyDB AI NL→SQL
      2. Validate the generated SQL (SELECT only)
      3. Execute the SQL
      4. Return structured results
    """
    result = QueryResult(question=question)
    settings = get_settings()
    config_id = settings.alloydb_nl_config_id

    try:
        async with acquire() as conn:
            # ── Step 1: Generate SQL via AlloyDB AI NL ──────────────
            row = await conn.fetchrow(
                "SELECT alloydb_ai_nl.get_sql("
                "  configuration_id => $1,"
                "  question => $2"
                ") AS generated_sql;",
                config_id,
                question,
            )

            if row is None or row["generated_sql"] is None:
                result.error = "AlloyDB AI could not generate SQL for this question."
                return result

            generated_sql: str = row["generated_sql"].strip()
            result.generated_sql = generated_sql

            # ── Step 2: Safety check ────────────────────────────────
            if not _is_safe_select(generated_sql):
                result.error = (
                    "The generated SQL is not a safe SELECT query and will not be executed. "
                    "Only read-only SELECT statements are allowed."
                )
                return result

            # ── Step 3: Execute the generated SQL ───────────────────
            rows = await conn.fetch(generated_sql)

            if rows:
                result.columns = list(rows[0].keys())
                result.rows = [list(r.values()) for r in rows]
                result.row_count = len(rows)
            else:
                result.columns = []
                result.rows = []
                result.row_count = 0

    except asyncpg.PostgresError as exc:
        logger.exception("Database error while processing NL query")
        result.error = f"Database error: {exc}"
    except Exception as exc:
        logger.exception("Unexpected error while processing NL query")
        result.error = f"An unexpected error occurred: {exc}"

    return result
