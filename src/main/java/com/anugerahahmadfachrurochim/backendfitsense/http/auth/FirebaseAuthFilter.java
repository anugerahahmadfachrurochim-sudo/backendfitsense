package com.anugerahahmadfachrurochim.backendfitsense.http.auth;

import com.anugerahahmadfachrurochim.backendfitsense.config.FirebaseAuthProvider;
import com.anugerahahmadfachrurochim.backendfitsense.http.ApiErrorResponse;
import com.anugerahahmadfachrurochim.backendfitsense.http.AuthContext;
import com.anugerahahmadfachrurochim.backendfitsense.http.RequestIdFilter;
import com.anugerahahmadfachrurochim.backendfitsense.localization.Messages;
import com.google.firebase.auth.FirebaseAuth;
import com.google.firebase.auth.FirebaseToken;
import jakarta.servlet.FilterChain;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;
import org.springframework.core.annotation.Order;
import org.springframework.http.HttpStatus;
import org.springframework.stereotype.Component;
import org.springframework.web.filter.OncePerRequestFilter;
import tools.jackson.databind.ObjectMapper;

/** Verifies Firebase ID tokens and exposes the caller as AuthContext. */
@Component
@Order(20)
public class FirebaseAuthFilter extends OncePerRequestFilter {

    private static final List<String> PUBLIC_PREFIXES =
            List.of("/health", "/version", "/api/v1/content/");
    private static final List<String> PUBLIC_PATHS =
            List.of("/", "/index.html", "/favicon.ico", "/welcome");

    private final FirebaseAuthProvider authProvider;
    private final Messages messages;
    private final ObjectMapper objectMapper;

    public FirebaseAuthFilter(
            FirebaseAuthProvider authProvider, Messages messages, ObjectMapper objectMapper) {
        this.authProvider = authProvider;
        this.messages = messages;
        this.objectMapper = objectMapper;
    }

    @Override
    protected void doFilterInternal(
            HttpServletRequest request, HttpServletResponse response, FilterChain chain)
            throws ServletException, IOException {
        if ("OPTIONS".equalsIgnoreCase(request.getMethod()) || isPublic(request)) {
            chain.doFilter(request, response);
            return;
        }

        try {
            AuthContext context = authenticate(request);
            request.setAttribute(AuthContext.ATTRIBUTE, context);
            chain.doFilter(request, response);
        } catch (AuthFailure failure) {
            response.setStatus(HttpStatus.UNAUTHORIZED.value());
            response.setContentType("application/json");
            objectMapper.writeValue(
                    response.getOutputStream(),
                    ApiErrorResponse.of(
                            "UNAUTHENTICATED",
                            failure.getMessage(),
                            null,
                            RequestIdFilter.requestId(request)));
        }
    }

    private boolean isPublic(HttpServletRequest request) {
        String path = request.getRequestURI();
        return PUBLIC_PATHS.contains(path)
                || PUBLIC_PREFIXES.stream().anyMatch(path::startsWith);
    }

    private AuthContext authenticate(HttpServletRequest request) {
        if (authProvider.skipVerification()) {
            String uid = request.getHeader("x-dev-uid");
            if (uid == null || uid.isBlank()) {
                uid = authProvider.developmentUid();
            }
            return new AuthContext(uid, uid + "@example.com", true);
        }

        String header = request.getHeader("Authorization");
        if (header == null || !header.startsWith("Bearer ")) {
            throw new AuthFailure(messages.get("auth_missing_token", request));
        }
        String token = header.substring("Bearer ".length()).trim();
        try {
            FirebaseAuth auth = authProvider.get();
            FirebaseToken decoded = auth.verifyIdToken(token);
            Object email = decoded.getClaims().get("email");
            Object verified = decoded.getClaims().get("email_verified");
            return new AuthContext(
                    decoded.getUid(),
                    email == null ? null : email.toString(),
                    verified instanceof Boolean value ? value : false);
        } catch (Exception exception) {
            throw new AuthFailure(messages.get("auth_invalid_token", request));
        }
    }
}
