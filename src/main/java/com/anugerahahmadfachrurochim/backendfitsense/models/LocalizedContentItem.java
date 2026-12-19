package com.anugerahahmadfachrurochim.backendfitsense.models;

import tools.jackson.databind.JsonNode;

/**
 * API representation of one localized_content item.
 */
public record LocalizedContentItem(
        String key,
        String page,
        String section,
        String contentType,
        String title,
        String subtitle,
        String body,
        JsonNode points,
        int sortOrder,
        String version) {
}
