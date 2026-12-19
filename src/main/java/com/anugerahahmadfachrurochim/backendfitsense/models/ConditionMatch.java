package com.anugerahahmadfachrurochim.backendfitsense.models;

import java.util.List;

/**
 * One matched condition with a bounded percentage.
 */
public record ConditionMatch(
        String id,
        String name,
        int matchPercent,
        String severity,
        List<String> matchedSymptoms,
        String note) {
}
