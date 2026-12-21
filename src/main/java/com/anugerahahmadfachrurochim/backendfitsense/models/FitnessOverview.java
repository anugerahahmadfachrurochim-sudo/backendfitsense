package com.anugerahahmadfachrurochim.backendfitsense.models;

import java.util.List;

/**
 * Fitness-only overview with conditioning-specific totals derived from the
 * catalog: interval work time, timed exercises, and estimated calories.
 */
public record FitnessOverview(
        String category,
        int completed,
        int planned,
        List<WorkoutPlan> plans,
        BodyProfile bodyProfile,
        int totalExercises,
        int intervalExercises,
        int totalWorkSeconds,
        int estimatedCalories) {

    public static FitnessOverview from(WorkoutOverview overview) {
        int exercises = 0;
        int intervals = 0;
        int seconds = 0;
        int calories = 0;
        for (WorkoutPlan plan : overview.plans()) {
            exercises += plan.exercises().size();
            calories += plan.estimatedCalories();
            for (WorkoutExercise exercise : plan.exercises()) {
                if (exercise.durationSeconds() != null) {
                    intervals++;
                    seconds += exercise.durationSeconds() * Math.max(exercise.sets(), 1);
                }
            }
        }
        return new FitnessOverview(
                "fitness",
                overview.completed(),
                overview.planned(),
                overview.plans(),
                overview.bodyProfile(),
                exercises,
                intervals,
                seconds,
                calories);
    }
}
