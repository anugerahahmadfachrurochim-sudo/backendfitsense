package com.anugerahahmadfachrurochim.backendfitsense.data.row;

/**
 * One row of the localized_content table.
 */
public record LocalizedContentRow(
        String key,
        String page,
        String section,
        String contentType,
        String title,
        String subtitle,
        String body,
        String points,
        int sortOrder,
        String version) {
}
