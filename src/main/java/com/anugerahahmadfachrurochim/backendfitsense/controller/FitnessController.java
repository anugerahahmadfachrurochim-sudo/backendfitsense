package com.anugerahahmadfachrurochim.backendfitsense.controller;

import com.anugerahahmadfachrurochim.backendfitsense.http.AuthContextResolver;
import com.anugerahahmadfachrurochim.backendfitsense.models.FitnessOverview;
import com.anugerahahmadfachrurochim.backendfitsense.services.FitnessService;
import com.anugerahahmadfachrurochim.backendfitsense.utils.LocaleSupport;
import jakarta.servlet.http.HttpServletRequest;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/api/fitness")
public class FitnessController {

    private final FitnessService service;
    private final AuthContextResolver auth;

    public FitnessController(FitnessService service, AuthContextResolver auth) {
        this.service = service;
        this.auth = auth;
    }

    @GetMapping("/overview")
    public FitnessOverview overview(HttpServletRequest request) {
        return service.overview(
                auth.resolve(request).uid(), LocaleSupport.code(request));
    }
}
