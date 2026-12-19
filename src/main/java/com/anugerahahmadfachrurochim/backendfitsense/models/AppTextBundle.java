package com.anugerahahmadfachrurochim.backendfitsense.models;

import java.util.List;

/**
 * Response body for GET /api/content/text.
 */
public record AppTextBundle(String version, String page, List<AppTextItem> items) {
}
