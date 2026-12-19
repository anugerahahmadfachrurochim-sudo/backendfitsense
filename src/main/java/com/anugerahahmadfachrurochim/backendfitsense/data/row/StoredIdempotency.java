package com.anugerahahmadfachrurochim.backendfitsense.data.row;

/**
 * A previously stored request hash and response body.
 */
public record StoredIdempotency(String requestHash, String responseBody) {
}
