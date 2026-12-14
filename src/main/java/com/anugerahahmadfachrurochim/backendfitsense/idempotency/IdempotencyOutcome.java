package com.anugerahahmadfachrurochim.backendfitsense.idempotency;

/** Result of looking up an idempotency key. A replay carries the stored body. */
public record IdempotencyOutcome(IdempotencyStatus status, String body) {

    public static IdempotencyOutcome fresh() {
        return new IdempotencyOutcome(IdempotencyStatus.FRESH, null);
    }

    public static IdempotencyOutcome replay(String body) {
        return new IdempotencyOutcome(IdempotencyStatus.REPLAY, body);
    }

    public static IdempotencyOutcome conflict() {
        return new IdempotencyOutcome(IdempotencyStatus.CONFLICT, null);
    }
}
