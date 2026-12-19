package com.anugerahahmadfachrurochim.backendfitsense.models;

/**
 * Response body for GET/PUT /api/goals.
 */
public record UserGoals(
        int dailyCalorieTarget,
        int dailyActiveMinutes,
        int dailyStepTarget,
        int weeklyWorkoutTarget,
        Double targetWeightKg,
        String updatedAt) {

    public static UserGoals defaults() {
        return new UserGoals(2000, 30, 8000, 3, null, null);
    }
}
