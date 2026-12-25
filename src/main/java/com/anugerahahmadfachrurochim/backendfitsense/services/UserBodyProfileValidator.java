package com.anugerahahmadfachrurochim.backendfitsense.services;

import com.anugerahahmadfachrurochim.backendfitsense.models.FieldError;
import com.anugerahahmadfachrurochim.backendfitsense.models.UserBodyProfileInput;
import java.time.LocalDate;
import org.springframework.stereotype.Component;

@Component
public class UserBodyProfileValidator {

    public FieldError validate(UserBodyProfileInput input) {
        if (blank(input.gender())
                || blank(input.birthDate())
                || input.heightCm() == null
                || input.weightKg() == null
                || input.waistCm() == null
                || blank(input.fitnessLevel())
                || blank(input.handDominance())
                || blank(input.exerciseTarget())) {
            return new FieldError("bodyProfile", "validation_body_profile_required");
        }
        if (!input.gender().trim().matches("(?i)male|female|other")) {
            return new FieldError("gender", "validation_gender");
        }
        if (input.heightCm() < 80 || input.heightCm() > 250) {
            return new FieldError("heightCm", "validation_height_range");
        }
        if (input.weightKg() < 20 || input.weightKg() > 300) {
            return new FieldError("weightKg", "validation_weight_range");
        }
        if (input.waistCm() < 30 || input.waistCm() > 250) {
            return new FieldError("waistCm", "validation_waist_range");
        }
        try {
            LocalDate birthDate = LocalDate.parse(input.birthDate().trim());
            LocalDate today = LocalDate.now();
            int age = java.time.Period.between(birthDate, today).getYears();
            if (birthDate.isAfter(today) || age > 120) {
                return new FieldError("birthDate", "validation_birth_date");
            }
        } catch (RuntimeException exception) {
            return new FieldError("birthDate", "validation_birth_date");
        }
        if (!input.fitnessLevel().trim().matches("(?i)beginner|moderate|advanced")) {
            return new FieldError("fitnessLevel", "validation_fitness_level");
        }
        if (!input.handDominance().trim().matches("(?i)left|right|ambidextrous")) {
            return new FieldError("handDominance", "validation_hand_dominance");
        }
        return null;
    }

    private boolean blank(String value) {
        return value == null || value.trim().isEmpty();
    }
}
