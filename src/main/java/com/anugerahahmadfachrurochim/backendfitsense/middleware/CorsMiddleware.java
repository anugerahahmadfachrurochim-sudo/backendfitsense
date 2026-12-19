package com.anugerahahmadfachrurochim.backendfitsense.middleware;

import com.anugerahahmadfachrurochim.backendfitsense.properties.CorsProperties;
import jakarta.servlet.FilterChain;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import org.springframework.core.annotation.Order;
import org.springframework.stereotype.Component;
import org.springframework.web.filter.OncePerRequestFilter;

/** Adds CORS headers for the Flutter clients and answers preflight requests. */
@Component
@Order(5)
public class CorsMiddleware extends OncePerRequestFilter {

    private final CorsProperties properties;

    public CorsMiddleware(CorsProperties properties) {
        this.properties = properties;
    }

    @Override
    protected void doFilterInternal(
            HttpServletRequest request, HttpServletResponse response, FilterChain chain)
            throws ServletException, IOException {
        String origin = request.getHeader("Origin");
        String allowedOrigin = null;
        if (properties.allowedOrigins().contains("*")) {
            allowedOrigin = origin == null ? "*" : origin;
        } else if (origin != null && properties.allowedOrigins().contains(origin)) {
            allowedOrigin = origin;
        }
        if (allowedOrigin != null) {
            response.setHeader("Access-Control-Allow-Origin", allowedOrigin);
            response.setHeader("Vary", "Origin");
        }
        response.setHeader(
                "Access-Control-Allow-Methods", String.join(",", properties.allowedMethods()));
        response.setHeader(
                "Access-Control-Allow-Headers", String.join(",", properties.allowedHeaders()));
        response.setHeader("Access-Control-Max-Age", Long.toString(properties.maxAge()));
        if ("OPTIONS".equalsIgnoreCase(request.getMethod())) {
            response.setStatus(HttpServletResponse.SC_NO_CONTENT);
            return;
        }
        chain.doFilter(request, response);
    }
}
