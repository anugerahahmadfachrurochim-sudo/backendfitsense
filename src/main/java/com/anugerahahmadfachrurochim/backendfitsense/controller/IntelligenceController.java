package com.anugerahahmadfachrurochim.backendfitsense.controller;

import com.anugerahahmadfachrurochim.backendfitsense.models.IntelligenceAnalyzeRequest;
import com.anugerahahmadfachrurochim.backendfitsense.services.MlClient;
import com.anugerahahmadfachrurochim.backendfitsense.utils.LocaleSupport;

import jakarta.servlet.http.HttpServletRequest;

import java.util.LinkedHashMap;
import java.util.Map;

import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

/**
 * Bridges the mobile intelligence client to the Python ML service.
 */
@RestController
@RequestMapping("/api/intelligence")
public class IntelligenceController {

    private final MlClient mlClient;

    public IntelligenceController(MlClient mlClient) {
        this.mlClient = mlClient;
    }

    @PostMapping("/analyze")
    public Map<String, Object> analyze(@RequestBody IntelligenceAnalyzeRequest request) {
        String locale = request.locale() == null ? "en" : request.locale();
        return mlClient.analyze(request.observation(), locale);
    }

    /**
     * Deterministic health screening in the requested language. The ML service
     * fills documented defaults for every value the client does not supply.
     */
    @GetMapping("/health/screening")
    public Map<String, Object> healthScreening(HttpServletRequest request) {
        return mlClient.analyze(Map.of(), LocaleSupport.code(request));
    }

    /** Fitness baseline and predictions for one logged activity. */
    @PostMapping("/activity/predict")
    public Map<String, Object> predictActivity(
            @RequestBody Map<String, Object> body,
            HttpServletRequest request) {
        Map<String, Object> observation = new LinkedHashMap<>();
        putIfPresent(observation, "activity_kind", body.get("activityKind"));
        putIfPresent(observation, "average_heart_rate", body.get("averageHeartRate"));
        putIfPresent(observation, "source", body.get("source"));
        putIfPresent(observation, "observed_at", body.get("observedAt"));
        return mlClient.analyze(observation, LocaleSupport.code(request));
    }

    private static void putIfPresent(Map<String, Object> target, String key, Object value) {
        if (value != null) {
            target.put(key, value);
        }
    }
}
