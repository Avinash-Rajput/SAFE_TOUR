import json
import logging
from contextlib import asynccontextmanager

import firebase_admin
from fastapi import FastAPI
from fastapi.middleware.cors import CORSMiddleware
from sqlalchemy import text

from app.config import settings
from app.db.session import engine
from app.routers import health, users, scores, sos, live_share

logger = logging.getLogger(__name__)


def _init_firebase():
    """Initialize Firebase Admin SDK from environment JSON."""
    if not firebase_admin._apps:
        cred_dict = settings.firebase_credentials_dict
        cred = firebase_admin.credentials.Certificate(cred_dict)
        firebase_admin.initialize_app(cred)
        logger.info("✅ Firebase Admin SDK initialized")


async def _test_db_connection():
    """Verify database is reachable on startup."""
    async with engine.connect() as conn:
        await conn.execute(text("SELECT 1"))
    logger.info("✅ Database connection verified")


@asynccontextmanager
async def lifespan(app: FastAPI):
    # ── Startup ──────────────────────────────────────────────
    logger.info("🚀 SafeTour API starting up...")
    _init_firebase()
    await _test_db_connection()
    logger.info("✅ All startup checks passed")
    yield
    # ── Shutdown ─────────────────────────────────────────────
    await engine.dispose()
    logger.info("🛑 SafeTour API shut down cleanly")


app = FastAPI(
    title="SafeTour API",
    version="0.0.1",
    description="Backend API for SafeTour — urban safety scores, SOS, and live location sharing.",
    lifespan=lifespan,
    docs_url="/docs",
    redoc_url="/redoc",
)

# ── CORS ─────────────────────────────────────────────────────────────────────
app.add_middleware(
    CORSMiddleware,
    allow_origins=settings.allowed_origins,
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)

# ── Routers ───────────────────────────────────────────────────────────────────
app.include_router(health.router, prefix="/api/v1")
app.include_router(users.router, prefix="/api/v1")
app.include_router(scores.router, prefix="/api/v1")
app.include_router(sos.router, prefix="/api/v1")
app.include_router(live_share.router, prefix="/api/v1")


@app.get("/")
async def root():
    return {
        "name": "SafeTour API",
        "version": "0.0.1",
        "docs": "/docs",
        "health": "/api/v1/health",
    }
