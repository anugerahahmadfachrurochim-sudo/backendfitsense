package com.anugerahahmadfachrurochim.backendfitsense.http;

/** The top-level {"error": ...} body returned for every failure. */
public record ApiErrorResponse(ApiError error) {

    public static ApiErrorResponse of(
            String code, String message, String field, String requestId) {
        return new ApiErrorResponse(new ApiError(code, message, field, requestId));
    }
}
