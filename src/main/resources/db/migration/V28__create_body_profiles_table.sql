CREATE TABLE IF NOT EXISTS body_profiles
(
    uid              TEXT PRIMARY KEY REFERENCES users (uid) ON DELETE CASCADE,
    gender           TEXT NOT NULL,
    birth_date       DATE NOT NULL,
    height_cm        DOUBLE PRECISION NOT NULL,
    weight_kg        DOUBLE PRECISION NOT NULL,
    waist_cm         DOUBLE PRECISION NOT NULL,
    fitness_level    TEXT NOT NULL,
    hand_dominance   TEXT NOT NULL,
    exercise_target  TEXT NOT NULL,
    created_at       TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at       TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
