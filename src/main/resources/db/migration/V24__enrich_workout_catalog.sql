-- Rich workout catalog metadata: what a real workout, gym, or fitness app
-- shows for every plan and exercise. All text columns keep an English twin
-- so the API can answer in the reader's language.

ALTER TABLE workout_plans
    ADD COLUMN IF NOT EXISTS category TEXT NOT NULL DEFAULT 'general',
    ADD COLUMN IF NOT EXISTS focus TEXT,
    ADD COLUMN IF NOT EXISTS focus_en TEXT;

ALTER TABLE workout_exercises
    ADD COLUMN IF NOT EXISTS category TEXT NOT NULL DEFAULT 'strength',
    ADD COLUMN IF NOT EXISTS primary_muscles TEXT,
    ADD COLUMN IF NOT EXISTS primary_muscles_en TEXT,
    ADD COLUMN IF NOT EXISTS equipment TEXT,
    ADD COLUMN IF NOT EXISTS equipment_en TEXT,
    ADD COLUMN IF NOT EXISTS difficulty TEXT NOT NULL DEFAULT 'beginner',
    ADD COLUMN IF NOT EXISTS tips TEXT,
    ADD COLUMN IF NOT EXISTS tips_en TEXT,
    ADD COLUMN IF NOT EXISTS met_value DOUBLE PRECISION;

CREATE INDEX IF NOT EXISTS idx_workout_plans_category ON workout_plans(category);
