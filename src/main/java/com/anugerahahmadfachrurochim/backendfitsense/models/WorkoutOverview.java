package com.anugerahahmadfachrurochim.backendfitsense.models;

import java.util.List;

/**
 * Response body for GET /api/workouts/overview.
 */
public record WorkoutOverview(
        int completed, int planned, List<WorkoutPlan> plans, BodyProfile bodyProfile) {
}
