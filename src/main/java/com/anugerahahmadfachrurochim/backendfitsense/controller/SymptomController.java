package com.anugerahahmadfachrurochim.backendfitsense.controller;

import com.anugerahahmadfachrurochim.backendfitsense.models.SymptomCheckResponse;
import com.anugerahahmadfachrurochim.backendfitsense.models.SymptomInput;
import com.anugerahahmadfachrurochim.backendfitsense.services.SymptomService;
import com.anugerahahmadfachrurochim.backendfitsense.utils.LocaleSupport;
import com.anugerahahmadfachrurochim.backendfitsense.http.AuthContextResolver;
import jakarta.servlet.http.HttpServletRequest;

import java.util.Map;

import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/api/health/symptoms")
public class SymptomController {

    private final SymptomService service;
    private final AuthContextResolver auth;

    public SymptomController(SymptomService service, AuthContextResolver auth) {
        this.service = service;
        this.auth = auth;
    }

    @GetMapping("/catalog")
    public Map<String, Object> catalog(HttpServletRequest request) {
        return service.catalog(LocaleSupport.code(request));
    }

    @PostMapping("/check")
    public SymptomCheckResponse check(
            HttpServletRequest request, @RequestBody SymptomInput input) {
        return service.check(
                auth.resolve(request).uid(), input, LocaleSupport.code(request));
    }

    @GetMapping("/history")
    public Map<String, Object> history(HttpServletRequest request) {
        return service.history(auth.resolve(request).uid());
    }
}
