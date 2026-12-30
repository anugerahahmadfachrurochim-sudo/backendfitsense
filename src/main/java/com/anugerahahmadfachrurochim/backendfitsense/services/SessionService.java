package com.anugerahahmadfachrurochim.backendfitsense.services;

import com.anugerahahmadfachrurochim.backendfitsense.http.ApiException;
import com.anugerahahmadfachrurochim.backendfitsense.localization.Messages;
import com.anugerahahmadfachrurochim.backendfitsense.models.UserSession;
import com.anugerahahmadfachrurochim.backendfitsense.repositories.SessionRepository;

import java.util.List;

import org.springframework.stereotype.Service;

/** Device sessions backing the security pages. */
@Service
public class SessionService {

    private final SessionRepository repository;
    private final Messages messages;

    public SessionService(SessionRepository repository, Messages messages) {
        this.repository = repository;
        this.messages = messages;
    }

    public UserSession touch(
            String uid,
            String deviceId,
            String deviceName,
            String platform,
            String ipAddress,
            String locale) {
        if (deviceId == null || deviceId.isBlank()) {
            throw ApiException.validation(
                    "deviceId", messages.get("validation_device_id_required", locale));
        }
        String id = uid + ":" + deviceId.trim();
        return repository
                .touch(id, uid, safe(deviceName), safe(platform), ipAddress)
                .orElseThrow(() -> new IllegalStateException("session upsert returned no row"));
    }

    public List<UserSession> list(String uid) {
        return repository.active(uid);
    }

    public UserSession revoke(String uid, String id, String locale) {
        return repository
                .revoke(uid, id)
                .orElseThrow(() -> ApiException.notFound(messages.get("not_found_session", locale)));
    }

    private static String safe(String value) {
        return value == null ? "" : value.trim();
    }
}
