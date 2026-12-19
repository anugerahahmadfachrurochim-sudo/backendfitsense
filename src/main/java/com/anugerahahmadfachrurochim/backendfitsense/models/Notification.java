package com.anugerahahmadfachrurochim.backendfitsense.models;

/** One in-app notification with a deep link back into the app. */
public record Notification(
        String id,
        String category,
        String title,
        String body,
        String route,
        boolean isRead,
        String createdAt,
        String readAt) {}
