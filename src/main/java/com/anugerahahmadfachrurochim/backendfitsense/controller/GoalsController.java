package com.anugerahahmadfachrurochim.backendfitsense.controller;

import com.anugerahahmadfachrurochim.backendfitsense.models.GoalsInput;
import com.anugerahahmadfachrurochim.backendfitsense.models.UserGoals;
import com.anugerahahmadfachrurochim.backendfitsense.services.GoalsService;
import com.anugerahahmadfachrurochim.backendfitsense.utils.LocaleSupport;
import com.anugerahahmadfachrurochim.backendfitsense.http.AuthContextResolver;
import jakarta.servlet.http.HttpServletRequest;
import java.util.List;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/api/goals")
public class GoalsController {

    private final GoalsService service;
    private final AuthContextResolver auth;

    public GoalsController(GoalsService service, AuthContextResolver auth) {
        this.service = service;
        this.auth = auth;
    }

    @GetMapping
    public UserGoals show(HttpServletRequest request) {
        return service.show(auth.resolve(request).uid());
    }

    @GetMapping("/history")
    public List<UserGoals> history(HttpServletRequest request) {
        return service.history(auth.resolve(request).uid());
    }

    @PutMapping
    public UserGoals update(HttpServletRequest request, @RequestBody GoalsInput input) {
        return service.update(
                auth.resolve(request).uid(), input, LocaleSupport.code(request));
    }
}
