package com.anugerahahmadfachrurochim.backendfitsense.models;

/** Request body for POST /api/support. */
public record SupportRequestInput(
        String category,
        String subject,
        String message,
        String platform,
        String appVersion) {}
