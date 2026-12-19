package com.anugerahahmadfachrurochim.backendfitsense.services;

import com.anugerahahmadfachrurochim.backendfitsense.models.FieldError;
import com.anugerahahmadfachrurochim.backendfitsense.models.GoalsInput;
import org.springframework.stereotype.Component;

/**
 * Port of the range checks in backend/src/http/handlers/goals.rs.
 */
@Component
public class GoalsValidator {

    public FieldError validate(GoalsInput input) {
        if (input.dailyCalorieTarget() != null
                && (input.dailyCalorieTarget() < 800 || input.dailyCalorieTarget() > 6000)) {
            return new FieldError("dailyCalorieTarget", "validation_calorie_target");
        }
        if (input.dailyActiveMinutes() != null
                && (input.dailyActiveMinutes() < 0 || input.dailyActiveMinutes() > 600)) {
            return new FieldError("dailyActiveMinutes", "validation_active_minutes");
        }
        if (input.dailyStepTarget() != null
                && (input.dailyStepTarget() < 0 || input.dailyStepTarget() > 100_000)) {
            return new FieldError("dailyStepTarget", "validation_step_target");
        }
        if (input.weeklyWorkoutTarget() != null
                && (input.weeklyWorkoutTarget() < 0 || input.weeklyWorkoutTarget() > 21)) {
            return new FieldError("weeklyWorkoutTarget", "validation_workout_target");
        }
        if (input.targetWeightKg() != null
                && (input.targetWeightKg() < 20 || input.targetWeightKg() > 300)) {
            return new FieldError("targetWeightKg", "validation_target_weight");
        }
        return null;
    }
}
