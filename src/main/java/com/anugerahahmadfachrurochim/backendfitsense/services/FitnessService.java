package com.anugerahahmadfachrurochim.backendfitsense.services;

import com.anugerahahmadfachrurochim.backendfitsense.models.FitnessOverview;
import com.anugerahahmadfachrurochim.backendfitsense.repositories.FitnessRepository;

import org.springframework.stereotype.Service;

/** Fitness catalog assembled from the fitness-scoped repository. */
@Service
public class FitnessService {

    private final FitnessRepository repository;
    private final WorkoutService workouts;

    public FitnessService(FitnessRepository repository, WorkoutService workouts) {
        this.repository = repository;
        this.workouts = workouts;
    }

    public FitnessOverview overview(String uid, String locale) {
        return FitnessOverview.from(workouts.buildOverview(
                uid, locale, repository.plans(), repository.completedSessions(uid)));
    }
}
