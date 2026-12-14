-- Ported from backend/database/migrations/0001_01_01_000005_create_activities_table.rs
-- Laravel-Rust migration 6 of 20

CREATE TABLE IF NOT EXISTS activities (
            id TEXT PRIMARY KEY,
            uid TEXT NOT NULL REFERENCES users(uid) ON DELETE CASCADE,
            kind TEXT NOT NULL,
            title TEXT NOT NULL,
            started_at TIMESTAMPTZ NOT NULL,
            duration_minutes INTEGER NOT NULL,
            calories DOUBLE PRECISION NOT NULL DEFAULT 0,
            average_heart_rate INTEGER NULL,
            source TEXT NOT NULL DEFAULT 'manual',
            created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
        );

CREATE INDEX IF NOT EXISTS idx_activities_uid_started ON activities(uid, started_at DESC);
