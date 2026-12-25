CREATE TABLE IF NOT EXISTS activity_predictions
(
    window_id       TEXT NOT NULL,
    uid             TEXT NOT NULL REFERENCES users (uid) ON DELETE CASCADE,
    activity        TEXT NOT NULL,
    confidence      DOUBLE PRECISION NOT NULL,
    is_unknown      BOOLEAN NOT NULL DEFAULT FALSE,
    source          TEXT NOT NULL,
    model_version   TEXT NOT NULL,
    feature_version TEXT NOT NULL,
    created_at      TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    PRIMARY KEY (uid, window_id)
);

CREATE INDEX IF NOT EXISTS idx_activity_predictions_uid_created
    ON activity_predictions (uid, created_at DESC);
