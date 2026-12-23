package com.anugerahahmadfachrurochim.backendfitsense.properties;

import java.time.Duration;

import org.springframework.boot.context.properties.ConfigurationProperties;

/** Tunables for outbound Discord webhook notifications. */
@ConfigurationProperties(prefix = "fitsense.discord")
public record DiscordProperties(String webhookUrl, String username, Duration timeout) {

    private static final String DEFAULT_USERNAME = "FitSense Backend";
    private static final Duration DEFAULT_TIMEOUT = Duration.ofSeconds(5);

    public DiscordProperties {
        webhookUrl = webhookUrl == null ? "" : webhookUrl.trim();
        username = username == null || username.isBlank()
                ? DEFAULT_USERNAME
                : username.trim();
        timeout = timeout == null || timeout.isZero() || timeout.isNegative()
                ? DEFAULT_TIMEOUT
                : timeout;
    }

    /** True when a webhook URL is configured; otherwise notifications are skipped. */
    public boolean configured() {
        return !webhookUrl.isBlank();
    }
}
