package com.anugerahahmadfachrurochim.backendfitsense.models;

import java.util.List;

/**
 * Response body for GET /api/home.
 */
public record HomeResponse(
        String date,
        int activeMinutes,
        double caloriesBurned,
        int completedWorkouts,
        int activeDays,
        int averageHeartRate,
        int consistencyPercent,
        List<HomeInsight> insights) {
}
