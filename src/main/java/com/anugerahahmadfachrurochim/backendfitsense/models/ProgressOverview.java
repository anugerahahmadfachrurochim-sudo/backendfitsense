package com.anugerahahmadfachrurochim.backendfitsense.models;

import java.util.List;
import java.util.Map;

/**
 * Response body for GET /api/progress/overview.
 *
 * <p>Every number is aggregated from the user's stored activities and workout
 * sessions. {@code activities} lists the underlying records so the client can
 * open them, and {@code intelligence} carries the ML envelope for the period.
 */
public record ProgressOverview(
        int consistencyPercent,
        int completedWorkouts,
        double caloriesBurned,
        int activeDays,
        int activeMinutes,
        int totalSessions,
        Integer averageHeartRate,
        List<ProgressDay> days,
        List<Activity> activities,
        Map<String, Object> intelligence) {
}
