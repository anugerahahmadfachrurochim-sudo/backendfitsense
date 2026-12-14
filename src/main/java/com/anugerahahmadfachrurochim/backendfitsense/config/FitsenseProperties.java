package com.anugerahahmadfachrurochim.backendfitsense.config;

import org.springframework.boot.context.properties.ConfigurationProperties;

@ConfigurationProperties(prefix = "fitsense")
public record FitsenseProperties(
        String version,
        FirebaseProperties firebase,
        ActivitySyncProperties activitySync,
        SeedProperties seed) {}
