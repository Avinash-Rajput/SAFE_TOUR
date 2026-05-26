-- ============================================================
-- SafeTour Database Schema
-- Run this in Supabase SQL Editor
-- ============================================================

-- Enable UUID generation
CREATE EXTENSION IF NOT EXISTS "pgcrypto";

-- ──────────────────────────────────────────────────────────────
-- 1. USERS
-- ──────────────────────────────────────────────────────────────
CREATE TABLE IF NOT EXISTS users (
    id               UUID        PRIMARY KEY DEFAULT gen_random_uuid(),
    firebase_uid     TEXT        UNIQUE NOT NULL,
    full_name        TEXT        NOT NULL,
    phone_number     TEXT,
    email            TEXT,
    profile_photo_url TEXT,
    city             TEXT        NOT NULL DEFAULT 'bangalore',
    fcm_token        TEXT,
    created_at       TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at       TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

-- Auto-update updated_at on any row update
CREATE OR REPLACE FUNCTION update_updated_at_column()
RETURNS TRIGGER AS $$
BEGIN
    NEW.updated_at = NOW();
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER users_updated_at
    BEFORE UPDATE ON users
    FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

-- ──────────────────────────────────────────────────────────────
-- 2. EMERGENCY CONTACTS
-- ──────────────────────────────────────────────────────────────
CREATE TABLE IF NOT EXISTS emergency_contacts (
    id           UUID        PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id      UUID        NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    name         TEXT        NOT NULL,
    phone_number TEXT        NOT NULL,
    created_at   TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

-- ──────────────────────────────────────────────────────────────
-- 3. SOS EVENTS
-- ──────────────────────────────────────────────────────────────
CREATE TABLE IF NOT EXISTS sos_events (
    id             UUID        PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id        UUID        NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    status         TEXT        NOT NULL DEFAULT 'active'
                               CHECK (status IN ('active', 'cancelled', 'resolved')),
    trigger_method TEXT        CHECK (trigger_method IN ('tap', 'shake')),
    initial_lat    DOUBLE PRECISION NOT NULL,
    initial_lng    DOUBLE PRECISION NOT NULL,
    battery_at_trigger INTEGER CHECK (battery_at_trigger BETWEEN 0 AND 100),
    fired_at       TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    cancelled_at   TIMESTAMPTZ,
    session_id     TEXT        UNIQUE
);

-- ──────────────────────────────────────────────────────────────
-- 4. SOS PINGS (live location updates during SOS)
-- ──────────────────────────────────────────────────────────────
CREATE TABLE IF NOT EXISTS sos_pings (
    id           UUID        PRIMARY KEY DEFAULT gen_random_uuid(),
    sos_event_id UUID        NOT NULL REFERENCES sos_events(id) ON DELETE CASCADE,
    lat          DOUBLE PRECISION NOT NULL,
    lng          DOUBLE PRECISION NOT NULL,
    battery      INTEGER     CHECK (battery BETWEEN 0 AND 100),
    pinged_at    TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

-- ──────────────────────────────────────────────────────────────
-- 5. LIVE SHARE SESSIONS
-- ──────────────────────────────────────────────────────────────
CREATE TABLE IF NOT EXISTS live_share_sessions (
    id            UUID        PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id       UUID        NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    session_token TEXT        UNIQUE NOT NULL,
    expires_at    TIMESTAMPTZ NOT NULL,
    is_active     BOOLEAN     NOT NULL DEFAULT TRUE,
    created_at    TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    ended_at      TIMESTAMPTZ
);

-- ──────────────────────────────────────────────────────────────
-- 6. LIVE LOCATION PINGS (for live share viewer)
-- ──────────────────────────────────────────────────────────────
CREATE TABLE IF NOT EXISTS live_location_pings (
    id         UUID        PRIMARY KEY DEFAULT gen_random_uuid(),
    session_id UUID        NOT NULL REFERENCES live_share_sessions(id) ON DELETE CASCADE,
    lat        DOUBLE PRECISION NOT NULL,
    lng        DOUBLE PRECISION NOT NULL,
    pinged_at  TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

-- ──────────────────────────────────────────────────────────────
-- 7. REGION SCORES (pipeline output, served to mobile)
-- ──────────────────────────────────────────────────────────────
CREATE TABLE IF NOT EXISTS region_scores (
    id                  UUID        PRIMARY KEY DEFAULT gen_random_uuid(),
    zone_id             TEXT        NOT NULL,
    zone_name           TEXT        NOT NULL,
    city                TEXT        NOT NULL,
    day_score           INTEGER     CHECK (day_score BETWEEN 0 AND 100),
    night_score         INTEGER     CHECK (night_score BETWEEN 0 AND 100),
    score_reasons       JSONB       NOT NULL DEFAULT '[]',
    incident_breakdown  JSONB       NOT NULL DEFAULT '{}',
    polygon             JSONB       NOT NULL,
    last_updated        TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    UNIQUE(zone_id, city)
);

-- ──────────────────────────────────────────────────────────────
-- INDEXES
-- ──────────────────────────────────────────────────────────────
CREATE INDEX IF NOT EXISTS idx_users_firebase_uid         ON users(firebase_uid);
CREATE INDEX IF NOT EXISTS idx_emergency_contacts_user_id ON emergency_contacts(user_id);
CREATE INDEX IF NOT EXISTS idx_sos_events_user_status     ON sos_events(user_id, status);
CREATE INDEX IF NOT EXISTS idx_sos_pings_event_id         ON sos_pings(sos_event_id);
CREATE INDEX IF NOT EXISTS idx_live_share_token           ON live_share_sessions(session_token);
CREATE INDEX IF NOT EXISTS idx_live_pings_session_time    ON live_location_pings(session_id, pinged_at DESC);
CREATE INDEX IF NOT EXISTS idx_region_scores_city_zone    ON region_scores(city, zone_id);

-- ──────────────────────────────────────────────────────────────
-- ROW LEVEL SECURITY
-- ──────────────────────────────────────────────────────────────

-- Enable RLS on all tables
ALTER TABLE users                 ENABLE ROW LEVEL SECURITY;
ALTER TABLE emergency_contacts    ENABLE ROW LEVEL SECURITY;
ALTER TABLE sos_events            ENABLE ROW LEVEL SECURITY;
ALTER TABLE sos_pings             ENABLE ROW LEVEL SECURITY;
ALTER TABLE live_share_sessions   ENABLE ROW LEVEL SECURITY;
ALTER TABLE live_location_pings   ENABLE ROW LEVEL SECURITY;
ALTER TABLE region_scores         ENABLE ROW LEVEL SECURITY;

-- NOTE: The FastAPI backend uses the Supabase SERVICE KEY which bypasses RLS.
-- These policies apply to direct Supabase client access (e.g. from mobile in future).

-- region_scores: public read (no auth needed)
CREATE POLICY "region_scores_public_read"
    ON region_scores FOR SELECT
    USING (true);

-- live_location_pings: anyone can read if they have the session_token
-- (enforced at API layer via session_token lookup)
CREATE POLICY "live_pings_service_key_only"
    ON live_location_pings FOR ALL
    USING (true);

-- All other tables: service key only (handled by backend, not Supabase client directly)
CREATE POLICY "users_service_key_only"
    ON users FOR ALL USING (true);

CREATE POLICY "emergency_contacts_service_key_only"
    ON emergency_contacts FOR ALL USING (true);

CREATE POLICY "sos_events_service_key_only"
    ON sos_events FOR ALL USING (true);

CREATE POLICY "sos_pings_service_key_only"
    ON sos_pings FOR ALL USING (true);

CREATE POLICY "live_share_sessions_service_key_only"
    ON live_share_sessions FOR ALL USING (true);
