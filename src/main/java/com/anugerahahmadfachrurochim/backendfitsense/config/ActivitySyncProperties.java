package com.anugerahahmadfachrurochim.backendfitsense.config;

import org.springframework.boot.context.properties.ConfigurationProperties;

@ConfigurationProperties(prefix = "fitsense.activity-sync")
public record ActivitySyncProperties(
        String clientId, String clientSecret, String redirectUri) {}
