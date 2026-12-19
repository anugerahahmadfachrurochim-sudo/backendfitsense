package com.anugerahahmadfachrurochim.backendfitsense.models;

/**
 * Canonical and mobile-compatibility measurement payload.
 */
public record MeasurementInput(
        String metric,
        Double value,
        String unit,
        String source,
        String recordedAt,
        String measuredAt,
        Double heartRate,
        Double restingHeartRate,
        Double weightKg,
        Double sleepMinutes) {
}
