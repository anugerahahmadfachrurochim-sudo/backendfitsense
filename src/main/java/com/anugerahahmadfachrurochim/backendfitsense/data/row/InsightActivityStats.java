package com.anugerahahmadfachrurochim.backendfitsense.data.row;

/**
 * Seven-day activity aggregates used by the insight rules.
 */
public record InsightActivityStats(int minutes, int sessions, double calories) {
}
