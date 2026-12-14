package com.anugerahahmadfachrurochim.backendfitsense.ml;

/** Raised when the Python ML intelligence service cannot be reached. */
public class MlUnavailableException extends RuntimeException {

    public MlUnavailableException(String message, Throwable cause) {
        super(message, cause);
    }
}
