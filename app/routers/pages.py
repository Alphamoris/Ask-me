"""HTML page routes – serves Jinja2 templates."""

from __future__ import annotations

from fastapi import APIRouter, Form, Request
from fastapi.responses import HTMLResponse

from app.services.nlq_service import QueryResult, ask_question

router = APIRouter(tags=["pages"])

# ── Predefined example questions for the UI ────────────────────────────────
EXAMPLE_QUESTIONS: list[str] = [
    "Which students in B.Tech CSE semester 3 have attendance below 75% in Data Structures this term?",
    "For the Algorithms course this semester, list the top 10 students by average assessment score with their attendance percentage.",
    "Which concepts in Database Systems do first-year students struggle with the most?",
    "Show students whose performance is improving over consecutive semesters despite low overall attendance.",
    "What is the average score for each assessment type across all courses this term?",
    "List all courses where more than 20% of enrolled students have failed or dropped out.",
]


@router.get("/", response_class=HTMLResponse)
async def index(request: Request) -> HTMLResponse:
    """Landing page."""
    return request.app.state.templates.TemplateResponse(
        request=request,
        name="index.html",
        context={},
    )


@router.get("/query", response_class=HTMLResponse)
async def query_page(request: Request) -> HTMLResponse:
    """Query interface – GET renders the form."""
    return request.app.state.templates.TemplateResponse(
        request=request,
        name="query.html",
        context={
            "examples": EXAMPLE_QUESTIONS,
            "result": None,
        },
    )


@router.post("/query", response_class=HTMLResponse)
async def query_submit(request: Request, question: str = Form(...)) -> HTMLResponse:
    """Query interface – POST processes the question."""
    result: QueryResult = await ask_question(question)

    return request.app.state.templates.TemplateResponse(
        request=request,
        name="query.html",
        context={
            "examples": EXAMPLE_QUESTIONS,
            "result": result,
        },
    )
