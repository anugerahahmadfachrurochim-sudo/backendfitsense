package com.anugerahahmadfachrurochim.backendfitsense.models;

/**
 * Request body for POST /api/nutrition.
 */
public record NutritionInput(
        String mealType,
        String name,
        double calories,
        Double proteinG,
        Double carbsG,
        Double fatG,
        String servingSize,
        String consumedAt,
        String source) {
}
