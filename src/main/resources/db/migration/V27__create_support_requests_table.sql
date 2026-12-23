-- Support messages submitted from the app, kept for backend follow-up.
CREATE TABLE IF NOT EXISTS support_requests
(
    id          TEXT PRIMARY KEY,
    uid         TEXT        NOT NULL,
    category    TEXT        NOT NULL DEFAULT 'general',
    subject     TEXT        NOT NULL,
    message     TEXT        NOT NULL,
    platform    TEXT        NOT NULL DEFAULT '',
    app_version TEXT        NOT NULL DEFAULT '',
    locale      TEXT        NOT NULL DEFAULT 'id',
    status      TEXT        NOT NULL DEFAULT 'open',
    created_at  TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE INDEX IF NOT EXISTS idx_support_requests_uid_created
    ON support_requests(uid, created_at DESC);
