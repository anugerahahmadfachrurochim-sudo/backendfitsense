package com.anugerahahmadfachrurochim.backendfitsense.models;

import java.util.List;
import java.util.TreeSet;

/**
 * Gym-only overview with strength-specific totals derived from the catalog.
 */
public record GymOverview(
        String category,
        int completed,
        int planned,
        List<WorkoutPlan> plans,
        BodyProfile bodyProfile,
        int totalExercises,
        int totalSets,
        int totalRepetitions,
        List<String> equipment,
        int estimatedCalories) {

    public static GymOverview from(WorkoutOverview overview) {
        int exercises = 0;
        int sets = 0;
        int repetitions = 0;
        int calories = 0;
        TreeSet<String> equipment = new TreeSet<>();
        for (WorkoutPlan plan : overview.plans()) {
            exercises += plan.exercises().size();
            calories += plan.estimatedCalories();
            for (WorkoutExercise exercise : plan.exercises()) {
                sets += exercise.sets();
                repetitions += exercise.repetitions();
                if (exercise.equipment() != null && !exercise.equipment().isBlank()) {
                    equipment.add(exercise.equipment());
                }
            }
        }
        return new GymOverview(
                "gym",
                overview.completed(),
                overview.planned(),
                overview.plans(),
                overview.bodyProfile(),
                exercises,
                sets,
                repetitions,
                List.copyOf(equipment),
                calories);
    }
}
