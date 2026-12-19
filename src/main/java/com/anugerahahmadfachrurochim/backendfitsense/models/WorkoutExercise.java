package com.anugerahahmadfachrurochim.backendfitsense.models;

/**
 * Localized exercise inside a workout plan.
 */
public record WorkoutExercise(
        String id,
        String name,
        String instructions,
        int sets,
        int repetitions,
        Integer durationSeconds,
        int restSeconds) {
}
