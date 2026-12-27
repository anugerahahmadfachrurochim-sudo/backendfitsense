CREATE TABLE IF NOT EXISTS goal_step_progress
(
    uid           TEXT NOT NULL REFERENCES users (uid) ON DELETE CASCADE,
    goal          TEXT NOT NULL,
    step_id       TEXT NOT NULL,
    completed     BOOLEAN NOT NULL DEFAULT FALSE,
    completed_at  TIMESTAMPTZ,
    updated_at    TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    PRIMARY KEY (uid, goal, step_id)
);

CREATE INDEX IF NOT EXISTS idx_goal_step_progress_uid_goal
    ON goal_step_progress (uid, goal);
