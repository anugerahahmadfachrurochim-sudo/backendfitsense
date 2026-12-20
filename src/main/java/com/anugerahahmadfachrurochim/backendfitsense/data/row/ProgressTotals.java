package com.anugerahahmadfachrurochim.backendfitsense.data.row;

/**
 * Window totals used by the progress overview.
 */
public record ProgressTotals(
        double caloriesBurned,
        int activeDays,
        int activeMinutes,
        int sessions,
        Double averageHeartRate) {
}
