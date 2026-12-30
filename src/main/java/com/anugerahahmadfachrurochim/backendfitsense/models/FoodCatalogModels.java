package com.anugerahahmadfachrurochim.backendfitsense.models;

import java.util.List;

public final class FoodCatalogModels {

    private FoodCatalogModels() {}

    public record FoodItem(
            String id,
            String externalCode,
            String name,
            String nameId,
            String nameEn,
            String datasetSource,
            String defaultMealType,
            double caloriesPer100g,
            double proteinPer100g,
            double carbsPer100g,
            double fatPer100g,
            double defaultServingG,
            String servingLabel) {}

    public record FoodSearchResponse(
            String query,
            String source,
            List<FoodItem> items) {}
}
