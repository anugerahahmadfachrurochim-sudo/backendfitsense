package com.anugerahahmadfachrurochim.backendfitsense.middleware;

import com.anugerahahmadfachrurochim.backendfitsense.models.WearLinkModels.TokenIdentity;
import com.anugerahahmadfachrurochim.backendfitsense.properties.FirebaseProperties;
import com.anugerahahmadfachrurochim.backendfitsense.services.WearLinkService;

import com.anugerahahmadfachrurochim.backendfitsense.models.ApiErrorResponse;
import com.anugerahahmadfachrurochim.backendfitsense.models.AuthContext;
import com.anugerahahmadfachrurochim.backendfitsense.http.auth.AuthFailure;
import com.anugerahahmadfachrurochim.backendfitsense.localization.Messages;
import jakarta.servlet.FilterChain;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.util.List;

import org.springframework.core.annotation.Order;
import org.springframework.http.HttpStatus;
import org.springframework.security.oauth2.jwt.Jwt;
import org.springframework.security.oauth2.jwt.JwtDecoder;
import org.springframework.security.oauth2.jwt.JwtException;
import org.springframework.stereotype.Component;
import org.springframework.web.filter.OncePerRequestFilter;
import tools.jackson.databind.ObjectMapper;

/**
 * Verifies Firebase ID tokens and exposes the caller as AuthContext.
 */
@Component
@Order(20)
public class FirebaseAuthMiddleware extends OncePerRequestFilter {

    private static final List<String> PUBLIC_PREFIXES =
            List.of("/health", "/version", "/api/content/");
    private static final List<String> PUBLIC_PATHS =
            List.of("/", "/index.html", "/favicon.svg", "/manifest.webmanifest", "/robots.txt",
                    "/css/app.css", "/js/app.js");

    private final FirebaseProperties properties;
    private final JwtDecoder jwtDecoder;
    private final WearLinkService wearLinkService;
    private final Messages messages;
    private final ObjectMapper objectMapper;

    public FirebaseAuthMiddleware(
            FirebaseProperties properties,
            JwtDecoder jwtDecoder,
            WearLinkService wearLinkService,
            Messages messages,
            ObjectMapper objectMapper) {
        this.properties = properties;
        this.jwtDecoder = jwtDecoder;
        this.wearLinkService = wearLinkService;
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
                            RequestIdMiddleware.requestId(request)));
        }
    }

    private boolean isPublic(HttpServletRequest request) {
        String path = request.getRequestURI();
        if ("POST".equalsIgnoreCase(request.getMethod())
                && "/api/wear/link/exchange".equals(path)) {
            return true;
        }
        return PUBLIC_PATHS.contains(path)
                || PUBLIC_PREFIXES.stream().anyMatch(path::startsWith);
    }

    private AuthContext authenticate(HttpServletRequest request) {
        String header = request.getHeader("Authorization");
        if (header != null && header.startsWith("Bearer ")) {
            String token = header.substring("Bearer ".length()).trim();
            if (WearLinkService.isWearToken(token)) {
                TokenIdentity identity = wearLinkService.authenticateDeviceToken(token)
                        .orElseThrow(() -> new AuthFailure(messages.get("auth_invalid_token", request)));
                return new AuthContext(identity.uid(), identity.email(), true);
            }
        }

        if (properties.authSkipVerification()) {
            String uid = request.getHeader("x-dev-uid");
            if (uid == null || uid.isBlank()) {
                uid = properties.authDevUid();
            }
            return new AuthContext(uid, uid + "@example.com", true);
        }

        if (header == null || !header.startsWith("Bearer ")) {
            throw new AuthFailure(messages.get("auth_missing_token", request));
        }
        try {
            Jwt jwt = jwtDecoder.decode(header.substring("Bearer ".length()).trim());
            Object email = jwt.getClaims().get("email");
            Object verified = jwt.getClaims().get("email_verified");
            return new AuthContext(
                    jwt.getSubject(),
                    email == null ? null : email.toString(),
                    verified instanceof Boolean value ? value : false);
        } catch (JwtException exception) {
            throw new AuthFailure(messages.get("auth_invalid_token", request));
        }
    }
}
