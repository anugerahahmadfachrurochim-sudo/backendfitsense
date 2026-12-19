package com.anugerahahmadfachrurochim.backendfitsense.models;

/**
 * Seven-day aggregates used by the home dashboard.
 */
public record HomeAggregates(
        int activeMinutes,
        double caloriesBurned,
        int completedWorkouts,
        int averageHeartRate,
        int activeDays) {
}
