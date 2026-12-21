package com.anugerahahmadfachrurochim.backendfitsense.models;

import java.util.List;

/**
 * Localized exercise inside a workout plan.
 *
 * <p>Category, difficulty, and MET value are stable machine ids or numbers;
 * muscles, equipment, instructions, tips, and steps are localized text.
 * Estimated minutes and calories are computed from the user's body weight.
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
        Double metValue,
        List<String> steps,
        int estimatedMinutes,
        double estimatedCalories) {
}
