package com.anugerahahmadfachrurochim.backendfitsense.models;

import java.util.List;

public record GoalPlanResponse(
        String goal,
        String goalLabel,
        boolean profileComplete,
        String title,
        String summary,
        List<String> safetyNotices,
        List<GoalStep> steps,
        GoalNutrition nutrition,
        GoalTraining training,
        GoalProgress progress,
        double confidence,
        String modelVersion,
        String ruleVersion,
        List<String> limitations) {

    public static GoalPlanResponse example(String goal) {
        return new GoalPlanResponse(
                goal,
                "Goal",
                true,
                "Goal plan",
                "Goal plan summary",
                List.of(),
                List.of(new GoalStep(
                        "baseline",
                        1,
                        "Baseline",
                        "Record the baseline.",
                        List.of("Record the starting value."),
                        10,
                        "/goals/" + goal + "/tutorial",
                        false)),
                new GoalNutrition(null, null, null, null, List.of()),
                new GoalTraining("workout", List.of(), List.of()),
                new GoalProgress(null, null, 0, 0, 0),
                0.0,
                "goal-plan-v1",
                "fitness-rules-v1",
                List.of());
    }

    public record GoalStep(
            String id,
            int order,
            String title,
            String description,
            List<String> instructions,
            int estimatedMinutes,
            String route,
            boolean completed) {
    }

    public record GoalNutrition(
            Integer calorieTarget,
            Integer calorieAdjustment,
            Integer proteinTargetG,
            Integer waterTargetMl,
            List<String> guidance) {
    }

    public record GoalTraining(
            String category,
            List<String> planIds,
            List<String> guidance) {
    }

    public record GoalProgress(
            Double currentWeightKg,
            Double targetWeightKg,
            double completionPercent,
            double weeklyChangeKg,
            int completedSteps) {
    }
}
