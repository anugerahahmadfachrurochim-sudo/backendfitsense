package com.anugerahahmadfachrurochim.backendfitsense.services;

import com.anugerahahmadfachrurochim.backendfitsense.http.ApiException;
import com.anugerahahmadfachrurochim.backendfitsense.localization.Messages;
import com.anugerahahmadfachrurochim.backendfitsense.models.Notification;
import com.anugerahahmadfachrurochim.backendfitsense.repositories.NotificationRepository;
import java.time.OffsetDateTime;
import java.util.LinkedHashMap;
import java.util.Map;
import org.springframework.stereotype.Service;

@Service
public class NotificationService {

    private final NotificationRepository repository;
    private final Messages messages;

    public NotificationService(NotificationRepository repository, Messages messages) {
        this.repository = repository;
        this.messages = messages;
    }

    public Map<String, Object> list(String uid, boolean unreadOnly, String locale) {
        Map<String, Object> body = new LinkedHashMap<>();
        body.put("items", repository.list(uid, unreadOnly, locale));
        body.put("unreadCount", repository.unreadCount(uid));
        return body;
    }

    public Notification detail(String uid, String id, String locale) {
        return repository
                .find(uid, id, locale)
                .orElseThrow(() -> ApiException.notFound(
                        messages.get("not_found_notification", locale)));
    }

    public Notification markRead(String uid, String id, String locale) {
        return repository
                .markRead(uid, id, locale)
                .orElseThrow(() -> ApiException.notFound(
                        messages.get("not_found_notification", locale)));
    }

    public int markAllRead(String uid) {
        return repository.markAllRead(uid);
    }

    public Notification delete(String uid, String id, String locale) {
        return repository
                .delete(uid, id, locale)
                .orElseThrow(() -> ApiException.notFound(
                        messages.get("not_found_notification", locale)));
    }

    /** Stores both UI languages so the reader's locale decides the text. */
    public void createOnce(
            String id,
            String uid,
            String category,
            String title,
            String titleEn,
            String body,
            String bodyEn,
            String route,
            OffsetDateTime createdAt) {
        repository.createOnce(
                id, uid, category, title, titleEn, body, bodyEn, route, createdAt);
    }
}
