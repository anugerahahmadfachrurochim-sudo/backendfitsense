package com.anugerahahmadfachrurochim.backendfitsense.home;

import com.anugerahahmadfachrurochim.backendfitsense.http.AuthContextResolver;
import com.anugerahahmadfachrurochim.backendfitsense.localization.LocaleSupport;
import jakarta.servlet.http.HttpServletRequest;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/api/v1/home")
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
