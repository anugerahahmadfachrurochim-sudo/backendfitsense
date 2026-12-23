package com.anugerahahmadfachrurochim.backendfitsense.properties;

import java.time.Duration;

import org.springframework.boot.context.properties.ConfigurationProperties;

/** Tunables for outbound Discord webhook notifications. */
@ConfigurationProperties(prefix = "fitsense.discord")
public record DiscordProperties(
        String webhookUrl,
        String signInWebhookUrl,
        String signOutWebhookUrl,
        String username,
        Duration timeout) {

    private static final String DEFAULT_USERNAME = "FitSense Backend";
    private static final Duration DEFAULT_TIMEOUT = Duration.ofSeconds(5);

    public DiscordProperties {
        webhookUrl = normalize(webhookUrl);
        signInWebhookUrl = normalize(signInWebhookUrl);
        signOutWebhookUrl = normalize(signOutWebhookUrl);
        username = username == null || username.isBlank()
                ? DEFAULT_USERNAME
                : username.trim();
        timeout = timeout == null || timeout.isZero() || timeout.isNegative()
                ? DEFAULT_TIMEOUT
                : timeout;
    }

    private static String normalize(String value) {
        return value == null ? "" : value.trim();
    }

    /** True when the general webhook URL is configured. */
    public boolean configured() {
        return !webhookUrl.isBlank();
    }

    /** True when Google sign-ins should be announced. */
    public boolean configuredSignIn() {
        return !signInWebhookUrl.isBlank();
    }

    /** True when sign-outs should be announced. */
    public boolean configuredSignOut() {
        return !signOutWebhookUrl.isBlank();
    }
}
