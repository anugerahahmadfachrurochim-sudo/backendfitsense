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
        int streakDays,
        double caloriesConsumed,
        int calorieTarget,
        int activeMinuteTarget,
        int weeklyWorkoutTarget,
        Double weightKg,
        Double heightCm,
        String lastWorkoutTitle,
        String lastWorkoutAt,
        List<HomeInsight> insights) {
}
