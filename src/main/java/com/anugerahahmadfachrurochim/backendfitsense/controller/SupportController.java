package com.anugerahahmadfachrurochim.backendfitsense.controller;

import com.anugerahahmadfachrurochim.backendfitsense.http.AuthContextResolver;
import com.anugerahahmadfachrurochim.backendfitsense.models.SupportRequest;
import com.anugerahahmadfachrurochim.backendfitsense.models.SupportRequestInput;
import com.anugerahahmadfachrurochim.backendfitsense.services.SupportRequestService;
import com.anugerahahmadfachrurochim.backendfitsense.utils.LocaleSupport;
import jakarta.servlet.http.HttpServletRequest;
import java.util.Map;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/api/support")
public class SupportController {

    private final SupportRequestService service;
    private final AuthContextResolver auth;

    public SupportController(SupportRequestService service, AuthContextResolver auth) {
        this.service = service;
        this.auth = auth;
    }

    @PostMapping
    public SupportRequest create(
            HttpServletRequest request, @RequestBody SupportRequestInput input) {
        return service.create(
                auth.resolve(request).uid(), input, LocaleSupport.code(request));
    }

    @GetMapping
    public Map<String, Object> list(HttpServletRequest request) {
        return service.list(auth.resolve(request).uid());
    }
}
