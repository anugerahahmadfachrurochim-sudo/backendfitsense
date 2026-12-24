package com.anugerahahmadfachrurochim.backendfitsense.services;

import com.anugerahahmadfachrurochim.backendfitsense.localization.Messages;
import com.anugerahahmadfachrurochim.backendfitsense.properties.DiscordProperties;
import com.anugerahahmadfachrurochim.backendfitsense.repositories.NotificationRepository;
import com.sun.net.httpserver.HttpServer;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertTrue;
import static org.mockito.Mockito.mock;
import static org.mockito.Mockito.times;
import static org.mockito.Mockito.verify;
import static org.mockito.Mockito.verifyNoMoreInteractions;
import static org.mockito.Mockito.when;

import java.io.IOException;
import java.net.InetSocketAddress;
import java.nio.charset.StandardCharsets;
import java.time.Duration;
import java.time.OffsetDateTime;
import java.util.List;
import java.util.Map;
import java.util.concurrent.atomic.AtomicReference;

import org.junit.jupiter.api.AfterEach;
import org.junit.jupiter.api.Test;
import tools.jackson.core.type.TypeReference;
import tools.jackson.databind.ObjectMapper;

class DiscordNotifierTest {

    private final ObjectMapper mapper = new ObjectMapper();
    private HttpServer server;

    @AfterEach
    void stopServer() {
        if (server != null) {
            server.stop(0);
        }
    }

    private String startServer(int status, AtomicReference<String> body) throws IOException {
        server = HttpServer.create(new InetSocketAddress("127.0.0.1", 0), 0);
        server.createContext("/webhook", exchange -> {
            body.set(new String(exchange.getRequestBody().readAllBytes(), StandardCharsets.UTF_8));
            exchange.sendResponseHeaders(status, -1);
            exchange.close();
        });
        server.start();
        return "http://127.0.0.1:" + server.getAddress().getPort() + "/webhook";
    }

    private Map<String, Object> readPayload(String json) {
        return mapper.readValue(json, new TypeReference<Map<String, Object>>() {
        });
    }

    @Test
    void blankWebhookSkipsDeliveryAndFallsBackToDefaults() {
        DiscordProperties properties = new DiscordProperties("  ", "", "", " ", null);
        DiscordNotifier notifier = new DiscordNotifier(properties);

        assertFalse(notifier.configured());
        assertEquals("FitSense Backend", properties.username());
        assertEquals(Duration.ofSeconds(5), properties.timeout());
        assertFalse(notifier.notifyStartup("8081", "0.1.0"));
    }

    @Test
    void postsStartupEmbedToTheConfiguredWebhook() throws Exception {
        AtomicReference<String> body = new AtomicReference<>();
        String url = startServer(204, body);
        DiscordNotifier notifier = new DiscordNotifier(
                new DiscordProperties(url, "", "", "FitSense Test", Duration.ofSeconds(2)));

        assertTrue(notifier.configured());
        assertTrue(notifier.notifyStartup("8081", "0.1.0"));

        Map<String, Object> payload = readPayload(body.get());
        assertEquals("FitSense Test", payload.get("username"));
        assertEquals(Map.of("parse", List.of()), payload.get("allowed_mentions"));
        @SuppressWarnings("unchecked")
        List<Map<String, Object>> embeds = (List<Map<String, Object>>) payload.get("embeds");
        assertEquals(1, embeds.size());
        Map<String, Object> embed = embeds.get(0);
        assertEquals("Backend FitSense aktif / FitSense backend online", embed.get("title"));
        assertTrue(((String) embed.get("description")).contains("port 8081"));
        assertTrue(((String) embed.get("description")).contains("versi 0.1.0"));
        assertEquals(0x2ECC71, embed.get("color"));
        assertEquals(Map.of("text", "FitSense Backend • Spring Boot"), embed.get("footer"));
        assertTrue(embed.containsKey("fields"));
        assertTrue(embed.containsKey("timestamp"));
    }

    @Test
    void notificationEmbedCarriesBilingualTextAndHealthWarningColor() throws Exception {
        AtomicReference<String> body = new AtomicReference<>();
        String url = startServer(204, body);
        DiscordNotifier notifier = new DiscordNotifier(
                new DiscordProperties(url, "", "", "FitSense Backend", Duration.ofSeconds(2)));

        assertTrue(notifier.notifyNotification(
                "health",
                "Detak jantung tinggi",
                "High heart rate",
                "Segera istirahat.",
                "Rest right away.",
                "health"));

        Map<String, Object> payload = readPayload(body.get());
        @SuppressWarnings("unchecked")
        Map<String, Object> embed =
                ((List<Map<String, Object>>) payload.get("embeds")).get(0);
        assertEquals(0xF1C40F, embed.get("color"));
        String description = (String) embed.get("description");
        assertTrue(description.contains("Detak jantung tinggi / High heart rate"));
        assertTrue(description.contains("Segera istirahat."));
        assertTrue(description.contains("Rest right away."));
        @SuppressWarnings("unchecked")
        List<Map<String, Object>> fields = (List<Map<String, Object>>) embed.get("fields");
        assertEquals("health", fields.get(0).get("value"));
        assertEquals("health", fields.get(1).get("value"));
    }

    @Test
    void deliveryFailureIsSwallowed() throws Exception {
        AtomicReference<String> body = new AtomicReference<>();
        String url = startServer(500, body);
        DiscordNotifier notifier = new DiscordNotifier(
                new DiscordProperties(url, "", "", "FitSense Backend", Duration.ofSeconds(2)));

        assertFalse(notifier.send("Gagal", "Uji kegagalan / Failure test", "info", List.of()));
    }

    @Test
    void payloadClipsOversizedContent() {
        DiscordNotifier notifier = new DiscordNotifier(
                new DiscordProperties(
                        "https://discord.example/api/webhooks/1/token", "", "", "", null));
        Map<String, Object> payload = notifier.buildPayload(
                "x".repeat(300),
                "y".repeat(5000),
                "info",
                List.of(DiscordNotifier.Field.of("n".repeat(300), "v".repeat(2000))));

        @SuppressWarnings("unchecked")
        Map<String, Object> embed =
                ((List<Map<String, Object>>) payload.get("embeds")).get(0);
        assertEquals(256, ((String) embed.get("title")).length());
        assertEquals(4096, ((String) embed.get("description")).length());
        @SuppressWarnings("unchecked")
        Map<String, Object> field =
                ((List<Map<String, Object>>) embed.get("fields")).get(0);
        assertEquals(256, ((String) field.get("name")).length());
        assertEquals(1024, ((String) field.get("value")).length());
    }

    @Test
    void signInUsesItsOwnWebhook() throws Exception {
        AtomicReference<String> body = new AtomicReference<>();
        String url = startServer(204, body);
        DiscordNotifier notifier = new DiscordNotifier(new DiscordProperties(
                "http://127.0.0.1:1/unreachable",
                url,
                "",
                "FitSense Backend",
                Duration.ofSeconds(2)));

        assertTrue(notifier.notifySignIn(
                "user@example.com",
                "Google User",
                "Anugerah Ahmad",
                "anugerah",
                "uid-1",
                "203.0.113.5"));

        Map<String, Object> payload = readPayload(body.get());
        @SuppressWarnings("unchecked")
        Map<String, Object> embed =
                ((List<Map<String, Object>>) payload.get("embeds")).get(0);
        assertEquals("Pengguna masuk / User signed in", embed.get("title"));
        String description = (String) embed.get("description");
        assertTrue(description.contains("Google (Firebase)"));
        assertTrue(description.contains("Google User"));
        assertTrue(description.contains("uid-1"));
        @SuppressWarnings("unchecked")
        List<Map<String, Object>> fields =
                (List<Map<String, Object>>) embed.get("fields");
        assertEquals(5, fields.size());
        assertEquals("Account Google", fields.get(0).get("name"));
        assertEquals("Google User", fields.get(0).get("value"));
        assertEquals("Full Name", fields.get(1).get("name"));
        assertEquals("Anugerah Ahmad", fields.get(1).get("value"));
        assertEquals("Username", fields.get(2).get("name"));
        assertEquals("anugerah", fields.get(2).get("value"));
        assertEquals("Email", fields.get(3).get("name"));
        assertEquals("user@example.com", fields.get(3).get("value"));
        assertEquals("IP Address", fields.get(4).get("name"));
        assertEquals("203.0.113.5", fields.get(4).get("value"));
    }

    @Test
    void signOutCarriesTheSameRequestedFields() throws Exception {
        AtomicReference<String> body = new AtomicReference<>();
        String url = startServer(204, body);
        DiscordNotifier notifier = new DiscordNotifier(new DiscordProperties(
                "",
                "",
                url,
                "FitSense Backend",
                Duration.ofSeconds(2)));

        assertTrue(notifier.notifySignOut(
                "user@example.com",
                "Google User",
                "Anugerah Ahmad",
                "anugerah",
                "uid-1",
                "198.51.100.7"));

        Map<String, Object> payload = readPayload(body.get());
        @SuppressWarnings("unchecked")
        Map<String, Object> embed =
                ((List<Map<String, Object>>) payload.get("embeds")).get(0);
        assertEquals("Pengguna keluar / User signed out", embed.get("title"));
        @SuppressWarnings("unchecked")
        List<Map<String, Object>> fields =
                (List<Map<String, Object>>) embed.get("fields");
        assertEquals(5, fields.size());
        assertEquals("Account Google", fields.get(0).get("name"));
        assertEquals("Google User", fields.get(0).get("value"));
        assertEquals("Full Name", fields.get(1).get("name"));
        assertEquals("Anugerah Ahmad", fields.get(1).get("value"));
        assertEquals("anugerah", fields.get(2).get("value"));
        assertEquals("user@example.com", fields.get(3).get("value"));
        assertEquals("IP Address", fields.get(4).get("name"));
        assertEquals("198.51.100.7", fields.get(4).get("value"));
    }

    @Test
    void signOutWithoutWebhookIsSkipped() {
        DiscordNotifier notifier = new DiscordNotifier(
                new DiscordProperties("", "", "  ", "FitSense Backend", null));

        assertFalse(notifier.notifySignOut(
                "user@example.com", "User", "Full Name", "user", "uid-1", "127.0.0.1"));
    }

    @Test
    void notificationServiceOnlyAnnouncesNewlyInsertedRows() {
        NotificationRepository repository = mock(NotificationRepository.class);
        Messages messages = mock(Messages.class);
        DiscordNotifier discord = mock(DiscordNotifier.class);
        NotificationService service = new NotificationService(repository, messages, discord);
        OffsetDateTime now = OffsetDateTime.now();
        when(repository.createOnce(
                        "insight-1", "uid-1", "insight", "Judul", "Title", "Isi", "Body",
                        "insights", now))
                .thenReturn(true, false);

        assertTrue(service.createOnce(
                "insight-1", "uid-1", "insight", "Judul", "Title", "Isi", "Body", "insights", now));
        assertFalse(service.createOnce(
                "insight-1", "uid-1", "insight", "Judul", "Title", "Isi", "Body", "insights", now));

        verify(discord, times(1)).notifyNotification(
                "insight", "Judul", "Title", "Isi", "Body", "insights");
        verifyNoMoreInteractions(discord);
    }
}
