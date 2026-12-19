package com.anugerahahmadfachrurochim.backendfitsense.properties;

import org.springframework.boot.context.properties.ConfigurationProperties;

@ConfigurationProperties(prefix = "fitsense.activity-sync")
public record ActivitySyncProperties(
        String clientId, String clientSecret, String redirectUri) {
}
