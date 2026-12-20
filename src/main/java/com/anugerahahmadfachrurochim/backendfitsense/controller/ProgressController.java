package com.anugerahahmadfachrurochim.backendfitsense.controller;

import com.anugerahahmadfachrurochim.backendfitsense.http.AuthContextResolver;
import com.anugerahahmadfachrurochim.backendfitsense.models.ProgressOverview;
import com.anugerahahmadfachrurochim.backendfitsense.services.ProgressService;
import com.anugerahahmadfachrurochim.backendfitsense.utils.LocaleSupport;
import jakarta.servlet.http.HttpServletRequest;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/api/progress")
public class ProgressController {

    private final ProgressService service;
    private final AuthContextResolver auth;

    public ProgressController(ProgressService service, AuthContextResolver auth) {
        this.service = service;
        this.auth = auth;
    }

    @GetMapping("/overview")
    public ProgressOverview overview(
            HttpServletRequest request, @RequestParam(required = false) Integer weeks) {
        return service.overview(
                auth.resolve(request).uid(), weeks, LocaleSupport.code(request));
    }
}
