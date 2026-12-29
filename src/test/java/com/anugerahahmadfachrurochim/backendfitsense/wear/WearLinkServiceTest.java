package com.anugerahahmadfachrurochim.backendfitsense.wear;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertNotEquals;
import static org.junit.jupiter.api.Assertions.assertThrows;
import static org.junit.jupiter.api.Assertions.assertTrue;
import static org.mockito.ArgumentMatchers.any;
import static org.mockito.ArgumentMatchers.anyString;
import static org.mockito.Mockito.mock;
import static org.mockito.Mockito.verify;
import static org.mockito.Mockito.when;

import com.anugerahahmadfachrurochim.backendfitsense.http.ApiException;
import com.anugerahahmadfachrurochim.backendfitsense.models.AuthContext;
import com.anugerahahmadfachrurochim.backendfitsense.models.WearLinkModels.ExchangeResponse;
import com.anugerahahmadfachrurochim.backendfitsense.models.WearLinkModels.LinkedDevice;
import com.anugerahahmadfachrurochim.backendfitsense.models.WearLinkModels.PairingCodeRecord;
import com.anugerahahmadfachrurochim.backendfitsense.models.WearLinkModels.PairingCodeResponse;
import com.anugerahahmadfachrurochim.backendfitsense.models.WearLinkModels.TokenIdentity;
import com.anugerahahmadfachrurochim.backendfitsense.repositories.WearLinkRepository;
import com.anugerahahmadfachrurochim.backendfitsense.services.WearLinkService;
import java.time.Instant;
import java.util.Optional;
import org.junit.jupiter.api.Test;
import org.mockito.ArgumentCaptor;

class WearLinkServiceTest {

    @Test
    void createsSixDigitCodeAndStoresOnlyHash() {
        WearLinkRepository repo = mock(WearLinkRepository.class);
        WearLinkService service = new WearLinkService(repo);
        AuthContext auth = new AuthContext("uid-123", "user@example.com", true);

        PairingCodeResponse response = service.createPairingCode(auth, "Runner");

        assertTrue(response.code().matches("\\d{6}"));
        ArgumentCaptor<String> hashCaptor = ArgumentCaptor.forClass(String.class);
        verify(repo).deleteUnusedCodesForUser("uid-123");
        verify(repo).insertCode(
                hashCaptor.capture(),
                anyString(),
                anyString(),
                anyString(),
                any(Instant.class));
        assertNotEquals(response.code(), hashCaptor.getValue());
        assertEquals(WearLinkService.sha256Hex(response.code()), hashCaptor.getValue());
    }

    @Test
    void exchangesValidCodeForPrefixedDeviceToken() {
        WearLinkRepository repo = mock(WearLinkRepository.class);
        WearLinkService service = new WearLinkService(repo);
        String code = "123456";
        String expectedHash = WearLinkService.sha256Hex(code);

        when(repo.consumeCode(expectedHash))
                .thenReturn(Optional.of(new PairingCodeRecord(
                        "uid-123", "user@example.com", "Runner", Instant.now().toString())));
        when(repo.insertDevice(anyString(), anyString(), anyString(), anyString(), anyString(), anyString()))
                .thenAnswer(inv -> new LinkedDevice(
                        inv.getArgument(0),
                        inv.getArgument(4),
                        inv.getArgument(2),
                        inv.getArgument(3),
                        Instant.now().toString(),
                        Instant.now().toString(),
                        null));

        ExchangeResponse exchanged = service.exchangePairingCode("123 456", "Wear_OS_XL_Round", "10.0.2.2");

        assertEquals("uid-123", exchanged.uid());
        assertEquals("user@example.com", exchanged.email());
        assertTrue(WearLinkService.isWearToken(exchanged.deviceToken()));
        assertFalse(exchanged.deviceId().isBlank());
    }

    @Test
    void rejectsInvalidOrExpiredCode() {
        WearLinkRepository repo = mock(WearLinkRepository.class);
        WearLinkService service = new WearLinkService(repo);
        when(repo.consumeCode(anyString())).thenReturn(Optional.empty());

        assertThrows(
                ApiException.class,
                () -> service.exchangePairingCode("999999", "Watch", "127.0.0.1"));
    }

    @Test
    void authenticatesValidWearTokenByHash() {
        WearLinkRepository repo = mock(WearLinkRepository.class);
        WearLinkService service = new WearLinkService(repo);
        String token = WearLinkService.TOKEN_PREFIX + "abcdefghijklmnopqrstuvwxyz012345";
        when(repo.authenticateTokenHash(WearLinkService.sha256Hex(token)))
                .thenReturn(Optional.of(new TokenIdentity("wear_1", "uid-1", "a@b.com", "A")));

        Optional<TokenIdentity> identity = service.authenticateDeviceToken(token);
        assertTrue(identity.isPresent());
        assertEquals("uid-1", identity.get().uid());
        assertTrue(service.authenticateDeviceToken("not-a-wear-token").isEmpty());
    }
}
