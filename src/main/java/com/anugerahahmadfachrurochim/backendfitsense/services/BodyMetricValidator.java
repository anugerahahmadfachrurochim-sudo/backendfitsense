package com.anugerahahmadfachrurochim.backendfitsense.services;

import com.anugerahahmadfachrurochim.backendfitsense.models.BodyMetricInput;
import com.anugerahahmadfachrurochim.backendfitsense.models.BodyMetricUpdateInput;
import com.anugerahahmadfachrurochim.backendfitsense.models.FieldError;
import org.springframework.stereotype.Component;

/**
 * Port of the validation in backend/src/http/handlers/body.rs.
 */
@Component
public class BodyMetricValidator {

    public FieldError validate(BodyMetricInput input) {
        if (input.weightKg() == null
                && input.bodyFatPercent() == null
                && input.muscleMassKg() == null
                && input.waistCm() == null) {
            return new FieldError("weightKg", "validation_body_metric_required");
        }
        if (input.weightKg() != null && (input.weightKg() < 20 || input.weightKg() > 300)) {
            return new FieldError("weightKg", "validation_weight_range");
        }
        if (input.bodyFatPercent() != null
                && (input.bodyFatPercent() < 1 || input.bodyFatPercent() > 70)) {
            return new FieldError("bodyFatPercent", "validation_body_fat_range");
        }
        if (input.muscleMassKg() != null
                && (input.muscleMassKg() < 5 || input.muscleMassKg() > 150)) {
            return new FieldError("muscleMassKg", "validation_muscle_range");
        }
        if (input.waistCm() != null && (input.waistCm() < 30 || input.waistCm() > 250)) {
            return new FieldError("waistCm", "validation_waist_range");
        }
        return null;
    }

    public FieldError validateUpdate(BodyMetricUpdateInput input) {
        if (input.weightKg() == null
                && input.bodyFatPercent() == null
                && input.muscleMassKg() == null
                && input.waistCm() == null
                && input.measuredAt() == null) {
            return new FieldError("weightKg", "validation_body_metric_required");
        }
        if (input.weightKg() != null && (input.weightKg() < 20 || input.weightKg() > 300)) {
            return new FieldError("weightKg", "validation_weight_range");
        }
        if (input.bodyFatPercent() != null
                && (input.bodyFatPercent() < 1 || input.bodyFatPercent() > 70)) {
            return new FieldError("bodyFatPercent", "validation_body_fat_range");
        }
        if (input.muscleMassKg() != null
                && (input.muscleMassKg() < 5 || input.muscleMassKg() > 150)) {
            return new FieldError("muscleMassKg", "validation_muscle_range");
        }
        if (input.waistCm() != null && (input.waistCm() < 30 || input.waistCm() > 250)) {
            return new FieldError("waistCm", "validation_waist_range");
        }
        return null;
    }
}
