package com.anugerahahmadfachrurochim.backendfitsense.nutrition;

import java.util.List;

/** Response body for GET /api/v1/nutrition. */
public record NutritionDiary(
        String date, NutritionTotals totals, List<NutritionEntry> entries) {}
