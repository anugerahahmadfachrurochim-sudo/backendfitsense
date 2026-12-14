-- Ported from backend/database/migrations/0001_01_01_000012_create_integrations_table.rs
-- Laravel-Rust migration 13 of 20

CREATE TABLE IF NOT EXISTS integrations (
            id TEXT PRIMARY KEY,
            uid TEXT NOT NULL REFERENCES users(uid) ON DELETE CASCADE,
            provider TEXT NOT NULL,
            external_user_id TEXT NULL,
            access_token TEXT NOT NULL,
            refresh_token TEXT NULL,
            expires_at TIMESTAMPTZ NULL,
            scope TEXT NULL,
            connected_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
            last_synced_at TIMESTAMPTZ NULL,
            UNIQUE (uid, provider)
        );
