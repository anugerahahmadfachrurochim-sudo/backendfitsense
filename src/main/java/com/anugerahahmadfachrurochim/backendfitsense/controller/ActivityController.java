package com.anugerahahmadfachrurochim.backendfitsense.controller;

import com.anugerahahmadfachrurochim.backendfitsense.http.AuthContextResolver;
import com.anugerahahmadfachrurochim.backendfitsense.utils.LocaleSupport;
import com.anugerahahmadfachrurochim.backendfitsense.models.ActivityOverview;
import com.anugerahahmadfachrurochim.backendfitsense.models.ActivityPayload;
import com.anugerahahmadfachrurochim.backendfitsense.services.ActivityService;
import jakarta.servlet.http.HttpServletRequest;
import java.util.Map;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestHeader;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/api/activity")
public class ActivityController {

    private final ActivityService service;
    private final AuthContextResolver auth;

    public ActivityController(ActivityService service, AuthContextResolver auth) {
        this.service = service;
        this.auth = auth;
    }

    @GetMapping("/overview")
    public ActivityOverview overview(
            HttpServletRequest request,
            @RequestParam(required = false) String from,
            @RequestParam(required = false) String to) {
        return service.overview(auth.resolve(request).uid(), from, to);
    }

    @PostMapping
    public Object create(
            HttpServletRequest request,
            @RequestBody ActivityPayload payload,
            @RequestHeader(value = "Idempotency-Key", required = false) String idempotencyKey) {
        return service.create(
                auth.resolve(request).uid(),
                payload,
                idempotencyKey,
                LocaleSupport.code(request));
    }

    @DeleteMapping("/{id}")
    public Map<String, Object> delete(
            HttpServletRequest request, @PathVariable String id) {
        service.delete(auth.resolve(request).uid(), id);
        return Map.of("deleted", true);
    }
}
