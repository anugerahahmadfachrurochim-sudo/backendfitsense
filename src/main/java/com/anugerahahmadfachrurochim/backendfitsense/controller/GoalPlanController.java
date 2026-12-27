package com.anugerahahmadfachrurochim.backendfitsense.controller;

import com.anugerahahmadfachrurochim.backendfitsense.http.AuthContextResolver;
import com.anugerahahmadfachrurochim.backendfitsense.services.GoalPlanService;
import com.anugerahahmadfachrurochim.backendfitsense.utils.LocaleSupport;
import jakarta.servlet.http.HttpServletRequest;
import java.util.Map;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/api/goals/plans")
public class GoalPlanController {

    private final GoalPlanService service;
    private final AuthContextResolver auth;

    public GoalPlanController(GoalPlanService service, AuthContextResolver auth) {
        this.service = service;
        this.auth = auth;
    }

    @GetMapping("/{goal}")
    public Map<String, Object> get(HttpServletRequest request, @PathVariable String goal) {
        return service.get(auth.resolve(request).uid(), goal, LocaleSupport.code(request));
    }

    @GetMapping("/recommended")
    public Map<String, Object> recommended(HttpServletRequest request) {
        return service.getRecommended(auth.resolve(request).uid(), LocaleSupport.code(request));
    }

    @GetMapping("/{goal}/progress")
    public Map<String, Object> progress(HttpServletRequest request, @PathVariable String goal) {
        return service.getProgress(auth.resolve(request).uid(), goal, LocaleSupport.code(request));
    }

    @PutMapping("/{goal}/steps/{stepId}")
    public Map<String, Object> updateStep(
            HttpServletRequest request,
            @PathVariable String goal,
            @PathVariable String stepId,
            @RequestBody Map<String, Object> body) {
        return service.updateStep(
                auth.resolve(request).uid(),
                goal,
                stepId,
                Boolean.TRUE.equals(body.get("completed")),
                LocaleSupport.code(request));
    }
}
