-- Snapshot every goals change so the app can show a real target history
-- instead of only the current values.

CREATE TABLE IF NOT EXISTS user_goals_history
(
    id                   BIGSERIAL PRIMARY KEY,
    uid                  TEXT    NOT NULL REFERENCES users (uid) ON DELETE CASCADE,
    daily_calorie_target INTEGER NOT NULL,
    daily_active_minutes INTEGER NOT NULL,
    daily_step_target    INTEGER NOT NULL,
    weekly_workout_target INTEGER NOT NULL,
    target_weight_kg     DOUBLE PRECISION,
    recorded_at          TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE INDEX IF NOT EXISTS idx_user_goals_history_uid_recorded
    ON user_goals_history (uid, recorded_at DESC);

-- Keep the goals that already exist as the first snapshot.
INSERT INTO user_goals_history (
    uid, daily_calorie_target, daily_active_minutes, daily_step_target,
    weekly_workout_target, target_weight_kg)
SELECT uid, daily_calorie_target, daily_active_minutes, daily_step_target,
       weekly_workout_target, target_weight_kg
FROM user_goals;
