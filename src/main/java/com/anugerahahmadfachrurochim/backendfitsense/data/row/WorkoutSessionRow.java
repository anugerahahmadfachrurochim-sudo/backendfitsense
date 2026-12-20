package com.anugerahahmadfachrurochim.backendfitsense.data.row;

/**
 * One completed workout session joined with its plan title.
 */
public record WorkoutSessionRow(
        String id,
        String planId,
        String title,
        String titleEn,
        String startedAt,
        String completedAt,
        int durationMinutes,
        double caloriesBurned,
        String notes) {
}
