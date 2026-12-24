package com.anugerahahmadfachrurochim.backendfitsense.services;

import com.anugerahahmadfachrurochim.backendfitsense.properties.DiscordProperties;

import java.net.URI;
import java.time.Instant;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.http.MediaType;
import org.springframework.http.client.SimpleClientHttpRequestFactory;
import org.springframework.stereotype.Component;
import org.springframework.web.client.RestClient;

/**
 * Posts FitSense server events to the backend Discord channel.
 *
 * <p>The webhook URL is a secret supplied through configuration/env and is
 * never hardcoded. Delivery failures are logged and swallowed so monitoring
 * never breaks a request or a background job.
 */
@Component
public class DiscordNotifier {

    private static final Logger LOG = LoggerFactory.getLogger(DiscordNotifier.class);

    private static final int COLOR_INFO = 0x5865F2;
    private static final int COLOR_SUCCESS = 0x2ECC71;
    private static final int COLOR_WARNING = 0xF1C40F;
    private static final int COLOR_ERROR = 0xE74C3C;
    private static final String FOOTER_TEXT = "FitSense Backend • Spring Boot";

    private final RestClient restClient;
    private final String webhookUrl;
    private final String signInWebhookUrl;
    private final String signOutWebhookUrl;
    private final String username;

    public DiscordNotifier(DiscordProperties properties) {
        SimpleClientHttpRequestFactory factory = new SimpleClientHttpRequestFactory();
        int timeoutMillis = (int) properties.timeout().toMillis();
        factory.setConnectTimeout(timeoutMillis);
        factory.setReadTimeout(timeoutMillis);
        this.restClient = RestClient.builder()
                .requestFactory(factory)
                .build();
        this.webhookUrl = properties.webhookUrl();
        this.signInWebhookUrl = properties.signInWebhookUrl();
        this.signOutWebhookUrl = properties.signOutWebhookUrl();
        this.username = properties.username();
    }

    public boolean configured() {
        return !webhookUrl.isBlank();
    }

    /** Announce a successful Google sign-in on its own channel. */
    public boolean notifySignIn(
            String email,
            String displayName,
            String fullName,
            String username,
            String uid,
            String ipAddress) {
        String account = firstNonBlank(displayName, fullName, email);
        String id = blankToDash(uid);
        return deliver(
                signInWebhookUrl,
                "Pengguna masuk / User signed in",
                "Masuk dengan Google (Firebase): " + account + " [" + id + "].\n"
                        + "Signed in with Google (Firebase): " + account + " [" + id + "].",
                "success",
                authFields(email, displayName, fullName, username, ipAddress));
    }

    /** Announce a sign-out on its own channel. */
    public boolean notifySignOut(
            String email,
            String displayName,
            String fullName,
            String username,
            String uid,
            String ipAddress) {
        String account = firstNonBlank(displayName, fullName, email);
        String id = blankToDash(uid);
        return deliver(
                signOutWebhookUrl,
                "Pengguna keluar / User signed out",
                "Keluar dari akun Google (Firebase): " + account + " [" + id + "].\n"
                        + "Signed out of Google (Firebase): " + account + " [" + id + "].",
                "warning",
                authFields(email, displayName, fullName, username, ipAddress));
    }

    private static List<Field> authFields(
            String email,
            String displayName,
            String fullName,
            String username,
            String ipAddress) {
        return List.of(
                Field.of("Account Google", blankToDash(displayName)),
                Field.of("Full Name", blankToDash(fullName)),
                Field.of("Username", blankToDash(username)),
                Field.of("Email", blankToDash(email)),
                Field.of("IP Address", blankToDash(ipAddress)));
    }

    private static String firstNonBlank(String... values) {
        for (String value : values) {
            if (value != null && !value.isBlank()) return value.trim();
        }
        return "-";
    }

    private static String blankToDash(String value) {
        return value == null || value.isBlank() ? "-" : value.trim();
    }

    /** Announce that the backend finished starting on its fixed port. */
    public boolean notifyStartup(String port, String version) {
        return send(
                "Backend FitSense aktif / FitSense backend online",
                "Layanan backend FitSense berjalan di port " + port
                        + " (versi " + version + ").\n"
                        + "The FitSense backend service is running on port " + port
                        + " (version " + version + ").",
                "success",
                List.of(
                        Field.of("Service", "fitsense-backend"),
                        Field.of("Port", port)));
    }

    /** Report an in-app notification that was actually inserted for a user. */
    public boolean notifyNotification(
            String category,
            String title,
            String titleEn,
            String body,
            String bodyEn,
            String route) {
        String level = "health".equalsIgnoreCase(category) ? "warning" : "info";
        StringBuilder description = new StringBuilder();
        description.append(title == null ? "" : title);
        if (titleEn != null && !titleEn.isBlank()) {
            description.append(" / ").append(titleEn);
        }
        if (body != null && !body.isBlank()) {
            description.append('\n').append(body);
        }
        if (bodyEn != null && !bodyEn.isBlank()) {
            description.append('\n').append(bodyEn);
        }
        return send(
                "Notifikasi FitSense baru / New FitSense notification",
                description.toString(),
                level,
                List.of(
                        Field.of("Kategori / Category", category == null ? "general" : category),
                        Field.of("Rute / Route", route == null || route.isBlank() ? "-" : route)));
    }

    /**
     * Deliver one embed. Returns false when the webhook is not configured or
     * Discord rejects the message; never throws.
     */
    public boolean send(String title, String description, String level, List<Field> fields) {
        return deliver(webhookUrl, title, description, level, fields);
    }

    private boolean deliver(
            String url, String title, String description, String level, List<Field> fields) {
        if (url == null || url.isBlank()) {
            LOG.debug("Discord webhook not configured; skipping: {}", title);
            return false;
        }
        try {
            restClient.post()
                    .uri(URI.create(url))
                    .contentType(MediaType.APPLICATION_JSON)
                    .body(buildPayload(title, description, level, fields))
                    .retrieve()
                    .toBodilessEntity();
            LOG.info("Discord notification sent: {}", title);
            return true;
        } catch (RuntimeException exception) {
            LOG.warn("Discord webhook delivery failed: {}", exception.getMessage());
            return false;
        }
    }

    Map<String, Object> buildPayload(
            String title, String description, String level, List<Field> fields) {
        List<Map<String, Object>> embedFields = new ArrayList<>();
        for (Field field : fields == null ? List.<Field>of() : fields) {
            Map<String, Object> value = new LinkedHashMap<>();
            value.put("name", clip(field.name(), 256));
            value.put("value", clip(field.value(), 1024));
            value.put("inline", field.inline());
            embedFields.add(value);
        }
        Map<String, Object> embed = new LinkedHashMap<>();
        embed.put("title", clip(title, 256));
        embed.put("description", clip(description, 4096));
        embed.put("color", color(level));
        embed.put("timestamp", Instant.now().toString());
        embed.put("footer", Map.of("text", FOOTER_TEXT));
        if (!embedFields.isEmpty()) {
            embed.put("fields", embedFields);
        }
        Map<String, Object> payload = new LinkedHashMap<>();
        payload.put("username", username);
        payload.put("allowed_mentions", Map.of("parse", List.of()));
        payload.put("embeds", List.of(embed));
        return payload;
    }

    private static int color(String level) {
        if (level == null) {
            return COLOR_INFO;
        }
        return switch (level) {
            case "success" -> COLOR_SUCCESS;
            case "warning" -> COLOR_WARNING;
            case "error" -> COLOR_ERROR;
            default -> COLOR_INFO;
        };
    }

    private static String clip(String value, int limit) {
        String text = value == null ? "" : value;
        return text.length() <= limit ? text : text.substring(0, limit - 1) + "…";
    }

    /** A single embed field; {@code inline} mirrors Discord's layout flag. */
    public record Field(String name, String value, boolean inline) {

        public static Field of(String name, String value) {
            return new Field(name, value, true);
        }

        public static Field of(String name, String value, boolean inline) {
            return new Field(name, value, inline);
        }
    }
}
