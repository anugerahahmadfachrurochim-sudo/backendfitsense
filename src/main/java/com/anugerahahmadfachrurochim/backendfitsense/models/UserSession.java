package com.anugerahahmadfachrurochim.backendfitsense.models;

/**
 * One device session of a signed-in user.
 */
public record UserSession(
        String id,
        String deviceName,
        String platform,
        String ipAddress,
        String createdAt,
        String lastSeenAt,
        String revokedAt) {
}
