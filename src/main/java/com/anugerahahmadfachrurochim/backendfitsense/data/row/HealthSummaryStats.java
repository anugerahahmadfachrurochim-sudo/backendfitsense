package com.anugerahahmadfachrurochim.backendfitsense.data.row;

/**
 * Aggregates for today's heart-rate readings.
 */
public record HealthSummaryStats(
        int readingsCount,
        Integer averageHeartRate,
        Integer minHeartRate,
        Integer maxHeartRate,
        String lastMeasuredAt) {
}
