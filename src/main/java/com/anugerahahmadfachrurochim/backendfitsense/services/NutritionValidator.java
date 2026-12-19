package com.anugerahahmadfachrurochim.backendfitsense.services;

import com.anugerahahmadfachrurochim.backendfitsense.models.FieldError;
import com.anugerahahmadfachrurochim.backendfitsense.models.NutritionInput;
import com.anugerahahmadfachrurochim.backendfitsense.models.NutritionUpdateInput;

import java.util.List;

import org.springframework.stereotype.Component;

/**
 * Port of the validation in backend/src/http/handlers/nutrition.rs.
 */
@Component
public class NutritionValidator {

    private static final List<String> MEAL_TYPES =
            List.of("breakfast", "lunch", "dinner", "snack");

    public FieldError validate(NutritionInput input) {
        if (input.name() == null || input.name().trim().isEmpty()) {
            return new FieldError("name", "validation_food_name_required");
        }
        if (input.calories() < 0 || input.calories() > 10_000) {
            return new FieldError("calories", "validation_calories_range");
        }
        if (invalidMacro(input.proteinG())) {
            return new FieldError("proteinG", "validation_macro_range");
        }
        if (invalidMacro(input.carbsG())) {
            return new FieldError("carbsG", "validation_macro_range");
        }
        if (invalidMacro(input.fatG())) {
            return new FieldError("fatG", "validation_macro_range");
        }
        String mealType = input.mealType() == null ? "snack" : input.mealType();
        if (!MEAL_TYPES.contains(mealType)) {
            return new FieldError("mealType", "validation_meal_type");
        }
        return null;
    }

    private boolean invalidMacro(Double value) {
        return value != null && (value < 0 || value > 1000);
    }

    public FieldError validateUpdate(NutritionUpdateInput input) {
        if (input.calories() != null && (input.calories() < 0 || input.calories() > 10_000)) {
            return new FieldError("calories", "validation_calories_range");
        }
        if (invalidMacro(input.proteinG())) {
            return new FieldError("proteinG", "validation_macro_range");
        }
        if (invalidMacro(input.carbsG())) {
            return new FieldError("carbsG", "validation_macro_range");
        }
        if (invalidMacro(input.fatG())) {
            return new FieldError("fatG", "validation_macro_range");
        }
        if (input.mealType() != null && !MEAL_TYPES.contains(input.mealType())) {
            return new FieldError("mealType", "validation_meal_type");
        }
        return null;
    }
}
