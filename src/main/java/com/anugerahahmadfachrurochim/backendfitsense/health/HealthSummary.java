package com.anugerahahmadfachrurochim.backendfitsense.health;

import java.util.List;

/** Response body for GET /api/v1/health/summary. */
public record HealthSummary(
        String date,
        Integer restingHeartRate,
        Integer averageHeartRate,
        Integer minHeartRate,
        Integer maxHeartRate,
        int readingsCount,
        String source,
        String lastMeasuredAt,
        List<HealthAlert> alerts) {}
