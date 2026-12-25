package com.anugerahahmadfachrurochim.backendfitsense.controller;

import com.anugerahahmadfachrurochim.backendfitsense.http.AuthContextResolver;
import com.anugerahahmadfachrurochim.backendfitsense.models.UserBodyProfile;
import com.anugerahahmadfachrurochim.backendfitsense.models.UserBodyProfileInput;
import com.anugerahahmadfachrurochim.backendfitsense.services.UserBodyProfileService;
import com.anugerahahmadfachrurochim.backendfitsense.utils.LocaleSupport;
import jakarta.servlet.http.HttpServletRequest;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/api/body-profile")
public class UserBodyProfileController {

    private final UserBodyProfileService service;
    private final AuthContextResolver auth;

    public UserBodyProfileController(UserBodyProfileService service, AuthContextResolver auth) {
        this.service = service;
        this.auth = auth;
    }

    @GetMapping
    public UserBodyProfile show(HttpServletRequest request) {
        return service.show(
                auth.resolve(request).uid(), LocaleSupport.code(request));
    }

    @PutMapping
    public UserBodyProfile save(
            HttpServletRequest request, @RequestBody UserBodyProfileInput input) {
        return service.save(
                auth.resolve(request).uid(), input, LocaleSupport.code(request));
    }
}
