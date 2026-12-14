package com.anugerahahmadfachrurochim.backendfitsense.idempotency;

public enum IdempotencyStatus {
    FRESH,
    REPLAY,
    CONFLICT
}
