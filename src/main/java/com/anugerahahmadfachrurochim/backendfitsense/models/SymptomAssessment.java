package com.anugerahahmadfachrurochim.backendfitsense.models;

import java.util.List;

/**
 * The deterministic assessment produced by the symptom rules.
 */
public record SymptomAssessment(
        String urgency,
        String urgencyLabel,
        List<ConditionMatch> possibleConditions,
        List<BodySystemSummary> bodySystems,
        List<String> redFlags,
        List<String> recommendations,
        String modelVersion,
        String disclaimer) {
}
