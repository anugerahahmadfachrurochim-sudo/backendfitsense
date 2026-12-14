package com.anugerahahmadfachrurochim.backendfitsense.content;

import java.util.List;

/** Response body for GET /api/v1/content/text. */
public record AppTextBundle(String version, String page, List<AppTextItem> items) {}
