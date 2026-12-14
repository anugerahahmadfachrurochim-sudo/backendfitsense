package com.anugerahahmadfachrurochim.backendfitsense.body;

/** Request body for POST /api/v1/body-metrics. */
public record BodyMetricInput(
        Double weightKg,
        Double bodyFatPercent,
        Double muscleMassKg,
        Double waistCm,
        String measuredAt) {}
