package com.anugerahahmadfachrurochim.backendfitsense.services;

import org.springframework.beans.factory.annotation.Value;
import org.springframework.boot.context.event.ApplicationReadyEvent;
import org.springframework.context.event.EventListener;
import org.springframework.stereotype.Component;

/** Sends one startup notice to the backend Discord channel once the app is ready. */
@Component
public class DiscordStartupNotifier {

    private final DiscordNotifier discord;
    private final String port;
    private final String version;

    public DiscordStartupNotifier(
            DiscordNotifier discord,
            @Value("${server.port:8081}") String port,
            @Value("${fitsense.version:0.1.0}") String version) {
        this.discord = discord;
        this.port = port;
        this.version = version;
    }

    @EventListener(ApplicationReadyEvent.class)
    public void onApplicationReady() {
        discord.notifyStartup(port, version);
    }
}
