package com.anugerahahmadfachrurochim.backendfitsense.nutrition;

/** Request body for POST /api/v1/nutrition. */
public record NutritionInput(
        String mealType,
        String name,
        double calories,
        Double proteinG,
        Double carbsG,
        Double fatG,
        String servingSize,
        String consumedAt) {}
