package com.anugerahahmadfachrurochim.backendfitsense.http;

import com.fasterxml.jackson.annotation.JsonInclude;

/** The error object inside the stable API envelope. */
@JsonInclude(JsonInclude.Include.NON_NULL)
public record ApiError(String code, String message, String field, String requestId) {}
