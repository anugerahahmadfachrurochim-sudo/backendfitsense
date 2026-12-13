-- Ported from backend/database/migrations/0001_01_01_000010_create_nutrition_entries_table.rs
-- Laravel-Rust migration 11 of 20

CREATE TABLE IF NOT EXISTS nutrition_entries (
            id TEXT PRIMARY KEY,
            uid TEXT NOT NULL REFERENCES users(uid) ON DELETE CASCADE,
            meal_type TEXT NOT NULL DEFAULT 'snack',
            name TEXT NOT NULL,
            calories DOUBLE PRECISION NOT NULL DEFAULT 0,
            protein_g DOUBLE PRECISION NOT NULL DEFAULT 0,
            carbs_g DOUBLE PRECISION NOT NULL DEFAULT 0,
            fat_g DOUBLE PRECISION NOT NULL DEFAULT 0,
            serving_size TEXT NULL,
            consumed_at TIMESTAMPTZ NOT NULL,
            source TEXT NOT NULL DEFAULT 'manual',
            created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
        );

CREATE INDEX IF NOT EXISTS idx_nutrition_uid_consumed ON nutrition_entries(uid, consumed_at DESC);
