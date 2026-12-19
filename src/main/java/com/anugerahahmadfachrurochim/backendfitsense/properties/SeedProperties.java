package com.anugerahahmadfachrurochim.backendfitsense.properties;

import org.springframework.boot.context.properties.ConfigurationProperties;

@ConfigurationProperties(prefix = "fitsense.seed")
public record SeedProperties(boolean enabled) {
}
