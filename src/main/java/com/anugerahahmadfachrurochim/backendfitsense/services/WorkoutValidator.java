package com.anugerahahmadfachrurochim.backendfitsense.services;

import com.anugerahahmadfachrurochim.backendfitsense.models.FieldError;
import com.anugerahahmadfachrurochim.backendfitsense.models.WorkoutSessionInput;

import java.time.OffsetDateTime;

import org.springframework.stereotype.Component;

/**
 * Port of the validation in backend/src/http/handlers/workout.rs.
 */
@Component
public class WorkoutValidator {

    public FieldError validate(WorkoutSessionInput input) {
        if (input.planId() == null || input.planId().trim().isEmpty()) {
            return new FieldError("planId", "validation_plan_required");
        }
        OffsetDateTime startedAt = startedAt(input);
        OffsetDateTime completedAt = completedAt(input);
        if (completedAt.isBefore(startedAt)) {
            return new FieldError("completedAt", "validation_completion_after_start");
        }
        return null;
    }

    public OffsetDateTime startedAt(WorkoutSessionInput input) {
        return parse(input.startedAt());
    }

    public OffsetDateTime completedAt(WorkoutSessionInput input) {
        return parse(input.completedAt());
    }

    private OffsetDateTime parse(String value) {
        if (value == null || value.isBlank()) return OffsetDateTime.now();
        try {
            return OffsetDateTime.parse(value);
        } catch (Exception exception) {
            return OffsetDateTime.now();
        }
    }
}
