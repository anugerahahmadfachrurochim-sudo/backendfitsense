package com.anugerahahmadfachrurochim.backendfitsense.controller;

import com.anugerahahmadfachrurochim.backendfitsense.http.AuthContextResolver;
import com.anugerahahmadfachrurochim.backendfitsense.localization.Messages;
import com.anugerahahmadfachrurochim.backendfitsense.models.Activity;
import com.anugerahahmadfachrurochim.backendfitsense.models.ActivityOverview;
import com.anugerahahmadfachrurochim.backendfitsense.models.ActivityPayload;
import com.anugerahahmadfachrurochim.backendfitsense.services.ActivityService;
import com.anugerahahmadfachrurochim.backendfitsense.services.MlClient;
import com.anugerahahmadfachrurochim.backendfitsense.services.MlUnavailableException;
import com.anugerahahmadfachrurochim.backendfitsense.utils.LocaleSupport;
import jakarta.servlet.http.HttpServletRequest;
import java.util.LinkedHashMap;
import java.util.Map;
import org.springframework.http.HttpHeaders;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestHeader;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/api/activity")
public class ActivityController {

    private final ActivityService service;
    private final MlClient mlClient;
    private final Messages messages;
    private final AuthContextResolver auth;

    public ActivityController(
            ActivityService service,
            MlClient mlClient,
            Messages messages,
            AuthContextResolver auth) {
        this.service = service;
        this.mlClient = mlClient;
        this.messages = messages;
        this.auth = auth;
    }

    @GetMapping("/overview")
    public ActivityOverview overview(
            HttpServletRequest request,
            @RequestParam(required = false) String from,
            @RequestParam(required = false) String to) {
        return service.overview(auth.resolve(request).uid(), from, to);
    }

    @GetMapping("/analysis")
    public Map<String, Object> analysis(
            HttpServletRequest request,
            @RequestParam(required = false) String from,
            @RequestParam(required = false) String to) {
        String uid = auth.resolve(request).uid();
        String locale = LocaleSupport.code(request);
        ActivityOverview overview = service.overview(uid, from, to);
        double avgHr = overview.activities().stream()
                .map(Activity::averageHeartRate)
                .filter(hr -> hr != null && hr > 0)
                .mapToInt(Integer::intValue)
                .average()
                .orElse(75.0);
        Map<String, Object> payload = new LinkedHashMap<>();
        payload.put("locale", locale);
        payload.put("totalMinutes", overview.totalMinutes());
        payload.put("totalCalories", overview.calories());
        payload.put("averageHeartRate", avgHr);
        payload.put("sessionsCount", overview.activities().size());
        try {
            return mlClient.analyzeActivity(payload);
        } catch (MlUnavailableException ignored) {
            int loadScore = Math.min(300, (int) Math.round(overview.totalMinutes() * 0.45 + overview.calories() * 0.03));
            int recoveryHours = loadScore < 60 ? 12 : (loadScore < 140 ? 24 : 36);
            String tier = overview.activities().isEmpty() || loadScore < 35
                    ? "recovery"
                    : (loadScore < 110 ? "aerobic_base" : (loadScore < 190 ? "tempo" : "peak"));
            String tierLabel = messages.get("activity_tier_" + tier, locale);
            return Map.of(
                    "status", overview.activities().isEmpty() ? "insufficient_data" : "fallback",
                    "modelType", "PhysiologyFallback",
                    "trainingLoadScore", loadScore,
                    "performanceTier", tier,
                    "performanceTierLabel", tierLabel,
                    "recommendedRecoveryHours", recoveryHours,
                    "summary", messages.get("activity_analysis_fallback", locale, loadScore, tierLabel, recoveryHours),
                    "disclaimer", messages.get("wellness_disclaimer", locale));
        }
    }

    @PostMapping
    public Object create(
            HttpServletRequest request,
            @RequestBody ActivityPayload payload,
            @RequestHeader(value = "Idempotency-Key", required = false) String idempotencyKey) {
        return service.create(
                auth.resolve(request).uid(),
                payload,
                idempotencyKey,
                LocaleSupport.code(request));
    }

    @GetMapping("/{id}/gpx")
    public ResponseEntity<String> exportGpx(
            HttpServletRequest request, @PathVariable String id) {
        String gpx = service.exportGpx(auth.resolve(request).uid(), id, LocaleSupport.code(request));
        String safeId = id.replaceAll("[^A-Za-z0-9_-]", "");
        return ResponseEntity.ok()
                .header(
                        HttpHeaders.CONTENT_DISPOSITION,
                        "attachment; filename=\"fitsense-" + safeId + ".gpx\"")
                .contentType(MediaType.parseMediaType("application/gpx+xml"))
                .body(gpx);
    }

    @DeleteMapping("/{id}")
    public Map<String, Object> delete(
            HttpServletRequest request, @PathVariable String id) {
        service.delete(auth.resolve(request).uid(), id);
        return Map.of("deleted", true);
    }
}
