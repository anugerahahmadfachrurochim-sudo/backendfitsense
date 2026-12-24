package com.anugerahahmadfachrurochim.backendfitsense.utils;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.mockito.Mockito.mock;
import static org.mockito.Mockito.when;

import jakarta.servlet.http.HttpServletRequest;
import org.junit.jupiter.api.Test;

class ClientIpTest {

    @Test
    void prefersFirstForwardedForAddress() {
        HttpServletRequest request = mock(HttpServletRequest.class);
        when(request.getHeader("X-Forwarded-For"))
                .thenReturn("203.0.113.5, 10.0.0.2");
        when(request.getHeader("X-Real-IP")).thenReturn("198.51.100.7");
        when(request.getRemoteAddr()).thenReturn("127.0.0.1");

        assertEquals("203.0.113.5", ClientIp.resolve(request));
    }

    @Test
    void usesRealIpWhenForwardedForIsAbsent() {
        HttpServletRequest request = mock(HttpServletRequest.class);
        when(request.getHeader("X-Real-IP")).thenReturn(" 198.51.100.7 ");
        when(request.getRemoteAddr()).thenReturn("127.0.0.1");

        assertEquals("198.51.100.7", ClientIp.resolve(request));
    }

    @Test
    void fallsBackToRemoteAddress() {
        HttpServletRequest request = mock(HttpServletRequest.class);
        when(request.getRemoteAddr()).thenReturn("192.168.1.20");

        assertEquals("192.168.1.20", ClientIp.resolve(request));
    }

    @Test
    void returnsDashWhenNothingIsAvailable() {
        HttpServletRequest request = mock(HttpServletRequest.class);
        when(request.getHeader("X-Forwarded-For")).thenReturn("unknown");
        when(request.getHeader("X-Real-IP")).thenReturn(" ");
        when(request.getRemoteAddr()).thenReturn(null);

        assertEquals("-", ClientIp.resolve(request));
    }
}
