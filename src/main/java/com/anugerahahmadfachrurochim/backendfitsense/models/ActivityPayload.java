package com.anugerahahmadfachrurochim.backendfitsense.models;

/**
 * Request body for POST /api/activity.
 */
public record ActivityPayload(
        String kind,
        String activityType,
        String title,
        String startedAt,
        int durationMinutes,
        Double calories,
        Integer averageHeartRate,
        String source) {
}
