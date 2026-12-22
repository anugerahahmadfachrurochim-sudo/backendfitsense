-- Active app sessions per user, so the security pages can show real devices.
CREATE TABLE IF NOT EXISTS user_sessions
(
    id           TEXT PRIMARY KEY,
    uid          TEXT        NOT NULL,
    device_name  TEXT        NOT NULL DEFAULT '',
    platform     TEXT        NOT NULL DEFAULT '',
    ip_address   TEXT        NULL,
    created_at   TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    last_seen_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    revoked_at   TIMESTAMPTZ NULL
);

CREATE INDEX IF NOT EXISTS idx_user_sessions_uid_seen
    ON user_sessions(uid, last_seen_at DESC);
