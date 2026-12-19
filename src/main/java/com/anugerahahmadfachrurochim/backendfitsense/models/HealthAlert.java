package com.anugerahahmadfachrurochim.backendfitsense.models;

/**
 * One persisted health alert.
 */
public record HealthAlert(
        String id,
        String category,
        String severity,
        String title,
        String message,
        String recommendedAction,
        String disclaimer,
        String detectedAt) {
}
