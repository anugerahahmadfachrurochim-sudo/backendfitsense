package com.anugerahahmadfachrurochim.backendfitsense.services;

import com.anugerahahmadfachrurochim.backendfitsense.models.HomeAggregates;
import com.anugerahahmadfachrurochim.backendfitsense.models.HomeResponse;
import com.anugerahahmadfachrurochim.backendfitsense.repositories.HomeRepository;

import java.time.OffsetDateTime;

import org.springframework.stereotype.Service;

@Service
public class HomeService {

    private final HomeRepository repository;

    public HomeService(HomeRepository repository) {
        this.repository = repository;
    }

    public HomeResponse show(String uid, String locale) {
        OffsetDateTime now = OffsetDateTime.now();
        OffsetDateTime from = now.minusDays(7);
        HomeAggregates aggregates = repository.aggregates(uid, from);
        int consistency = (int) Math.round((aggregates.activeDays() / 7.0) * 100.0);
        return new HomeResponse(
                now.toString(),
                aggregates.activeMinutes(),
                aggregates.caloriesBurned(),
                aggregates.completedWorkouts(),
                aggregates.activeDays(),
                aggregates.averageHeartRate(),
                consistency,
                repository.insights(uid, locale));
    }
}
