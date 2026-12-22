package com.anugerahahmadfachrurochim.backendfitsense.models;

/**
 * Daily detail shown on the home dashboard next to the seven-day aggregates.
 */
public record HomeDaily(
        int streakDays,
        double caloriesConsumed,
        int calorieTarget,
        int activeMinuteTarget,
        int weeklyWorkoutTarget,
        Double weightKg,
        Double heightCm,
        String lastWorkoutTitle,
        String lastWorkoutAt) {
}
