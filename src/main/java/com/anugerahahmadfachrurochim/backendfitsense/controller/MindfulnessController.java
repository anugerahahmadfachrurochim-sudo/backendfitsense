package com.anugerahahmadfachrurochim.backendfitsense.controller;

import com.anugerahahmadfachrurochim.backendfitsense.http.AuthContextResolver;
import com.anugerahahmadfachrurochim.backendfitsense.localization.Messages;
import com.anugerahahmadfachrurochim.backendfitsense.models.MindfulnessModels.MindfulnessSession;
import com.anugerahahmadfachrurochim.backendfitsense.models.MindfulnessModels.MindfulnessSessionInput;
import com.anugerahahmadfachrurochim.backendfitsense.models.MindfulnessModels.MindfulnessSummary;
import com.anugerahahmadfachrurochim.backendfitsense.services.MindfulnessService;
import com.anugerahahmadfachrurochim.backendfitsense.services.MlClient;
import com.anugerahahmadfachrurochim.backendfitsense.services.MlUnavailableException;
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
@RequestMapping("/api/mindfulness")
public class MindfulnessController {

    private final MindfulnessService service;
    private final MlClient mlClient;
    private final AuthContextResolver auth;
    private final Messages messages;

    public MindfulnessController(
            MindfulnessService service,
            MlClient mlClient,
            AuthContextResolver auth,
            Messages messages) {
        this.service = service;
        this.mlClient = mlClient;
        this.auth = auth;
        this.messages = messages;
    }

    @GetMapping("/summary")
    public MindfulnessSummary summary(
            HttpServletRequest request, @RequestParam(required = false) Integer days) {
        return service.summary(auth.resolve(request).uid(), days);
    }

    @GetMapping("/analysis")
    public Map<String, Object> analysis(
            HttpServletRequest request, @RequestParam(required = false) Integer days) {
        String uid = auth.resolve(request).uid();
        String locale = LocaleSupport.code(request);
        MindfulnessSummary summary = service.summary(uid, days);
        Map<String, Object> payload = Map.of(
                "locale", locale,
                "sessions", summary.sessions().stream()
                        .map(s -> {
                            java.util.Map<String, Object> m = new java.util.LinkedHashMap<>();
                            m.put("durationSeconds", s.durationSeconds());
                            if (s.stressBefore() != null) m.put("stressBefore", s.stressBefore());
                            if (s.stressAfter() != null) m.put("stressAfter", s.stressAfter());
                            return m;
                        })
                        .toList());
        try {
            return mlClient.analyzeMindfulness(payload);
        } catch (MlUnavailableException ignored) {
            java.util.Map<String, Object> fallback = new java.util.LinkedHashMap<>();
            fallback.put("status", summary.sessionsCount() == 0 ? "insufficient_data" : "fallback");
            fallback.put("totalMinutes", summary.totalMinutes());
            fallback.put("averageStressReduction", summary.averageStressReduction());
            fallback.put("recommendedPattern", "breathing_box");
            fallback.put("summary", summary.sessionsCount() == 0
                    ? messages.get("mindfulness_analysis_insufficient", locale)
                    : messages.get("mindfulness_analysis_fallback", locale));
            fallback.put("disclaimer", messages.get("wellness_disclaimer", locale));
            return fallback;
        }
    }

    @GetMapping("/sessions")
    public Map<String, Object> sessions(
            HttpServletRequest request, @RequestParam(required = false) Integer limit) {
        List<MindfulnessSession> items = service.list(auth.resolve(request).uid(), limit);
        return Map.of("items", items);
    }

    @PostMapping("/sessions")
    public MindfulnessSession create(
            HttpServletRequest request, @RequestBody MindfulnessSessionInput input) {
        return service.create(auth.resolve(request).uid(), input, LocaleSupport.code(request));
    }

    @DeleteMapping("/sessions/{id}")
    public MindfulnessSession delete(HttpServletRequest request, @PathVariable String id) {
        return service.delete(auth.resolve(request).uid(), id, LocaleSupport.code(request));
    }
}
