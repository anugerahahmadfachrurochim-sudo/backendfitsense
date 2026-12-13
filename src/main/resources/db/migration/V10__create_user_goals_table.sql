-- Ported from backend/database/migrations/0001_01_01_000009_create_user_goals_table.rs
-- Laravel-Rust migration 10 of 20

CREATE TABLE IF NOT EXISTS user_goals (
            uid TEXT PRIMARY KEY REFERENCES users(uid) ON DELETE CASCADE,
            daily_calorie_target INTEGER NOT NULL DEFAULT 2000,
            daily_active_minutes INTEGER NOT NULL DEFAULT 30,
            daily_step_target INTEGER NOT NULL DEFAULT 8000,
            weekly_workout_target INTEGER NOT NULL DEFAULT 3,
            target_weight_kg DOUBLE PRECISION NULL,
            updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
        );
