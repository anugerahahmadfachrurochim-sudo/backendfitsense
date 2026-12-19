package com.anugerahahmadfachrurochim.backendfitsense.http;

import com.anugerahahmadfachrurochim.backendfitsense.models.ApiErrorResponse;
import com.anugerahahmadfachrurochim.backendfitsense.services.MlUnavailableException;
import com.anugerahahmadfachrurochim.backendfitsense.middleware.RequestIdMiddleware;
import jakarta.servlet.http.HttpServletRequest;
import org.springframework.http.ResponseEntity;
import org.springframework.web.servlet.resource.NoResourceFoundException;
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
                        RequestIdMiddleware.requestId(request)));
    }

    @ExceptionHandler(HttpMessageNotReadableException.class)
    public ResponseEntity<ApiErrorResponse> handleUnreadable(
            HttpMessageNotReadableException exception, HttpServletRequest request) {
        return ResponseEntity.status(org.springframework.http.HttpStatus.UNPROCESSABLE_ENTITY)
                .body(ApiErrorResponse.of(
                        "VALIDATION_ERROR",
                        "Invalid JSON body.",
                        "body",
                        RequestIdMiddleware.requestId(request)));
    }

    @ExceptionHandler(NoResourceFoundException.class)
    public ResponseEntity<ApiErrorResponse> handleNotFound(
            NoResourceFoundException exception, HttpServletRequest request) {
        return ResponseEntity.status(org.springframework.http.HttpStatus.NOT_FOUND)
                .body(ApiErrorResponse.of(
                        "NOT_FOUND",
                        "The requested resource was not found.",
                        null,
                        RequestIdMiddleware.requestId(request)));
    }

    @ExceptionHandler(MlUnavailableException.class)
    public ResponseEntity<ApiErrorResponse> handleMl(
            MlUnavailableException exception, HttpServletRequest request) {
        return ResponseEntity.status(org.springframework.http.HttpStatus.SERVICE_UNAVAILABLE)
                .body(ApiErrorResponse.of(
                        "ML_UNAVAILABLE",
                        exception.getMessage(),
                        null,
                        RequestIdMiddleware.requestId(request)));
    }

    @ExceptionHandler(Exception.class)
    public ResponseEntity<ApiErrorResponse> handleUnexpected(
            Exception exception, HttpServletRequest request) {
        return ResponseEntity.internalServerError()
                .body(ApiErrorResponse.of(
                        "INTERNAL_ERROR",
                        "Database or server error: " + exception.getMessage(),
                        null,
                        RequestIdMiddleware.requestId(request)));
    }
}
