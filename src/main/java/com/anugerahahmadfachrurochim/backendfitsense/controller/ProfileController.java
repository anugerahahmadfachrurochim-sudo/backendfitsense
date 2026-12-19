package com.anugerahahmadfachrurochim.backendfitsense.controller;

import com.anugerahahmadfachrurochim.backendfitsense.models.ProfilePayload;
import com.anugerahahmadfachrurochim.backendfitsense.models.User;
import com.anugerahahmadfachrurochim.backendfitsense.services.ProfileService;
import com.anugerahahmadfachrurochim.backendfitsense.utils.LocaleSupport;
import com.anugerahahmadfachrurochim.backendfitsense.http.ApiException;
import com.anugerahahmadfachrurochim.backendfitsense.http.AuthContextResolver;
import com.anugerahahmadfachrurochim.backendfitsense.localization.Messages;
import jakarta.servlet.http.HttpServletRequest;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestHeader;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController("fitsenseProfileController")
@RequestMapping("/api/users")
public class ProfileController {

    private final ProfileService service;
    private final AuthContextResolver auth;
    private final Messages messages;

    public ProfileController(
            ProfileService service, AuthContextResolver auth, Messages messages) {
        this.service = service;
        this.auth = auth;
        this.messages = messages;
    }

    @GetMapping("/me")
    public User show(HttpServletRequest request) {
        return service.find(auth.resolve(request))
                .orElseThrow(() -> ApiException.notFound(
                        messages.get("not_found_user", request)));
    }

    @PutMapping("/me")
    public ResponseEntity<?> upsert(
            HttpServletRequest request,
            @RequestBody ProfilePayload payload,
            @RequestHeader(value = "Idempotency-Key", required = false) String idempotencyKey) {
        return service.upsert(
                auth.resolve(request), payload, idempotencyKey, LocaleSupport.code(request));
    }
}
