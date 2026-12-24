package com.anugerahahmadfachrurochim.backendfitsense.controller;

import com.anugerahahmadfachrurochim.backendfitsense.http.AuthContextResolver;
import com.anugerahahmadfachrurochim.backendfitsense.models.AuthContext;
import com.anugerahahmadfachrurochim.backendfitsense.models.AuthEventInput;
import com.anugerahahmadfachrurochim.backendfitsense.services.AuthEventService;
import com.anugerahahmadfachrurochim.backendfitsense.utils.ClientIp;
import com.anugerahahmadfachrurochim.backendfitsense.utils.LocaleSupport;
import jakarta.servlet.http.HttpServletRequest;
import java.util.Map;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

/** Lets the client announce a sign-in or sign-out for Discord monitoring. */
@RestController
@RequestMapping("/api/auth-events")
public class AuthEventController {

    private final AuthEventService service;
    private final AuthContextResolver auth;

    public AuthEventController(AuthEventService service, AuthContextResolver auth) {
        this.service = service;
        this.auth = auth;
    }

    @PostMapping
    public Map<String, Object> create(
            HttpServletRequest request, @RequestBody AuthEventInput input) {
        AuthContext context = auth.resolve(request);
        return service.handle(
                context,
                input,
                ClientIp.resolve(request),
                LocaleSupport.code(request));
    }
}
