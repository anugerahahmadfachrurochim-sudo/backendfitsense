-- Ported from backend/database/migrations/0001_01_01_000018_add_locale_to_insights.rs
-- Laravel-Rust migration 19 of 20

ALTER TABLE insights ADD COLUMN IF NOT EXISTS locale TEXT NOT NULL DEFAULT 'id';

CREATE INDEX IF NOT EXISTS idx_insights_uid_locale_generated
         ON insights(uid, locale, generated_at DESC);
