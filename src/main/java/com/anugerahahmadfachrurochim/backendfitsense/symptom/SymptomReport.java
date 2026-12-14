package com.anugerahahmadfachrurochim.backendfitsense.symptom;

import tools.jackson.databind.JsonNode;

/** One saved symptom report returned by the history endpoint. */
public record SymptomReport(
        String id,
        String urgency,
        int durationDays,
        JsonNode assessment,
        String createdAt) {}
