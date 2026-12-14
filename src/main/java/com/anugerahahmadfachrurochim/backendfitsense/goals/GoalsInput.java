package com.anugerahahmadfachrurochim.backendfitsense.goals;

/** Request body for PUT /api/v1/goals. Null fields keep their current value. */
public record GoalsInput(
        Integer dailyCalorieTarget,
        Integer dailyActiveMinutes,
        Integer dailyStepTarget,
        Integer weeklyWorkoutTarget,
        Double targetWeightKg) {}
