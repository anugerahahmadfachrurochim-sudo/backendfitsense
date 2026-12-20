package com.anugerahahmadfachrurochim.backendfitsense.controller;

import com.anugerahahmadfachrurochim.backendfitsense.http.AuthContextResolver;
import com.anugerahahmadfachrurochim.backendfitsense.models.Notification;
import com.anugerahahmadfachrurochim.backendfitsense.services.NotificationService;
import com.anugerahahmadfachrurochim.backendfitsense.utils.LocaleSupport;
import jakarta.servlet.http.HttpServletRequest;
import java.util.Map;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/api/notifications")
public class NotificationController {

    private final NotificationService service;
    private final AuthContextResolver auth;

    public NotificationController(NotificationService service, AuthContextResolver auth) {
        this.service = service;
        this.auth = auth;
    }

    @GetMapping
    public Map<String, Object> list(
            HttpServletRequest request,
            @RequestParam(defaultValue = "false") boolean unreadOnly) {
        return service.list(
                auth.resolve(request).uid(), unreadOnly, LocaleSupport.code(request));
    }

    @GetMapping("/{id}")
    public Notification detail(HttpServletRequest request, @PathVariable String id) {
        return service.detail(
                auth.resolve(request).uid(), id, LocaleSupport.code(request));
    }

    @PutMapping("/{id}/read")
    public Notification markRead(HttpServletRequest request, @PathVariable String id) {
        return service.markRead(
                auth.resolve(request).uid(), id, LocaleSupport.code(request));
    }

    @PutMapping("/read-all")
    public Map<String, Object> markAllRead(HttpServletRequest request) {
        int updated = service.markAllRead(auth.resolve(request).uid());
        return Map.of("updated", updated);
    }

    @DeleteMapping("/{id}")
    public Notification delete(HttpServletRequest request, @PathVariable String id) {
        return service.delete(
                auth.resolve(request).uid(), id, LocaleSupport.code(request));
    }
}

