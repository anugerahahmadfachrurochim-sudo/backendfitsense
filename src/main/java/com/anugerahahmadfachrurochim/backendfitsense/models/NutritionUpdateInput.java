package com.anugerahahmadfachrurochim.backendfitsense.models;

/**
 * Request body for PUT /api/nutrition/{id}. Null fields keep the old value.
 */
public record NutritionUpdateInput(
        String mealType,
        String name,
        Double calories,
        Double proteinG,
        Double carbsG,
        Double fatG,
        String servingSize,
        String consumedAt) {
}
