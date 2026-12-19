package com.anugerahahmadfachrurochim.backendfitsense.properties;

import java.util.List;
import org.springframework.boot.context.properties.ConfigurationProperties;

/** CORS policy consumed by CorsMiddleware. */
@ConfigurationProperties(prefix = "fitsense.cors")
public record CorsProperties(
        List<String> allowedOrigins,
        List<String> allowedMethods,
        List<String> allowedHeaders,
        long maxAge) {

    public CorsProperties {
        allowedOrigins = allowedOrigins == null || allowedOrigins.isEmpty()
                ? List.of("*")
                : List.copyOf(allowedOrigins);
        allowedMethods = allowedMethods == null || allowedMethods.isEmpty()
                ? List.of("GET", "POST", "PUT", "PATCH", "DELETE", "OPTIONS")
                : List.copyOf(allowedMethods);
        allowedHeaders = allowedHeaders == null || allowedHeaders.isEmpty()
                ? List.of(
                        "Authorization",
                        "Content-Type",
                        "Idempotency-Key",
                        "Accept-Language",
                        "x-request-id",
                        "x-dev-uid")
                : List.copyOf(allowedHeaders);
    }
}
