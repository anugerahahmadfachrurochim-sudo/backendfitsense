package com.fitsense.api.idempotency;

/** A previously stored request hash and response body. */
public record StoredIdempotency(String requestHash, String responseBody) {}
