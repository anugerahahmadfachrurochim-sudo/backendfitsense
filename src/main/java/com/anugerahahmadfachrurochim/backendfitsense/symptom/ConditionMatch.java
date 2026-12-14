package com.anugerahahmadfachrurochim.backendfitsense.symptom;

import java.util.List;

/** One matched condition with a bounded percentage. */
public record ConditionMatch(
        String id,
        String name,
        int matchPercent,
        String severity,
        List<String> matchedSymptoms,
        String note) {}
