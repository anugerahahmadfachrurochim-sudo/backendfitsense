package com.anugerahahmadfachrurochim.backendfitsense.models;

/**
 * One stored health measurement.
 */
public record Measurement(
        String id,
        String uid,
        String metric,
        double value,
        String unit,
        String source,
        String recordedAt,
        String createdAt) {
}
