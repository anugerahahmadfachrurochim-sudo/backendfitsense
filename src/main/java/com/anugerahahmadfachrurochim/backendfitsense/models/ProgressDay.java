package com.anugerahahmadfachrurochim.backendfitsense.models;

import java.time.LocalDate;

/**
 * One day of the progress series.
 */
public record ProgressDay(
        String date, int activeMinutes, double caloriesBurned, int goalPercent) {

    public static ProgressDay empty(LocalDate day) {
        return new ProgressDay(day.toString(), 0, 0, 0);
    }
}
