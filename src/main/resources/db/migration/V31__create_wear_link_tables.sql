-- Short-lived pairing codes and revocable device tokens for linking a Wear OS
-- watch to the phone's verified Google/Firebase account without storing raw
-- codes or tokens in the database.
CREATE TABLE IF NOT EXISTS wear_link_codes
(
    code_hash    TEXT PRIMARY KEY,
    uid          TEXT        NOT NULL,
    email        TEXT        NULL,
    display_name TEXT        NOT NULL DEFAULT '',
    expires_at   TIMESTAMPTZ NOT NULL,
    used_at      TIMESTAMPTZ NULL,
    created_at   TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE INDEX IF NOT EXISTS idx_wear_link_codes_uid
    ON wear_link_codes(uid, created_at DESC);

CREATE TABLE IF NOT EXISTS wear_devices
(
    id           TEXT PRIMARY KEY,
    uid          TEXT        NOT NULL,
    email        TEXT        NULL,
    display_name TEXT        NOT NULL DEFAULT '',
    device_name  TEXT        NOT NULL DEFAULT 'Wear OS',
    token_hash   TEXT        NOT NULL UNIQUE,
    created_at   TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    last_seen_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    revoked_at   TIMESTAMPTZ NULL
);

CREATE INDEX IF NOT EXISTS idx_wear_devices_uid_active
    ON wear_devices(uid, last_seen_at DESC)
    WHERE revoked_at IS NULL;
