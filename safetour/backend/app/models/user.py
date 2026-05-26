from sqlalchemy import Column, String, Text, TIMESTAMP, ForeignKey
from sqlalchemy.dialects.postgresql import UUID
from sqlalchemy.orm import relationship
from sqlalchemy.sql import func
import uuid
from app.db.base import Base


class User(Base):
    __tablename__ = "users"

    id = Column(UUID(as_uuid=True), primary_key=True, default=uuid.uuid4)
    firebase_uid = Column(Text, unique=True, nullable=False, index=True)
    full_name = Column(Text, nullable=False)
    phone_number = Column(Text, nullable=True)
    email = Column(Text, nullable=True)
    profile_photo_url = Column(Text, nullable=True)
    city = Column(Text, nullable=False, default="bangalore")
    fcm_token = Column(Text, nullable=True)
    created_at = Column(TIMESTAMP(timezone=True), server_default=func.now())
    updated_at = Column(TIMESTAMP(timezone=True), server_default=func.now(), onupdate=func.now())

    emergency_contacts = relationship("EmergencyContact", back_populates="user", cascade="all, delete")
    sos_events = relationship("SosEvent", back_populates="user", cascade="all, delete")
    live_share_sessions = relationship("LiveShareSession", back_populates="user", cascade="all, delete")


class EmergencyContact(Base):
    __tablename__ = "emergency_contacts"

    id = Column(UUID(as_uuid=True), primary_key=True, default=uuid.uuid4)
    user_id = Column(UUID(as_uuid=True), ForeignKey("users.id", ondelete="CASCADE"), nullable=False, index=True)
    name = Column(Text, nullable=False)
    phone_number = Column(Text, nullable=False)
    created_at = Column(TIMESTAMP(timezone=True), server_default=func.now())

    user = relationship("User", back_populates="emergency_contacts")
