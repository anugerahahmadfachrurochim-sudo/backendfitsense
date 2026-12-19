package com.anugerahahmadfachrurochim.backendfitsense.models;

/**
 * Request body for POST /api/body-metrics.
 */
public record BodyMetricInput(
        Double weightKg,
        Double bodyFatPercent,
        Double muscleMassKg,
        Double waistCm,
        String measuredAt) {
}
