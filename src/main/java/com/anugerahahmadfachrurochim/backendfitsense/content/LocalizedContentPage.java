package com.anugerahahmadfachrurochim.backendfitsense.content;

import java.util.List;

/** Response body for GET /api/v1/content/settings. */
public record LocalizedContentPage(
        String locale,
        boolean fallback,
        String version,
        String page,
        List<LocalizedContentItem> items) {}
