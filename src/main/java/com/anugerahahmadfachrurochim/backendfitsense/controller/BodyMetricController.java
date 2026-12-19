package com.anugerahahmadfachrurochim.backendfitsense.controller;

import com.anugerahahmadfachrurochim.backendfitsense.models.BodyMetric;
import com.anugerahahmadfachrurochim.backendfitsense.models.BodyMetricInput;
import com.anugerahahmadfachrurochim.backendfitsense.models.BodyMetricUpdateInput;
import com.anugerahahmadfachrurochim.backendfitsense.models.BodyMetricsResponse;
import com.anugerahahmadfachrurochim.backendfitsense.services.BodyMetricService;
import com.anugerahahmadfachrurochim.backendfitsense.utils.LocaleSupport;
import com.anugerahahmadfachrurochim.backendfitsense.http.AuthContextResolver;
import jakarta.servlet.http.HttpServletRequest;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/api/body-metrics")
public class BodyMetricController {

    private final BodyMetricService service;
    private final AuthContextResolver auth;

    public BodyMetricController(BodyMetricService service, AuthContextResolver auth) {
        this.service = service;
        this.auth = auth;
    }

    @GetMapping
    public BodyMetricsResponse index(HttpServletRequest request) {
        return service.index(auth.resolve(request).uid());
    }

    @PostMapping
    public BodyMetric store(HttpServletRequest request, @RequestBody BodyMetricInput input) {
        return service.store(auth.resolve(request).uid(), input, LocaleSupport.code(request));
    }

    @PutMapping("/{id}")
    public BodyMetric update(
            HttpServletRequest request,
            @PathVariable String id,
            @RequestBody BodyMetricUpdateInput input) {
        return service.update(
                auth.resolve(request).uid(), id, input, LocaleSupport.code(request));
    }

    @DeleteMapping("/{id}")
    public BodyMetric delete(HttpServletRequest request, @PathVariable String id) {
        return service.delete(auth.resolve(request).uid(), id, LocaleSupport.code(request));
    }
}
