package com.fitsense.api.health;

import com.fitsense.api.config.FitsenseProperties;
import java.util.LinkedHashMap;
import java.util.Map;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
public class HealthController {

    private final String version;

    public HealthController(FitsenseProperties properties) {
        this.version = properties.version();
    }

    @GetMapping("/health")
    public Map<String, Object> health() {
        Map<String, Object> body = new LinkedHashMap<>();
        body.put("status", "ok");
        body.put("service", "fitsense-backend");
        body.put("version", version);
        return body;
    }

    @GetMapping("/version")
    public Map<String, Object> version() {
        Map<String, Object> body = new LinkedHashMap<>();
        body.put("framework", "spring-boot");
        body.put("version", org.springframework.boot.SpringBootVersion.getVersion());
        return body;
    }
}
