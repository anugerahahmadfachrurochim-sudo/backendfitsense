package com.anugerahahmadfachrurochim.backendfitsense.models;

import java.util.List;

/**
 * Response body for GET /api/nutrition.
 */
public record NutritionDiary(
        String date, NutritionTotals totals, List<NutritionEntry> entries) {
}
