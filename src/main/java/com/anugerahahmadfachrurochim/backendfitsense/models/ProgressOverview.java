package com.anugerahahmadfachrurochim.backendfitsense.models;

import java.util.List;

/**
 * Response body for GET /api/progress/overview.
 */
public record ProgressOverview(
        int consistencyPercent,
        int completedWorkouts,
        double caloriesBurned,
        int activeDays,
        List<ProgressDay> days) {
}
