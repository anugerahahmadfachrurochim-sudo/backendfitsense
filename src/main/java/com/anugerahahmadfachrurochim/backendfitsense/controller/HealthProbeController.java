package com.anugerahahmadfachrurochim.backendfitsense.controller;

import com.anugerahahmadfachrurochim.backendfitsense.properties.FitsenseProperties;


import java.util.LinkedHashMap;
import java.util.Map;

import org.springframework.boot.SpringBootVersion;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RestController;

/**
 * Unauthenticated liveness/version probe used by deployment checks.
 */
@RestController
public class HealthProbeController {

    private final FitsenseProperties properties;

    public HealthProbeController(FitsenseProperties properties) {
        this.properties = properties;
    }

    @GetMapping("/health")
    public Map<String, Object> health() {
        Map<String, Object> body = new LinkedHashMap<>();
        body.put("status", "ok");
        body.put("service", "backendfitsense");
        body.put("version", properties.version());
        return body;
    }

    @GetMapping("/version")
    public Map<String, Object> version() {
        Map<String, Object> body = new LinkedHashMap<>();
        body.put("framework", "spring-boot");
        body.put("version", SpringBootVersion.getVersion());
        return body;
    }
}
