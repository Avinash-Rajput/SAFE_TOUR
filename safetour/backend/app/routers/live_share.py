from fastapi import APIRouter, Depends
from app.middleware.auth import get_current_user

router = APIRouter(prefix="/live-share", tags=["Live Share"])


@router.post("/start")
async def start_session(current_user: dict = Depends(get_current_user)):
    """Placeholder — will be implemented in Phase 6."""
    return {"message": "Live Share endpoint coming in Phase 6"}
