package com.anugerahahmadfachrurochim.backendfitsense.repositories;

import com.anugerahahmadfachrurochim.backendfitsense.data.row.WorkoutPlanRow;

import java.util.List;

import org.springframework.stereotype.Repository;

/**
 * Gym-scoped view of the workout catalog.
 *
 * <p>The database keeps one workout domain with a {@code category}
 * discriminator, so this repository fixes the category instead of duplicating
 * tables or SQL.
 */
@Repository
public class GymRepository {

    private static final String CATEGORY = "gym";

    private final WorkoutRepository workouts;

    public GymRepository(WorkoutRepository workouts) {
        this.workouts = workouts;
    }

    public List<WorkoutPlanRow> plans() {
        return workouts.plans(CATEGORY);
    }

    public int completedSessions(String uid) {
        return workouts.completedSessions(uid);
    }
}
