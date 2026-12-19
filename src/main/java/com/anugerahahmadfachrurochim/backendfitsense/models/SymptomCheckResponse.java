package com.anugerahahmadfachrurochim.backendfitsense.models;

import java.util.List;

/**
 * Response body for POST /api/health/symptoms/check.
 */
public record SymptomCheckResponse(
        String reportId,
        String createdAt,
        String urgency,
        String urgencyLabel,
        List<ConditionMatch> possibleConditions,
        List<BodySystemSummary> bodySystems,
        List<String> redFlags,
        List<String> recommendations,
        String modelVersion,
        String disclaimer) {
}
