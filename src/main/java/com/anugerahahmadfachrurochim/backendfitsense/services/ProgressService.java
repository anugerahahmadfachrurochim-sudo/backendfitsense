package com.anugerahahmadfachrurochim.backendfitsense.services;

import com.anugerahahmadfachrurochim.backendfitsense.data.row.ProgressActivityRow;
import com.anugerahahmadfachrurochim.backendfitsense.data.row.ProgressTotals;

import com.anugerahahmadfachrurochim.backendfitsense.models.ProgressDay;
import com.anugerahahmadfachrurochim.backendfitsense.models.ProgressOverview;
import com.anugerahahmadfachrurochim.backendfitsense.repositories.ProgressRepository;

import java.time.LocalDate;
import java.time.OffsetDateTime;
import java.util.ArrayList;
import java.util.List;

import org.springframework.stereotype.Service;

@Service
public class ProgressService {

    private final ProgressRepository repository;

    public ProgressService(ProgressRepository repository) {
        this.repository = repository;
    }

    public ProgressOverview overview(String uid, Integer weeksParam) {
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

        return new ProgressOverview(
                consistency,
                completedWorkouts,
                totals.caloriesBurned(),
                totals.activeDays(),
                days);
    }
}
