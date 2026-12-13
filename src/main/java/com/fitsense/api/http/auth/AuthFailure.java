package com.fitsense.api.http.auth;

/** Raised when a request cannot be authenticated. */
public class AuthFailure extends RuntimeException {

    public AuthFailure(String message) {
        super(message);
    }
}
