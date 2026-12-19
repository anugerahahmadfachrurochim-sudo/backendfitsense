package com.anugerahahmadfachrurochim.backendfitsense.models;

import java.util.List;

/**
 * Response body for GET /api/health/summary.
 */
public record HealthSummary(
        String date,
        Integer restingHeartRate,
        Integer averageHeartRate,
        Integer minHeartRate,
        Integer maxHeartRate,
        int readingsCount,
        String source,
        String lastMeasuredAt,
        List<HealthAlert> alerts) {
}
