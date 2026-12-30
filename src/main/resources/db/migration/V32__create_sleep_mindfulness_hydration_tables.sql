-- Sleep Cycle, Calm (mindfulness/breathing), and MyFitnessPal hydration tables.

CREATE TABLE IF NOT EXISTS sleep_sessions (
    id TEXT PRIMARY KEY,
    uid TEXT NOT NULL REFERENCES users(uid) ON DELETE CASCADE,
    bedtime TIMESTAMPTZ NOT NULL,
    wake_time TIMESTAMPTZ NOT NULL,
    duration_minutes INTEGER NOT NULL CHECK (duration_minutes > 0 AND duration_minutes <= 1440),
    quality_score INTEGER NOT NULL CHECK (quality_score >= 0 AND quality_score <= 100),
    smart_wake_window_minutes INTEGER NOT NULL DEFAULT 30 CHECK (smart_wake_window_minutes >= 0 AND smart_wake_window_minutes <= 90),
    awakenings INTEGER NOT NULL DEFAULT 0 CHECK (awakenings >= 0 AND awakenings <= 100),
    deep_minutes INTEGER NULL CHECK (deep_minutes IS NULL OR (deep_minutes >= 0 AND deep_minutes <= 1440)),
    rem_minutes INTEGER NULL CHECK (rem_minutes IS NULL OR (rem_minutes >= 0 AND rem_minutes <= 1440)),
    light_minutes INTEGER NULL CHECK (light_minutes IS NULL OR (light_minutes >= 0 AND light_minutes <= 1440)),
    note TEXT NULL,
    source TEXT NOT NULL DEFAULT 'manual',
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE INDEX IF NOT EXISTS idx_sleep_sessions_uid_wake
    ON sleep_sessions(uid, wake_time DESC);

CREATE TABLE IF NOT EXISTS mindfulness_sessions (
    id TEXT PRIMARY KEY,
    uid TEXT NOT NULL REFERENCES users(uid) ON DELETE CASCADE,
    kind TEXT NOT NULL DEFAULT 'breathing_box',
    title TEXT NOT NULL,
    duration_seconds INTEGER NOT NULL CHECK (duration_seconds > 0 AND duration_seconds <= 7200),
    cycles INTEGER NOT NULL DEFAULT 0 CHECK (cycles >= 0 AND cycles <= 500),
    stress_before INTEGER NULL CHECK (stress_before IS NULL OR (stress_before >= 1 AND stress_before <= 10)),
    stress_after INTEGER NULL CHECK (stress_after IS NULL OR (stress_after >= 1 AND stress_after <= 10)),
    mood TEXT NULL,
    note TEXT NULL,
    source TEXT NOT NULL DEFAULT 'manual',
    started_at TIMESTAMPTZ NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE INDEX IF NOT EXISTS idx_mindfulness_sessions_uid_started
    ON mindfulness_sessions(uid, started_at DESC);

CREATE TABLE IF NOT EXISTS hydration_entries (
    id TEXT PRIMARY KEY,
    uid TEXT NOT NULL REFERENCES users(uid) ON DELETE CASCADE,
    amount_ml INTEGER NOT NULL CHECK (amount_ml > 0 AND amount_ml <= 5000),
    consumed_at TIMESTAMPTZ NOT NULL,
    source TEXT NOT NULL DEFAULT 'manual',
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE INDEX IF NOT EXISTS idx_hydration_entries_uid_consumed
    ON hydration_entries(uid, consumed_at DESC);
