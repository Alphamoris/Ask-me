"""JSON API routes for programmatic access."""

from __future__ import annotations

from fastapi import APIRouter
from pydantic import BaseModel

from app.services.nlq_service import ask_question

router = APIRouter(prefix="/api", tags=["api"])


# ── Request / Response models ──────────────────────────────────────────────

class QuestionRequest(BaseModel):
    question: str


class QuestionResponse(BaseModel):
    question: str
    sql: str
    columns: list[str]
    rows: list[list]
    row_count: int
    error: str


# ── Endpoints ──────────────────────────────────────────────────────────────

@router.post("/query", response_model=QuestionResponse)
async def api_query(body: QuestionRequest) -> QuestionResponse:
    """Translate a natural-language question to SQL, execute, and return JSON."""
    result = await ask_question(body.question)
    return QuestionResponse(
        question=result.question,
        sql=result.generated_sql,
        columns=result.columns,
        rows=result.rows,
        row_count=result.row_count,
        error=result.error,
    )
