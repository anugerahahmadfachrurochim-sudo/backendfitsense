package com.anugerahahmadfachrurochim.backendfitsense.nutrition;

/** One logged meal. */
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
        String source) {}
