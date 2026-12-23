package com.anugerahahmadfachrurochim.backendfitsense.models;

/** One support message stored for backend follow-up. */
public record SupportRequest(
        String id,
        String category,
        String subject,
        String message,
        String status,
        String createdAt) {}
