package com.anugerahahmadfachrurochim.backendfitsense.health;

/** One metric row produced from a measurement payload. */
public record HealthMetricRow(String metric, double value, String unit) {}
