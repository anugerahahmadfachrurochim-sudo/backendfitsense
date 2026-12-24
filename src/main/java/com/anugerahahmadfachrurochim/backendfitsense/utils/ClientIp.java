package com.anugerahahmadfachrurochim.backendfitsense.utils;

import jakarta.servlet.http.HttpServletRequest;

/**
 * Resolves the caller IP, honouring reverse-proxy headers before falling back
 * to the socket peer address.
 */
public final class ClientIp {

    private ClientIp() {
    }

    public static String resolve(HttpServletRequest request) {
        String forwarded = request.getHeader("X-Forwarded-For");
        if (forwarded != null) {
            for (String part : forwarded.split(",")) {
                String candidate = part.trim();
                if (!candidate.isEmpty() && !"unknown".equalsIgnoreCase(candidate)) {
                    return candidate;
                }
            }
        }
        String realIp = request.getHeader("X-Real-IP");
        if (realIp != null) {
            String candidate = realIp.trim();
            if (!candidate.isEmpty() && !"unknown".equalsIgnoreCase(candidate)) {
                return candidate;
            }
        }
        String remote = request.getRemoteAddr();
        return remote == null || remote.isBlank() ? "-" : remote.trim();
    }
}
