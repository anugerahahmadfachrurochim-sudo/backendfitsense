package com.anugerahahmadfachrurochim.backendfitsense.services;

import com.anugerahahmadfachrurochim.backendfitsense.http.ApiException;
import com.anugerahahmadfachrurochim.backendfitsense.localization.Messages;
import com.anugerahahmadfachrurochim.backendfitsense.models.AuthEventInput;
import java.util.LinkedHashMap;
import java.util.Map;
import org.springframework.stereotype.Service;

/**
 * Relays sign-in and sign-out events to the matching Discord channel.
 *
 * <p>The webhook URLs stay on the server; the mobile client only reports that
 * an event happened.
 */
@Service
public class AuthEventService {

    private final DiscordNotifier discord;
    private final Messages messages;

    public AuthEventService(DiscordNotifier discord, Messages messages) {
        this.discord = discord;
        this.messages = messages;
    }

    public Map<String, Object> handle(
            String uid, AuthEventInput input, String locale) {
        String event = input.event() == null ? "" : input.event().trim().toLowerCase();
        boolean notified = switch (event) {
            case "sign_in" -> discord.notifySignIn(input.email(), input.displayName(), uid);
            case "sign_out" -> discord.notifySignOut(
                    input.email(), input.displayName(), uid);
            default -> throw ApiException.badRequest(
                    messages.get("validation_auth_event", locale));
        };
        Map<String, Object> body = new LinkedHashMap<>();
        body.put("notified", notified);
        return body;
    }
}
