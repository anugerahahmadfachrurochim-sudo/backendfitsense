package com.anugerahahmadfachrurochim.backendfitsense.models;

import java.util.List;

/**
 * Response body for GET /api/body-metrics.
 */
public record BodyMetricsResponse(List<BodyMetric> items) {
}
