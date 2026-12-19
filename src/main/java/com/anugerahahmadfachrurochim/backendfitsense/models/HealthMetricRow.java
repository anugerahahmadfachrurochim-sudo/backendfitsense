package com.anugerahahmadfachrurochim.backendfitsense.models;

/**
 * One metric row produced from a measurement payload.
 */
public record HealthMetricRow(String metric, double value, String unit) {
}
