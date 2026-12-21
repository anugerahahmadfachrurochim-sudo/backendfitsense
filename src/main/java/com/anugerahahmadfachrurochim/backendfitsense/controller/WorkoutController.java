package com.anugerahahmadfachrurochim.backendfitsense.controller;

import com.anugerahahmadfachrurochim.backendfitsense.http.AuthContextResolver;
import com.anugerahahmadfachrurochim.backendfitsense.models.WorkoutOverview;
import com.anugerahahmadfachrurochim.backendfitsense.models.WorkoutSessionInput;
import com.anugerahahmadfachrurochim.backendfitsense.services.WorkoutService;
import com.anugerahahmadfachrurochim.backendfitsense.utils.LocaleSupport;
import jakarta.servlet.http.HttpServletRequest;
import java.util.Map;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestHeader;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/api/workouts")
public class WorkoutController {

    private final WorkoutService service;
    private final AuthContextResolver auth;

    public WorkoutController(WorkoutService service, AuthContextResolver auth) {
        this.service = service;
        this.auth = auth;
    }

    @GetMapping("/overview")
    public WorkoutOverview overview(
            HttpServletRequest request,
            @RequestParam(required = false) String category) {
        return service.overview(
                auth.resolve(request).uid(), LocaleSupport.code(request), category);
    }

    @GetMapping("/sessions")
    public Map<String, Object> sessions(HttpServletRequest request) {
        return service.sessions(
                auth.resolve(request).uid(), LocaleSupport.code(request));
    }

    @PostMapping("/sessions")
    public Object saveSession(
            HttpServletRequest request,
            @RequestBody WorkoutSessionInput input,
            @RequestHeader(value = "Idempotency-Key", required = false) String idempotencyKey) {
        return service.saveSession(
                auth.resolve(request).uid(),
                input,
                idempotencyKey,
                LocaleSupport.code(request));
    }
}
