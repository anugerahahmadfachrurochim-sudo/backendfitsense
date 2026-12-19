package com.anugerahahmadfachrurochim.backendfitsense.models;

import java.util.List;

/**
 * In-memory rule output before it is persisted.
 */
public record RuleInsight(
        String id,
        String category,
        String priority,
        String title,
        String summary,
        List<String> evidence,
        List<String> actions) {
}
