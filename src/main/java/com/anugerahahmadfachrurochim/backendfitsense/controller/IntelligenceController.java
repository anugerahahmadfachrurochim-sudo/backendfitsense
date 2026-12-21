package com.anugerahahmadfachrurochim.backendfitsense.controller;

import com.anugerahahmadfachrurochim.backendfitsense.http.AuthContextResolver;
import com.anugerahahmadfachrurochim.backendfitsense.models.IntelligenceAnalyzeRequest;
import com.anugerahahmadfachrurochim.backendfitsense.services.MlClient;
import com.anugerahahmadfachrurochim.backendfitsense.services.ObservationAssembler;
import com.anugerahahmadfachrurochim.backendfitsense.utils.LocaleSupport;

import jakarta.servlet.http.HttpServletRequest;

import java.util.LinkedHashMap;
import java.util.Map;
import java.util.Set;

import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

/**
 * Bridges the mobile intelligence client to the Python ML service.
 *
 * <p>Every request starts from the observation assembled from the user's own
 * stored profile, measurements, and body metrics, then merges what the client
 * supplied. The ML service therefore always sees real data instead of an
 * empty payload.
 */
@RestController
@RequestMapping("/api/intelligence")
public class IntelligenceController {

    private static final Set<String> ML_ACTIVITIES = Set.of(
            "fitness", "gym", "home_workout", "jogging", "running", "cycling", "walking");

    private final MlClient mlClient;
    private final ObservationAssembler observations;
    private final AuthContextResolver auth;

    public IntelligenceController(
            MlClient mlClient,
            ObservationAssembler observations,
            AuthContextResolver auth) {
        this.mlClient = mlClient;
        this.observations = observations;
        this.auth = auth;
    }

    @PostMapping("/analyze")
    public Map<String, Object> analyze(
            @RequestBody IntelligenceAnalyzeRequest request,
            HttpServletRequest http) {
        String locale = request.locale() == null ? "en" : request.locale();
        Map<String, Object> observation =
                observations.observation(auth.resolve(http).uid());
        if (request.observation() != null) {
            observation.putAll(request.observation());
        }
        return mlClient.analyze(observation, locale);
    }

    /**
     * Deterministic health screening in the requested language, built from the
     * signed-in user's stored data.
     */
    @GetMapping("/health/screening")
    public Map<String, Object> healthScreening(HttpServletRequest request) {
        return mlClient.analyze(
                observations.observation(auth.resolve(request).uid()),
                LocaleSupport.code(request));
    }

    /** Fitness baseline and predictions for one logged activity. */
    @PostMapping("/activity/predict")
    public Map<String, Object> predictActivity(
            @RequestBody Map<String, Object> body,
            HttpServletRequest request) {
        Map<String, Object> observation =
                observations.observation(auth.resolve(request).uid());
        String activity = normalizeActivity(body.get("activityKind"));
        if (activity != null) {
            observation.put("activity_kind", activity);
        }
        putIfPresent(observation, "average_heart_rate", body.get("averageHeartRate"));
        putIfPresent(observation, "duration_minutes", body.get("durationMinutes"));
        putIfPresent(observation, "distance_km", body.get("distanceKm"));
        putIfPresent(observation, "calories", body.get("calories"));
        putIfPresent(observation, "source", body.get("source"));
        putIfPresent(observation, "observed_at", body.get("observedAt"));
        return mlClient.analyze(observation, LocaleSupport.code(request));
    }

    /** Maps the mobile activity vocabulary onto the ML-supported kinds. */
    private static String normalizeActivity(Object raw) {
        if (!(raw instanceof String value)) {
            return null;
        }
        String normalized = value.trim().toLowerCase();
        normalized = switch (normalized) {
            case "outdoor_running", "indoor_running" -> "running";
            case "outdoor_walking", "nordic_walking", "hiking", "indoor_walking" -> "walking";
            case "road_cycling", "mountain_biking" -> "cycling";
            case "elliptical", "stair_stepper" -> "fitness";
            case "workout" -> "gym";
            default -> normalized;
        };
        return ML_ACTIVITIES.contains(normalized) ? normalized : null;
    }

    private static void putIfPresent(Map<String, Object> target, String key, Object value) {
        if (value != null) {
            target.put(key, value);
        }
    }
}
