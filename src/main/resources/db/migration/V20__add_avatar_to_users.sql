-- Ported from backend/database/migrations/0001_01_01_000019_add_avatar_to_users.rs
-- Laravel-Rust migration 20 of 20

ALTER TABLE users
    ADD COLUMN IF NOT EXISTS avatar_url TEXT NULL;
