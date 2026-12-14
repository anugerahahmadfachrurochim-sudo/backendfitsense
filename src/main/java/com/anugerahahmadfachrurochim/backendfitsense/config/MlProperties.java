package com.anugerahahmadfachrurochim.backendfitsense.config;

import java.time.Duration;
import org.springframework.boot.context.properties.ConfigurationProperties;

@ConfigurationProperties(prefix = "fitsense.ml")
public record MlProperties(String baseUrl, Duration timeout) {}
