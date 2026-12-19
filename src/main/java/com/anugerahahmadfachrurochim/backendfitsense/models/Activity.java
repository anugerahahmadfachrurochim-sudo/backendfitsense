package com.anugerahahmadfachrurochim.backendfitsense.models;

/**
 * One recorded activity.
 */
public record Activity(
        String id,
        String kind,
        String title,
        String startedAt,
        int durationMinutes,
        double calories,
        Integer averageHeartRate,
        String source) {
}
