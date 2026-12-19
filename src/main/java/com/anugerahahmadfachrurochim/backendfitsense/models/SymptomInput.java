package com.anugerahahmadfachrurochim.backendfitsense.models;

import java.util.List;

/**
 * Request body for POST /api/health/symptoms/check.
 */
public record SymptomInput(
        List<String> symptomIds, String severity, int durationDays) {
}
