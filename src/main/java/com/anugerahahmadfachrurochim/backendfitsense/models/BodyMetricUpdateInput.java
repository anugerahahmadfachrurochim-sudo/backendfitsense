package com.anugerahahmadfachrurochim.backendfitsense.models;

/**
 * Request body for PUT /api/body-metrics/{id}. Null fields keep the old value.
 */
public record BodyMetricUpdateInput(
        Double weightKg,
        Double bodyFatPercent,
        Double muscleMassKg,
        Double waistCm,
        String measuredAt) {
}
