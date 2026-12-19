-- Ported from backend/database/migrations/0001_01_01_000008_create_idempotency_keys_table.rs
-- Laravel-Rust migration 9 of 20

CREATE TABLE IF NOT EXISTS idempotency_keys
(
    uid
    TEXT
    NOT
    NULL,
    idempotency_key
    TEXT
    NOT
    NULL,
    request_hash
    TEXT
    NOT
    NULL,
    response_body
    TEXT
    NOT
    NULL,
    created_at
    TIMESTAMPTZ
    NOT
    NULL
    DEFAULT
    NOW
(
),
    PRIMARY KEY
(
    uid,
    idempotency_key
)
    );
