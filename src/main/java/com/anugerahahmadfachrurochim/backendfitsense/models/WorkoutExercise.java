package com.anugerahahmadfachrurochim.backendfitsense.models;

/**
 * Localized exercise inside a workout plan.
 *
 * <p>Category, difficulty, and MET value are stable machine ids or numbers;
 * muscles, equipment, instructions, and tips are localized text.
 */
public record WorkoutExercise(
        String id,
        String name,
        String instructions,
        int sets,
        int repetitions,
        Integer durationSeconds,
        int restSeconds,
        String category,
        String primaryMuscles,
        String equipment,
        String difficulty,
        String tips,
        Double metValue) {
}
