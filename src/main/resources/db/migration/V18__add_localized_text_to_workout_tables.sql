-- Ported from backend/database/migrations/0001_01_01_000017_add_localized_text_to_workout_tables.rs
-- Laravel-Rust migration 18 of 20

ALTER TABLE workout_plans
    ADD COLUMN IF NOT EXISTS title_en TEXT NULL;

ALTER TABLE workout_plans
    ADD COLUMN IF NOT EXISTS description_en TEXT NULL;

ALTER TABLE workout_exercises
    ADD COLUMN IF NOT EXISTS name_en TEXT NULL;

ALTER TABLE workout_exercises
    ADD COLUMN IF NOT EXISTS instructions_en TEXT NULL;
