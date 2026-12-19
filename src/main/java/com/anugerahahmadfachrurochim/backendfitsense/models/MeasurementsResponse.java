package com.anugerahahmadfachrurochim.backendfitsense.models;

import java.util.List;

/**
 * Response body for GET /api/health/measurements.
 */
public record MeasurementsResponse(List<Measurement> items) {
}
