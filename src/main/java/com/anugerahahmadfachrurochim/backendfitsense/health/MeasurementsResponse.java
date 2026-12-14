package com.anugerahahmadfachrurochim.backendfitsense.health;

import java.util.List;

/** Response body for GET /api/v1/health/measurements. */
public record MeasurementsResponse(List<Measurement> items) {}
