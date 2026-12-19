package com.anugerahahmadfachrurochim.backendfitsense.models;

/**
 * One body measurement.
 */
public record BodyMetric(
        String id,
        Double weightKg,
        Double bodyFatPercent,
        Double muscleMassKg,
        Double waistCm,
        String measuredAt,
        String source) {
}
