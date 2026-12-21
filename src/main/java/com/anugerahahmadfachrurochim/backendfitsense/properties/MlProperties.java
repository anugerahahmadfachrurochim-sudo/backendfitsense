package com.anugerahahmadfachrurochim.backendfitsense.properties;

import java.time.Duration;

import org.springframework.boot.context.properties.ConfigurationProperties;

@ConfigurationProperties(prefix = "fitsense.ml")
public record MlProperties(String baseUrl, Duration timeout, String apiKey) {
}
