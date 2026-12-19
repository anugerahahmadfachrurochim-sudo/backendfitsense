package com.anugerahahmadfachrurochim.backendfitsense.models;

/**
 * Request body for PUT /api/goals. Null fields keep their current value.
 */
public record GoalsInput(
        Integer dailyCalorieTarget,
        Integer dailyActiveMinutes,
        Integer dailyStepTarget,
        Integer weeklyWorkoutTarget,
        Double targetWeightKg) {
}
