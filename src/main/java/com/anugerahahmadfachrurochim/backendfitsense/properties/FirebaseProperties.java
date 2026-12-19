package com.anugerahahmadfachrurochim.backendfitsense.properties;

import org.springframework.boot.context.properties.ConfigurationProperties;

@ConfigurationProperties(prefix = "fitsense.firebase")
public record FirebaseProperties(
        String projectId,
        String jwksUrl,
        String issuer,
        boolean authSkipVerification,
        String authDevUid) {
}
