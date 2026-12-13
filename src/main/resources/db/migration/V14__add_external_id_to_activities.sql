-- Ported from backend/database/migrations/0001_01_01_000013_add_external_id_to_activities.rs
-- Laravel-Rust migration 14 of 20

ALTER TABLE activities ADD COLUMN IF NOT EXISTS external_id TEXT NULL;

CREATE UNIQUE INDEX IF NOT EXISTS idx_activities_uid_external
         ON activities(uid, external_id) WHERE external_id IS NOT NULL;
