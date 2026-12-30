package com.anugerahahmadfachrurochim.backendfitsense.controller;

import com.anugerahahmadfachrurochim.backendfitsense.http.AuthContextResolver;
import com.anugerahahmadfachrurochim.backendfitsense.models.AuthContext;
import com.anugerahahmadfachrurochim.backendfitsense.models.WearLinkModels.ExchangeResponse;
import com.anugerahahmadfachrurochim.backendfitsense.models.WearLinkModels.LinkedDevice;
import com.anugerahahmadfachrurochim.backendfitsense.models.WearLinkModels.PairingCodeResponse;
import com.anugerahahmadfachrurochim.backendfitsense.services.WearLinkService;
import com.anugerahahmadfachrurochim.backendfitsense.utils.ClientIp;
import com.anugerahahmadfachrurochim.backendfitsense.utils.LocaleSupport;
import jakarta.servlet.http.HttpServletRequest;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

/**
 * Links a Wear OS smartwatch to the phone's verified Google/Firebase account
 * using a short-lived 6-digit pairing code and a revocable device token.
 */
@RestController
@RequestMapping("/api/wear")
public class WearLinkController {

    private final WearLinkService service;
    private final AuthContextResolver auth;

    public WearLinkController(WearLinkService service, AuthContextResolver auth) {
        this.service = service;
        this.auth = auth;
    }

    @PostMapping("/link/code")
    public PairingCodeResponse createCode(
            HttpServletRequest request,
            @RequestBody(required = false) Map<String, Object> body) {
        AuthContext context = auth.resolve(request);
        String displayName = body == null ? "" : text(body.get("displayName"));
        return service.createPairingCode(context, displayName);
    }

    @PostMapping("/link/exchange")
    public ExchangeResponse exchange(
            HttpServletRequest request,
            @RequestBody Map<String, Object> body) {
        return service.exchangePairingCode(
                text(body.get("code")),
                text(body.get("deviceName")),
                ClientIp.resolve(request),
                LocaleSupport.code(request));
    }

    @GetMapping("/devices")
    public Map<String, Object> listDevices(HttpServletRequest request) {
        List<LinkedDevice> items = service.listDevices(auth.resolve(request).uid());
        Map<String, Object> response = new LinkedHashMap<>();
        response.put("items", items);
        return response;
    }

    @DeleteMapping("/devices/me")
    public Map<String, Object> unlinkSelf(HttpServletRequest request) {
        String header = request.getHeader("Authorization");
        String token = header != null && header.startsWith("Bearer ")
                ? header.substring("Bearer ".length()).trim()
                : "";
        service.revokeByToken(token, LocaleSupport.code(request));
        return Map.of("unlinked", true);
    }

    @DeleteMapping("/devices/{id}")
    public LinkedDevice revokeDevice(HttpServletRequest request, @PathVariable String id) {
        return service.revokeDevice(auth.resolve(request).uid(), id, LocaleSupport.code(request));
    }

    private static String text(Object value) {
        return value == null ? "" : value.toString();
    }
}
