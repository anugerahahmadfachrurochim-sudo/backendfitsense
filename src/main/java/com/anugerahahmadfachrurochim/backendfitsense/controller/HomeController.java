package com.anugerahahmadfachrurochim.backendfitsense.controller;

import com.anugerahahmadfachrurochim.backendfitsense.models.HomeResponse;
import com.anugerahahmadfachrurochim.backendfitsense.services.HomeService;
import com.anugerahahmadfachrurochim.backendfitsense.utils.LocaleSupport;
import com.anugerahahmadfachrurochim.backendfitsense.http.AuthContextResolver;
import jakarta.servlet.http.HttpServletRequest;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/api/home")
public class HomeController {

    private final HomeService service;
    private final AuthContextResolver auth;

    public HomeController(HomeService service, AuthContextResolver auth) {
        this.service = service;
        this.auth = auth;
    }

    @GetMapping
    public HomeResponse show(HttpServletRequest request) {
        return service.show(auth.resolve(request).uid(), LocaleSupport.code(request));
    }
}
