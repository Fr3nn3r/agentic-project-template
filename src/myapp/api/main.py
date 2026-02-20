"""FastAPI application entry point."""

import os

from dotenv import load_dotenv
from fastapi import FastAPI
from fastapi.middleware.cors import CORSMiddleware

from myapp.api.routers import health

load_dotenv()

app = FastAPI(
    title="My App API",
    description="Backend API",
    version="0.1.0",
)

# CORS for React frontend
_cors_origins = ["http://localhost:5173", "http://localhost:3000"]

_extra = os.getenv("CORS_EXTRA_ORIGINS", "")
if _extra:
    _cors_origins.extend(o.strip() for o in _extra.split(",") if o.strip())

app.add_middleware(
    CORSMiddleware,
    allow_origins=_cors_origins,
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)

app.include_router(health.router)
