package com.anugerahahmadfachrurochim.backendfitsense.models;

/**
 * Request body for POST /api/workouts/sessions.
 */
public record WorkoutSessionInput(
        String planId,
        String startedAt,
        String completedAt,
        Double caloriesBurned,
        String notes) {
}
