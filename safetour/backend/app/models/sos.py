from sqlalchemy import Column, Text, Integer, Double, Boolean, TIMESTAMP, ForeignKey, CheckConstraint
from sqlalchemy.dialects.postgresql import UUID
from sqlalchemy.orm import relationship
from sqlalchemy.sql import func
import uuid
from app.db.base import Base


class SosEvent(Base):
    __tablename__ = "sos_events"

    id = Column(UUID(as_uuid=True), primary_key=True, default=uuid.uuid4)
    user_id = Column(UUID(as_uuid=True), ForeignKey("users.id", ondelete="CASCADE"), nullable=False, index=True)
    status = Column(Text, nullable=False, default="active")
    trigger_method = Column(Text, nullable=True)
    initial_lat = Column(Double, nullable=False)
    initial_lng = Column(Double, nullable=False)
    battery_at_trigger = Column(Integer, nullable=True)
    fired_at = Column(TIMESTAMP(timezone=True), server_default=func.now())
    cancelled_at = Column(TIMESTAMP(timezone=True), nullable=True)
    session_id = Column(Text, unique=True, nullable=True)

    user = relationship("User", back_populates="sos_events")
    pings = relationship("SosPing", back_populates="sos_event", cascade="all, delete")


class SosPing(Base):
    __tablename__ = "sos_pings"

    id = Column(UUID(as_uuid=True), primary_key=True, default=uuid.uuid4)
    sos_event_id = Column(UUID(as_uuid=True), ForeignKey("sos_events.id", ondelete="CASCADE"), nullable=False, index=True)
    lat = Column(Double, nullable=False)
    lng = Column(Double, nullable=False)
    battery = Column(Integer, nullable=True)
    pinged_at = Column(TIMESTAMP(timezone=True), server_default=func.now())

    sos_event = relationship("SosEvent", back_populates="pings")


class LiveShareSession(Base):
    __tablename__ = "live_share_sessions"

    id = Column(UUID(as_uuid=True), primary_key=True, default=uuid.uuid4)
    user_id = Column(UUID(as_uuid=True), ForeignKey("users.id", ondelete="CASCADE"), nullable=False, index=True)
    session_token = Column(Text, unique=True, nullable=False, index=True)
    expires_at = Column(TIMESTAMP(timezone=True), nullable=False)
    is_active = Column(Boolean, nullable=False, default=True)
    created_at = Column(TIMESTAMP(timezone=True), server_default=func.now())
    ended_at = Column(TIMESTAMP(timezone=True), nullable=True)

    user = relationship("User", back_populates="live_share_sessions")
    pings = relationship("LiveLocationPing", back_populates="session", cascade="all, delete")


class LiveLocationPing(Base):
    __tablename__ = "live_location_pings"

    id = Column(UUID(as_uuid=True), primary_key=True, default=uuid.uuid4)
    session_id = Column(UUID(as_uuid=True), ForeignKey("live_share_sessions.id", ondelete="CASCADE"), nullable=False, index=True)
    lat = Column(Double, nullable=False)
    lng = Column(Double, nullable=False)
    pinged_at = Column(TIMESTAMP(timezone=True), server_default=func.now())

    session = relationship("LiveShareSession", back_populates="pings")
