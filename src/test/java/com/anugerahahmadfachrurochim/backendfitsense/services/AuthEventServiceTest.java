package com.anugerahahmadfachrurochim.backendfitsense.services;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertThrows;
import static org.mockito.Mockito.mock;
import static org.mockito.Mockito.verify;
import static org.mockito.Mockito.verifyNoInteractions;
import static org.mockito.Mockito.when;

import com.anugerahahmadfachrurochim.backendfitsense.http.ApiException;
import com.anugerahahmadfachrurochim.backendfitsense.localization.Messages;
import com.anugerahahmadfachrurochim.backendfitsense.models.AuthContext;
import com.anugerahahmadfachrurochim.backendfitsense.models.AuthEventInput;
import com.anugerahahmadfachrurochim.backendfitsense.models.User;
import com.anugerahahmadfachrurochim.backendfitsense.repositories.UserRepository;
import java.util.Map;
import java.util.Optional;
import org.junit.jupiter.api.Test;

class AuthEventServiceTest {

    private static User user(String email, String fullName, String username) {
        return new User(
                "uid-1",
                email,
                true,
                "",
                null,
                "",
                fullName,
                username,
                null,
                null,
                null,
                null,
                null,
                null,
                null,
                "id",
                "metric",
                null,
                null,
                100,
                null,
                null,
                null,
                null);
    }

    @Test
    void dispatchesSignInAndSignOutWithProfileFields() {
        DiscordNotifier discord = mock(DiscordNotifier.class);
        Messages messages = mock(Messages.class);
        UserRepository users = mock(UserRepository.class);
        AuthEventService service = new AuthEventService(discord, messages, users);
        User profile = user("profile@example.com", "Anugerah Ahmad", "anugerah");
        when(users.findById("uid-1")).thenReturn(Optional.of(profile));
        when(discord.notifySignIn(
                        "google@example.com",
                        "Google User",
                        "Anugerah Ahmad",
                        "anugerah",
                        "uid-1",
                        "203.0.113.5"))
                .thenReturn(true);
        AuthContext context = new AuthContext("uid-1", "google@example.com", true);

        assertEquals(
                Map.of("notified", true),
                service.handle(
                        context,
                        new AuthEventInput("sign_in", "typed@example.com", "Google User"),
                        "203.0.113.5",
                        "id"));
        verify(discord).notifySignIn(
                "google@example.com",
                "Google User",
                "Anugerah Ahmad",
                "anugerah",
                "uid-1",
                "203.0.113.5");

        service.handle(
                context,
                new AuthEventInput("sign_out", "typed@example.com", "Google User"),
                "198.51.100.7",
                "id");
        verify(discord).notifySignOut(
                "google@example.com",
                "Google User",
                "Anugerah Ahmad",
                "anugerah",
                "uid-1",
                "198.51.100.7");
    }

    @Test
    void fallsBackWhenProfileAndDisplayNameAreMissing() {
        DiscordNotifier discord = mock(DiscordNotifier.class);
        Messages messages = mock(Messages.class);
        UserRepository users = mock(UserRepository.class);
        AuthEventService service = new AuthEventService(discord, messages, users);
        when(users.findById("uid-2")).thenReturn(Optional.empty());
        AuthContext context = new AuthContext("uid-2", "token@example.com", false);

        service.handle(
                context,
                new AuthEventInput("sign_in", "typed@example.com", null),
                null,
                "en");

        verify(discord).notifySignIn(
                "token@example.com", null, null, null, "uid-2", null);
    }

    @Test
    void prefersSavedProfileEmailOverUnverifiedTokenEmail() {
        DiscordNotifier discord = mock(DiscordNotifier.class);
        Messages messages = mock(Messages.class);
        UserRepository users = mock(UserRepository.class);
        AuthEventService service = new AuthEventService(discord, messages, users);
        when(users.findById("uid-1")).thenReturn(
                Optional.of(user("profile@example.com", "Anugerah Ahmad", "anugerah")));
        AuthContext context = new AuthContext("uid-1", "token@example.com", false);

        service.handle(
                context,
                new AuthEventInput("sign_in", null, "Anugerah"),
                "203.0.113.5",
                "id");

        verify(discord).notifySignIn(
                "profile@example.com",
                "Anugerah",
                "Anugerah Ahmad",
                "anugerah",
                "uid-1",
                "203.0.113.5");
    }

    @Test
    void neverFallsBackToGoogleDisplayNameForFullName() {
        DiscordNotifier discord = mock(DiscordNotifier.class);
        Messages messages = mock(Messages.class);
        UserRepository users = mock(UserRepository.class);
        AuthEventService service = new AuthEventService(discord, messages, users);
        when(users.findById("uid-1")).thenReturn(
                Optional.of(user("profile@example.com", "", "anugerah")));

        service.handle(
                new AuthContext("uid-1", "google@example.com", true),
                new AuthEventInput("sign_in", null, "Google Display Name"),
                "203.0.113.5",
                "id");

        verify(discord).notifySignIn(
                "google@example.com",
                "Google Display Name",
                null,
                "anugerah",
                "uid-1",
                "203.0.113.5");
    }

    @Test
    void rejectsUnknownEvents() {
        DiscordNotifier discord = mock(DiscordNotifier.class);
        Messages messages = mock(Messages.class);
        UserRepository users = mock(UserRepository.class);
        AuthEventService service = new AuthEventService(discord, messages, users);
        when(messages.get("validation_auth_event", "id")).thenReturn("invalid");

        ApiException error = assertThrows(
                ApiException.class,
                () -> service.handle(
                        new AuthContext("uid-1", "a@b.c", true),
                        new AuthEventInput("other", null, null),
                        "127.0.0.1",
                        "id"));

        assertEquals("invalid", error.getMessage());
        verifyNoInteractions(users, discord);
    }
}
