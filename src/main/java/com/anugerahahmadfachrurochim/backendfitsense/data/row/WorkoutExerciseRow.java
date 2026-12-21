package com.anugerahahmadfachrurochim.backendfitsense.data.row;

/**
 * Raw bilingual exercise row from workout_exercises.
 */
public record WorkoutExerciseRow(
        String id,
        String name,
        String nameEn,
        String instructions,
        String instructionsEn,
        int sets,
        int repetitions,
        Integer durationSeconds,
        int restSeconds,
        String category,
        String primaryMuscles,
        String primaryMusclesEn,
        String equipment,
        String equipmentEn,
        String difficulty,
        String tips,
        String tipsEn,
        Double metValue,
        String steps,
        String stepsEn) {
}
