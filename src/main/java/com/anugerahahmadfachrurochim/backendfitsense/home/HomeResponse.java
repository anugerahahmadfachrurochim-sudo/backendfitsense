package com.anugerahahmadfachrurochim.backendfitsense.home;

import java.util.List;

/** Response body for GET /api/v1/home. */
public record HomeResponse(
        String date,
        int activeMinutes,
        double caloriesBurned,
        int completedWorkouts,
        int activeDays,
        int averageHeartRate,
        int consistencyPercent,
        List<HomeInsight> insights) {}
