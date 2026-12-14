-- Ported from backend/database/migrations/0001_01_01_000014_create_symptom_reports_table.rs
-- Laravel-Rust migration 15 of 20

CREATE TABLE IF NOT EXISTS symptom_reports (
            id TEXT PRIMARY KEY,
            uid TEXT NOT NULL REFERENCES users(uid) ON DELETE CASCADE,
            symptom_ids JSONB NOT NULL DEFAULT '[]'::jsonb,
            severity TEXT NOT NULL DEFAULT 'mild',
            duration_days INTEGER NOT NULL DEFAULT 0,
            urgency TEXT NOT NULL,
            assessment JSONB NOT NULL,
            created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
        );

CREATE INDEX IF NOT EXISTS idx_symptom_reports_uid_created ON symptom_reports(uid, created_at DESC);
