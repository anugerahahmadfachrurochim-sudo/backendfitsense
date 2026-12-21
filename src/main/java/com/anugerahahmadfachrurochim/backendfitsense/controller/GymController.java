package com.anugerahahmadfachrurochim.backendfitsense.controller;

import com.anugerahahmadfachrurochim.backendfitsense.http.AuthContextResolver;
import com.anugerahahmadfachrurochim.backendfitsense.models.GymOverview;
import com.anugerahahmadfachrurochim.backendfitsense.services.GymService;
import com.anugerahahmadfachrurochim.backendfitsense.utils.LocaleSupport;
import jakarta.servlet.http.HttpServletRequest;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/api/gym")
public class GymController {

    private final GymService service;
    private final AuthContextResolver auth;

    public GymController(GymService service, AuthContextResolver auth) {
        this.service = service;
        this.auth = auth;
    }

    @GetMapping("/overview")
    public GymOverview overview(HttpServletRequest request) {
        return service.overview(
                auth.resolve(request).uid(), LocaleSupport.code(request));
    }
}
