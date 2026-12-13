package com.fitsense.api.http;

import jakarta.servlet.http.HttpServletRequest;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.ExceptionHandler;
import org.springframework.web.bind.annotation.RestControllerAdvice;
import org.springframework.http.converter.HttpMessageNotReadableException;

/**
 * Mirrors the stable error envelope the Flutter client parses:
 * {"error":{"code","message","field?","requestId?"}}.
 */
@RestControllerAdvice
public class ApiErrors {

    @ExceptionHandler(ApiException.class)
    public ResponseEntity<ApiErrorResponse> handleApi(
            ApiException exception, HttpServletRequest request) {
        return ResponseEntity.status(exception.status())
                .body(ApiErrorResponse.of(
                        exception.code(),
                        exception.getMessage(),
                        exception.field(),
                        RequestIdFilter.requestId(request)));
    }

    @ExceptionHandler(HttpMessageNotReadableException.class)
    public ResponseEntity<ApiErrorResponse> handleUnreadable(
            HttpMessageNotReadableException exception, HttpServletRequest request) {
        return ResponseEntity.unprocessableEntity()
                .body(ApiErrorResponse.of(
                        "VALIDATION_ERROR",
                        "Invalid JSON body.",
                        "body",
                        RequestIdFilter.requestId(request)));
    }

    @ExceptionHandler(Exception.class)
    public ResponseEntity<ApiErrorResponse> handleUnexpected(
            Exception exception, HttpServletRequest request) {
        return ResponseEntity.internalServerError()
                .body(ApiErrorResponse.of(
                        "INTERNAL_ERROR",
                        "Database or server error: " + exception.getMessage(),
                        null,
                        RequestIdFilter.requestId(request)));
    }
}
