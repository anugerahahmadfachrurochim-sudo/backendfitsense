package com.anugerahahmadfachrurochim.backendfitsense.symptom;

import java.util.List;

/** Request body for POST /api/v1/health/symptoms/check. */
public record SymptomInput(
        List<String> symptomIds, String severity, int durationDays) {}
