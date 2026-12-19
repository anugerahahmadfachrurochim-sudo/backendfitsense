package com.anugerahahmadfachrurochim.backendfitsense.data.row;

import java.time.LocalDate;

/**
 * Aggregated activity for one calendar day.
 */
public record ProgressActivityRow(
        LocalDate day, int activeMinutes, double caloriesBurned) {
}
