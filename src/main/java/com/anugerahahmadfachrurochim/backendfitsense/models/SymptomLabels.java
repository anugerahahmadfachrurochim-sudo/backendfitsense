package com.anugerahahmadfachrurochim.backendfitsense.models;

import java.util.Map;

/**
 * English overrides for the Indonesian source labels.
 */
public record SymptomLabels(
        Map<String, String> symptomEn,
        Map<String, String> systemEn,
        Map<String, String> organEn,
        Map<String, String> conditionNameEn,
        Map<String, String> conditionNoteEn) {
}
