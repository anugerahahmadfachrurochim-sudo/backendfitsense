package com.anugerahahmadfachrurochim.backendfitsense.models;

import tools.jackson.databind.JsonNode;

/**
 * One rule-generated insight embedded in the home response.
 */
public record HomeInsight(
        String id,
        String category,
        String priority,
        String title,
        String summary,
        JsonNode evidence,
        JsonNode recommendedActions,
        String disclaimer,
        String modelVersion) {
}
