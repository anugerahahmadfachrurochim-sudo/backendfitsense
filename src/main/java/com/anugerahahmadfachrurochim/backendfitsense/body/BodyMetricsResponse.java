package com.anugerahahmadfachrurochim.backendfitsense.body;

import java.util.List;

/** Response body for GET /api/v1/body-metrics. */
public record BodyMetricsResponse(List<BodyMetric> items) {}
