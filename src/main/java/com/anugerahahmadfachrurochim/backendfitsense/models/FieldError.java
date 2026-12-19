package com.anugerahahmadfachrurochim.backendfitsense.models;

/**
 * A validation failure tied to a request field and a message key.
 */
public record FieldError(String field, String key) {
}
