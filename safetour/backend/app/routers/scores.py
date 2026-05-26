from fastapi import APIRouter, Depends
from app.middleware.auth import get_optional_user

router = APIRouter(prefix="/scores", tags=["Safety Scores"])


@router.get("/{city}")
async def get_city_scores(city: str, current_user=Depends(get_optional_user)):
    """Placeholder — will be implemented in P2-002."""
    return {"city": city, "message": "Scores endpoint coming in P2-002"}
