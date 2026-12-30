package com.anugerahahmadfachrurochim.backendfitsense.controller;

import com.anugerahahmadfachrurochim.backendfitsense.http.AuthContextResolver;
import com.anugerahahmadfachrurochim.backendfitsense.localization.Messages;
import com.anugerahahmadfachrurochim.backendfitsense.models.SleepModels.SleepSession;
import com.anugerahahmadfachrurochim.backendfitsense.models.SleepModels.SleepSessionInput;
import com.anugerahahmadfachrurochim.backendfitsense.models.SleepModels.SleepSummary;
import com.anugerahahmadfachrurochim.backendfitsense.services.MlClient;
import com.anugerahahmadfachrurochim.backendfitsense.services.MlUnavailableException;
import com.anugerahahmadfachrurochim.backendfitsense.services.SleepService;
import com.anugerahahmadfachrurochim.backendfitsense.utils.LocaleSupport;
import jakarta.servlet.http.HttpServletRequest;
import java.util.List;
import java.util.Map;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/api/sleep")
public class SleepController {

    private final SleepService service;
    private final MlClient mlClient;
    private final AuthContextResolver auth;
    private final Messages messages;

    public SleepController(
            SleepService service,
            MlClient mlClient,
            AuthContextResolver auth,
            Messages messages) {
        this.service = service;
        this.mlClient = mlClient;
        this.auth = auth;
        this.messages = messages;
    }

    @GetMapping("/summary")
    public SleepSummary summary(
            HttpServletRequest request, @RequestParam(required = false) Integer days) {
        return service.summary(auth.resolve(request).uid(), days);
    }

    @GetMapping("/analysis")
    public Map<String, Object> analysis(
            HttpServletRequest request, @RequestParam(required = false) Integer days) {
        String uid = auth.resolve(request).uid();
        String locale = LocaleSupport.code(request);
        SleepSummary summary = service.summary(uid, days);
        Map<String, Object> payload = Map.of(
                "locale", locale,
                "sessions", summary.sessions().stream()
                        .map(s -> Map.of(
                                "durationMinutes", s.durationMinutes(),
                                "qualityScore", s.qualityScore()))
                        .toList());
        try {
            return mlClient.analyzeSleep(payload);
        } catch (MlUnavailableException ignored) {
            String summaryText = summary.sessionsCount() == 0
                    ? messages.get("sleep_analysis_insufficient", locale)
                    : messages.get(
                            "sleep_analysis_fallback",
                            locale,
                            summary.averageDurationMinutes(),
                            summary.averageQualityScore(),
                            summary.consistencyScore());
            return Map.of(
                    "status", summary.sessionsCount() == 0 ? "insufficient_data" : "fallback",
                    "averageDurationMinutes", summary.averageDurationMinutes(),
                    "averageQualityScore", summary.averageQualityScore(),
                    "consistencyScore", summary.consistencyScore(),
                    "recommendedSmartWakeWindowMinutes", summary.recommendedSmartWakeWindowMinutes(),
                    "summary", summaryText,
                    "disclaimer", messages.get("wellness_disclaimer", locale));
        }
    }

    @GetMapping("/sessions")
    public Map<String, Object> sessions(
            HttpServletRequest request, @RequestParam(required = false) Integer limit) {
        List<SleepSession> items = service.list(auth.resolve(request).uid(), limit);
        return Map.of("items", items);
    }

    @PostMapping("/sessions")
    public SleepSession create(
            HttpServletRequest request, @RequestBody SleepSessionInput input) {
        return service.create(auth.resolve(request).uid(), input, LocaleSupport.code(request));
    }

    @DeleteMapping("/sessions/{id}")
    public SleepSession delete(HttpServletRequest request, @PathVariable String id) {
        return service.delete(auth.resolve(request).uid(), id, LocaleSupport.code(request));
    }
}
