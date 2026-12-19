package com.anugerahahmadfachrurochim.backendfitsense.models;

import java.util.List;

/**
 * Response body for GET /api/activity/overview.
 */
public record ActivityOverview(
        int totalMinutes, double calories, List<Activity> activities) {
}
