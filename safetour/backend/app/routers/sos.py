from fastapi import APIRouter, Depends
from app.middleware.auth import get_current_user

router = APIRouter(prefix="/sos", tags=["SOS"])


@router.post("/trigger")
async def trigger_sos(current_user: dict = Depends(get_current_user)):
    """Placeholder — will be implemented in P5-001."""
    return {"message": "SOS endpoint coming in Phase 5"}
