package com.anugerahahmadfachrurochim.backendfitsense.services;

import com.anugerahahmadfachrurochim.backendfitsense.models.ActivityPayload;
import com.anugerahahmadfachrurochim.backendfitsense.models.FieldError;

import java.util.List;

import org.springframework.stereotype.Component;

/**
 * Port of the checks in backend/src/http/handlers/activity.rs.
 */
@Component
public class ActivityValidator {

    private static final List<String> KINDS = List.of(
            "walking", "outdoor_walking", "jogging", "running", "outdoor_running",
            "nordic_walking", "hiking", "cycling", "road_cycling", "mountain_biking",
            "indoor_walking", "indoor_running", "elliptical", "stair_stepper",
            "fitness", "gym", "home_workout", "swimming", "strength", "yoga",
            "workout", "other");

    public FieldError validate(ActivityPayload payload) {
        if (payload.title() == null || payload.title().trim().isEmpty()) {
            return new FieldError("title", "validation_title_required");
        }
        if (payload.durationMinutes() <= 0 || payload.durationMinutes() > 24 * 60) {
            return new FieldError("durationMinutes", "validation_duration_minutes_range");
        }
        return null;
    }

    public String normalizeKind(ActivityPayload payload) {
        String kind = payload.kind() == null ? "" : payload.kind().trim();
        if (kind.isEmpty()) {
            kind = payload.activityType() == null ? "other" : payload.activityType().trim();
        }
        return KINDS.contains(kind) ? kind : "other";
    }
}
