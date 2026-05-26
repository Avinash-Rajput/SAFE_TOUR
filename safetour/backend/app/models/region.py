from sqlalchemy import Column, Text, Integer, TIMESTAMP
from sqlalchemy.dialects.postgresql import UUID, JSONB
from sqlalchemy.sql import func
import uuid
from app.db.base import Base


class RegionScore(Base):
    __tablename__ = "region_scores"

    id = Column(UUID(as_uuid=True), primary_key=True, default=uuid.uuid4)
    zone_id = Column(Text, nullable=False, index=True)
    zone_name = Column(Text, nullable=False)
    city = Column(Text, nullable=False, index=True)
    day_score = Column(Integer, nullable=True)
    night_score = Column(Integer, nullable=True)
    score_reasons = Column(JSONB, nullable=False, default=list)
    incident_breakdown = Column(JSONB, nullable=False, default=dict)
    polygon = Column(JSONB, nullable=False)
    last_updated = Column(TIMESTAMP(timezone=True), server_default=func.now(), onupdate=func.now())
