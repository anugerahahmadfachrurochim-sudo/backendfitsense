package com.anugerahahmadfachrurochim.backendfitsense.services;

import com.anugerahahmadfachrurochim.backendfitsense.models.GymOverview;
import com.anugerahahmadfachrurochim.backendfitsense.repositories.GymRepository;

import org.springframework.stereotype.Service;

/** Gym catalog assembled from the gym-scoped repository. */
@Service
public class GymService {

    private final GymRepository repository;
    private final WorkoutService workouts;

    public GymService(GymRepository repository, WorkoutService workouts) {
        this.repository = repository;
        this.workouts = workouts;
    }

    public GymOverview overview(String uid, String locale) {
        return GymOverview.from(workouts.buildOverview(
                uid, locale, repository.plans(), repository.completedSessions(uid)));
    }
}
