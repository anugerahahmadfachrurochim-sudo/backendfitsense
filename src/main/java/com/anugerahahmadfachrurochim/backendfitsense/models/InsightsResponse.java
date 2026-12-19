package com.anugerahahmadfachrurochim.backendfitsense.models;

import java.util.List;

/**
 * Response body for GET /api/insights.
 */
public record InsightsResponse(List<InsightItem> items) {
}
