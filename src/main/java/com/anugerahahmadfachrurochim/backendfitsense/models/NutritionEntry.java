package com.anugerahahmadfachrurochim.backendfitsense.models;

/**
 * One logged meal.
 */
public record NutritionEntry(
        String id,
        String mealType,
        String name,
        double calories,
        double proteinG,
        double carbsG,
        double fatG,
        String servingSize,
        String consumedAt,
        String source) {
}
