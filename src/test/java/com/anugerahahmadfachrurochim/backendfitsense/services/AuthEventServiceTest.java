package com.anugerahahmadfachrurochim.backendfitsense.services;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertThrows;
import static org.mockito.Mockito.mock;
import static org.mockito.Mockito.verify;
import static org.mockito.Mockito.when;

import com.anugerahahmadfachrurochim.backendfitsense.http.ApiException;
import com.anugerahahmadfachrurochim.backendfitsense.localization.Messages;
import com.anugerahahmadfachrurochim.backendfitsense.models.AuthEventInput;
import java.util.Map;
import org.junit.jupiter.api.Test;

class AuthEventServiceTest {

    @Test
    void dispatchesSignInAndSignOutToDiscord() {
        DiscordNotifier discord = mock(DiscordNotifier.class);
        Messages messages = mock(Messages.class);
        AuthEventService service = new AuthEventService(discord, messages);
        when(discord.notifySignIn("a@b.c", "A", "uid-1")).thenReturn(true);

        assertEquals(
                Map.of("notified", true),
                service.handle(
                        "uid-1", new AuthEventInput("sign_in", "a@b.c", "A"), "id"));
        verify(discord).notifySignIn("a@b.c", "A", "uid-1");

        service.handle(
                "uid-1", new AuthEventInput("sign_out", "a@b.c", null), "id");
        verify(discord).notifySignOut("a@b.c", null, "uid-1");
    }

    @Test
    void rejectsUnknownEvents() {
        DiscordNotifier discord = mock(DiscordNotifier.class);
        Messages messages = mock(Messages.class);
        AuthEventService service = new AuthEventService(discord, messages);
        when(messages.get("validation_auth_event", "id")).thenReturn("invalid");

        ApiException error = assertThrows(
                ApiException.class,
                () -> service.handle(
                        "uid-1", new AuthEventInput("other", null, null), "id"));

        assertEquals("invalid", error.getMessage());
    }
}
