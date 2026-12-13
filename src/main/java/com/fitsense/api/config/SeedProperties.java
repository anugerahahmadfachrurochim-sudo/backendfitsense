package com.fitsense.api.config;

import org.springframework.boot.context.properties.ConfigurationProperties;

@ConfigurationProperties(prefix = "fitsense.seed")
public record SeedProperties(boolean enabled) {}
