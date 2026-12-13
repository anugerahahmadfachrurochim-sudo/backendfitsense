package com.fitsense.api.idempotency;

public enum IdempotencyStatus {
    FRESH,
    REPLAY,
    CONFLICT
}
