package com.anugerahahmadfachrurochim.backendfitsense.controller;

import com.anugerahahmadfachrurochim.backendfitsense.http.AuthContextResolver;
import com.anugerahahmadfachrurochim.backendfitsense.models.UserSession;
import com.anugerahahmadfachrurochim.backendfitsense.services.SessionService;
import com.anugerahahmadfachrurochim.backendfitsense.utils.LocaleSupport;
import jakarta.servlet.http.HttpServletRequest;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

/** Device sessions shown on the private-device and secure-session pages. */
@RestController
@RequestMapping("/api/sessions")
public class SessionController {

    private final SessionService service;
    private final AuthContextResolver auth;

    public SessionController(SessionService service, AuthContextResolver auth) {
        this.service = service;
        this.auth = auth;
    }

    /** Registers this device or refreshes its heartbeat. */
    @PostMapping
    public UserSession touch(
            HttpServletRequest request, @RequestBody Map<String, Object> body) {
        return service.touch(
                auth.resolve(request).uid(),
                text(body.get("deviceId")),
                text(body.get("deviceName")),
                text(body.get("platform")),
                request.getRemoteAddr(),
                LocaleSupport.code(request));
    }

    @GetMapping
    public Map<String, Object> list(HttpServletRequest request) {
        List<UserSession> items = service.list(auth.resolve(request).uid());
        Map<String, Object> response = new LinkedHashMap<>();
        response.put("items", items);
        return response;
    }

    @DeleteMapping("/{id}")
    public UserSession revoke(HttpServletRequest request, @PathVariable String id) {
        return service.revoke(
                auth.resolve(request).uid(), id, LocaleSupport.code(request));
    }

    private static String text(Object value) {
        return value == null ? "" : value.toString();
    }
}
