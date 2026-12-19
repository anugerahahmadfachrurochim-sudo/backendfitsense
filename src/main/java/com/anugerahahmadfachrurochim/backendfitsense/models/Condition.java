package com.anugerahahmadfachrurochim.backendfitsense.models;

import java.util.Map;

/**
 * A candidate condition and the weighted symptoms that support it.
 */
public record Condition(
        String id,
        String name,
        String severity,
        String note,
        boolean redFlagCondition,
        Map<String, Double> symptoms) {
}
