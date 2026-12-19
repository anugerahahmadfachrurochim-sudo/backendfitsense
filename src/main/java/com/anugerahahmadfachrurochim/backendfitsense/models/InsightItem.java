package com.anugerahahmadfachrurochim.backendfitsense.models;

import tools.jackson.databind.JsonNode;

/**
 * One persisted insight returned by the feed.
 */
public record InsightItem(
        String id,
        String category,
        String priority,
        String title,
        String summary,
        JsonNode evidence,
        JsonNode recommendedActions,
        String disclaimer,
        String modelVersion,
        String generatedAt) {
}
