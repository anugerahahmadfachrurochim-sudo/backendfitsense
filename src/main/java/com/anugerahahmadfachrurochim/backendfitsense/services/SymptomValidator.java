package com.anugerahahmadfachrurochim.backendfitsense.services;

import com.anugerahahmadfachrurochim.backendfitsense.models.SymptomInput;
import com.anugerahahmadfachrurochim.backendfitsense.http.ApiException;
import com.anugerahahmadfachrurochim.backendfitsense.localization.Messages;

import java.util.List;

import org.springframework.stereotype.Component;

/**
 * Port of the validation in check_symptoms.
 */
@Component
public class SymptomValidator {

    public void validate(
            SymptomInput input, SymptomCatalog catalog, Messages messages, String locale) {
        List<String> ids = input.symptomIds();
        if (ids == null || ids.isEmpty()) {
            throw ApiException.validation(
                    "symptomIds", messages.get("validation_choose_symptom", locale));
        }
        for (String id : ids) {
            if (catalog.find(id).isEmpty()) {
                throw ApiException.validation(
                        "symptomIds",
                        messages.get("validation_unknown_symptom", locale) + ": " + id);
            }
        }
        if (input.durationDays() < 0 || input.durationDays() > 365) {
            throw ApiException.validation(
                    "durationDays", messages.get("validation_duration_range", locale));
        }
        String severity = input.severity() == null ? "" : input.severity().toLowerCase();
        if (!severity.isEmpty() && !List.of("mild", "moderate", "severe").contains(severity)) {
            throw ApiException.validation(
                    "severity", messages.get("validation_severity_values", locale));
        }
    }
}
