package com.fitsense.api.profile;

import com.fitsense.api.http.AuthContextResolver;
import com.fitsense.api.localization.LocaleSupport;
import com.fitsense.api.localization.Messages;
import jakarta.servlet.http.HttpServletRequest;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestHeader;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/api/v1/users")
public class ProfileController {

    private final ProfileService service;
    private final AuthContextResolver auth;

    public ProfileController(ProfileService service, AuthContextResolver auth) {
        this.service = service;
        this.auth = auth;
    }

    @GetMapping("/me")
    public User show(HttpServletRequest request) {
        return service.show(auth.resolve(request), LocaleSupport.code(request));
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
