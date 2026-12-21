package com.anugerahahmadfachrurochim.backendfitsense.repositories;

import com.anugerahahmadfachrurochim.backendfitsense.data.row.WorkoutPlanRow;

import java.util.List;

import org.springframework.stereotype.Repository;

/**
 * Fitness-scoped view of the workout catalog.
 *
 * <p>The database keeps one workout domain with a {@code category}
 * discriminator, so this repository fixes the category instead of duplicating
 * tables or SQL.
 */
@Repository
public class FitnessRepository {

    private static final String CATEGORY = "fitness";

    private final WorkoutRepository workouts;

    public FitnessRepository(WorkoutRepository workouts) {
        this.workouts = workouts;
    }

    public List<WorkoutPlanRow> plans() {
        return workouts.plans(CATEGORY);
    }

    public int completedSessions(String uid) {
        return workouts.completedSessions(uid);
    }
}
