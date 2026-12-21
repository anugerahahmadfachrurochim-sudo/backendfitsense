package com.anugerahahmadfachrurochim.backendfitsense.models;

import java.util.List;

/**
 * Localized workout plan returned by the overview endpoint.
 */
public record WorkoutPlan(
        String id,
        String title,
        String description,
        int durationMinutes,
        String level,
        boolean isFeatured,
        String category,
        String focus,
        int estimatedCalories,
        List<WorkoutExercise> exercises) {
}
