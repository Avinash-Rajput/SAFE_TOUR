from fastapi import APIRouter, Depends
from app.middleware.auth import get_current_user

router = APIRouter(prefix="/users", tags=["Users"])


@router.get("/me")
async def get_me(current_user: dict = Depends(get_current_user)):
    """Placeholder — will be implemented in P1-004."""
    return {"firebase_uid": current_user["uid"], "message": "User endpoint coming in P1-004"}
