-- Ported from backend/database/migrations/0001_01_01_000007_create_insights_table.rs
-- Laravel-Rust migration 8 of 20

CREATE TABLE IF NOT EXISTS insights (
            id TEXT PRIMARY KEY,
            uid TEXT NOT NULL REFERENCES users(uid) ON DELETE CASCADE,
            category TEXT NOT NULL,
            priority TEXT NOT NULL,
            title TEXT NOT NULL,
            summary TEXT NOT NULL,
            evidence JSONB NOT NULL DEFAULT '[]'::jsonb,
            recommended_actions JSONB NOT NULL DEFAULT '[]'::jsonb,
            disclaimer TEXT NOT NULL DEFAULT '',
            model_version TEXT NOT NULL DEFAULT 'rules-v1',
            generated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
            created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
        );

CREATE INDEX IF NOT EXISTS idx_insights_uid_generated ON insights(uid, generated_at DESC);
