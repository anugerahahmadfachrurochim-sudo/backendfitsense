package com.anugerahahmadfachrurochim.backendfitsense.services;

import com.anugerahahmadfachrurochim.backendfitsense.data.row.ProgressActivityRow;
import com.anugerahahmadfachrurochim.backendfitsense.data.row.ProgressTotals;

import com.anugerahahmadfachrurochim.backendfitsense.models.Activity;
import com.anugerahahmadfachrurochim.backendfitsense.models.ProgressDay;
import com.anugerahahmadfachrurochim.backendfitsense.models.ProgressOverview;
import com.anugerahahmadfachrurochim.backendfitsense.repositories.ActivityRepository;
import com.anugerahahmadfachrurochim.backendfitsense.repositories.ProgressRepository;

import java.time.LocalDate;
import java.time.OffsetDateTime;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;

import org.springframework.stereotype.Service;

@Service
public class ProgressService {

    private final ProgressRepository repository;
    private final ActivityRepository activities;
    private final ObservationAssembler observations;
    private final MlClient mlClient;

    public ProgressService(
            ProgressRepository repository,
            ActivityRepository activities,
            ObservationAssembler observations,
            MlClient mlClient) {
        this.repository = repository;
        this.activities = activities;
        this.observations = observations;
        this.mlClient = mlClient;
    }

    public ProgressOverview overview(String uid, Integer weeksParam, String locale) {
        int weeks = weeksParam == null ? 1 : Math.max(1, Math.min(weeksParam, 12));
        int spanDays = weeks * 7;
        OffsetDateTime from = OffsetDateTime.now().minusDays(spanDays);

        List<ProgressActivityRow> rows = repository.activityByDay(uid, from);
        LocalDate today = LocalDate.now();
        List<ProgressDay> days = new ArrayList<>(spanDays);
        for (int offset = spanDays - 1; offset >= 0; offset--) {
            LocalDate day = today.minusDays(offset);
            int activeMinutes = 0;
            double caloriesBurned = 0;
            for (ProgressActivityRow row : rows) {
                if (day.equals(row.day())) {
                    activeMinutes = row.activeMinutes();
                    caloriesBurned = row.caloriesBurned();
                    break;
                }
            }
            int goalPercent = (int) Math.round(Math.min((activeMinutes / 30.0) * 100.0, 100.0));
            days.add(new ProgressDay(day.toString(), activeMinutes, caloriesBurned, goalPercent));
        }

        int completedWorkouts = repository.completedWorkouts(uid, from);
        ProgressTotals totals = repository.totals(uid, from);
        int consistency = (int) Math.round((totals.activeDays() / (double) spanDays) * 100.0);
        List<Activity> recent = activities.list(uid, from, null);
        Integer averageHeartRate = totals.averageHeartRate() == null
                ? null
                : (int) Math.round(totals.averageHeartRate());

        return new ProgressOverview(
                consistency,
                completedWorkouts,
                totals.caloriesBurned(),
                totals.activeDays(),
                totals.activeMinutes(),
                totals.sessions(),
                averageHeartRate,
                days,
                recent,
                intelligence(uid, totals, locale));
    }

    /** ML prediction for the period, or an empty map when the service is down. */
    private Map<String, Object> intelligence(
            String uid, ProgressTotals totals, String locale) {
        Map<String, Object> observation = observations.observation(uid);
        observation.put("duration_minutes", totals.activeMinutes());
        observation.put("calories", totals.caloriesBurned());
        if (totals.averageHeartRate() != null) {
            observation.put("average_heart_rate", totals.averageHeartRate());
        }
        try {
            return mlClient.analyze(observation, locale);
        } catch (MlUnavailableException exception) {
            return Map.of();
        }
    }
}
