package com.anugerahahmadfachrurochim.backendfitsense.models;

import java.util.List;

/**
 * Response body for GET /api/content/settings.
 */
public record LocalizedContentPage(
        String locale,
        boolean fallback,
        String version,
        String page,
        List<LocalizedContentItem> items) {
}
