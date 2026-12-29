package com.anugerahahmadfachrurochim.backendfitsense.models;

public final class WearLinkModels {

    private WearLinkModels() {}

    public record PairingCodeResponse(String code, String expiresAt) {}

    public record PairingCodeRecord(
            String uid, String email, String displayName, String expiresAt) {}

    public record LinkedDevice(
            String id,
            String deviceName,
            String email,
            String displayName,
            String createdAt,
            String lastSeenAt,
            String revokedAt) {}

    public record ExchangeResponse(
            String deviceId,
            String deviceToken,
            String uid,
            String email,
            String displayName) {}

    public record TokenIdentity(String deviceId, String uid, String email, String displayName) {}
}
