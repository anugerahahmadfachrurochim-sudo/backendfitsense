package com.anugerahahmadfachrurochim.backendfitsense.body;

import com.anugerahahmadfachrurochim.backendfitsense.http.AuthContextResolver;
import com.anugerahahmadfachrurochim.backendfitsense.localization.LocaleSupport;
import jakarta.servlet.http.HttpServletRequest;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/api/v1/body-metrics")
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
}
