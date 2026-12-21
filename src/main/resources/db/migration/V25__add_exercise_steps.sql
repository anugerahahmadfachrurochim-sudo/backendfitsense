-- Numbered how-to steps for every exercise, kept in both UI languages.
ALTER TABLE workout_exercises
    ADD COLUMN IF NOT EXISTS steps TEXT,
    ADD COLUMN IF NOT EXISTS steps_en TEXT;
