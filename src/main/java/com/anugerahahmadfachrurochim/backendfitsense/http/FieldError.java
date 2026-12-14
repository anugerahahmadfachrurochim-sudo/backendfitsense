package com.anugerahahmadfachrurochim.backendfitsense.http;

/** A validation failure tied to a request field and a message key. */
public record FieldError(String field, String key) {}
