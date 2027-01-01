package com.anugerahahmadfachrurochim.backendfitsense.services;

import com.anugerahahmadfachrurochim.backendfitsense.http.ApiException;
import com.anugerahahmadfachrurochim.backendfitsense.localization.Messages;
import com.anugerahahmadfachrurochim.backendfitsense.models.AuthContext;
import com.anugerahahmadfachrurochim.backendfitsense.models.AuthEventInput;
import com.anugerahahmadfachrurochim.backendfitsense.models.User;
import com.anugerahahmadfachrurochim.backendfitsense.repositories.UserRepository;
import java.util.LinkedHashMap;
import java.util.Map;

import org.springframework.lang.NonNull;
import org.springframework.stereotype.Service;

/**
 * Relays sign-in and sign-out events to the matching Discord channel.
 *
 * <p>The webhook URLs stay on the server; the mobile client only reports that
 * an event happened. Profile details come from the saved user row so the
 * embed shows the real full name and username, with the verified Google email
 * and client IP address attached.
 */
@Service
public class AuthEventService {

    private final DiscordNotifier discord;
    private final Messages messages;
    private final UserRepository users;

    public AuthEventService(
            DiscordNotifier discord, Messages messages, UserRepository users) {
        this.discord = discord;
        this.messages = messages;
        this.users = users;
    }

    public Map<String, Object> handle(
            AuthContext context,
            @NonNull     AuthEventInput input,
            String ipAddress,
            String locale) {
        String event = input == null || input.event() == null
                ? ""
                : input.event().trim().toLowerCase();
        if (!"sign_in".equals(event) && !"sign_out".equals(event)) {
            throw ApiException.badRequest(
                    messages.get("validation_auth_event", locale));
        }
        String uid = context == null ? null : context.uid();
        User profile = uid == null || uid.isBlank()
                ? null  
                : users.findById(uid).orElse(null);
        String email = resolvedEmail(context, profile, input);
        String displayName = input.displayName();
        String fullName = profileFullName(profile);
        String username = profile == null ? null : profile.username();
        boolean notified = "sign_in".equals(event)
                ? discord.notifySignIn(
                        email, displayName, fullName, username, uid, ipAddress)
                : discord.notifySignOut(
                        email, displayName, fullName, username, uid, ipAddress);
        Map<String, Object> body = new LinkedHashMap<>();
        body.put("notified", notified);
        return body;
    }

    private static String profileFullName(User profile) {
        if (profile == null) return null;
        if (profile.fullName() != null && !profile.fullName().isBlank()) {
            return profile.fullName().trim();
        }
        String built = User.buildFullName(
                profile.firstName(), profile.middleName(), profile.lastName());
        return built.isBlank() ? null : built;
    }

    private static String resolvedEmail(
            AuthContext context, User profile, AuthEventInput input) {
        String verified = context != null && Boolean.TRUE.equals(context.emailVerified())
                ? context.email()
                : null;
        return firstNonBlank(
                verified,
                profile == null ? null : profile.email(),
                context == null ? null : context.email(),
                input == null ? null : input.email());
    }

    private static String firstNonBlank(String... values) {
        for (String value : values) {
            if (value != null && !value.isBlank()) return value.trim();
        }
        return null;
    }
}
