package com.anugerahahmadfachrurochim.backendfitsense.services;

import com.anugerahahmadfachrurochim.backendfitsense.repositories.HealthAlertRepository;
import com.anugerahahmadfachrurochim.backendfitsense.localization.Messages;

import java.time.OffsetDateTime;
import java.util.UUID;

import org.springframework.stereotype.Service;

/**
 * Creates the bilingual heart-rate alert that accompanies a reading.
 */
@Service
public class HeartRateAlertService {

    private final HealthAlertRepository alerts;
    private final Messages messages;
    private final NotificationService notifications;

    public HeartRateAlertService(
            HealthAlertRepository alerts, Messages messages, NotificationService notifications) {
        this.alerts = alerts;
        this.messages = messages;
        this.notifications = notifications;
    }

    public void maybeCreate(String uid, double value, OffsetDateTime detectedAt, String locale) {
        String severity;
        String titleKey;
        String messageKey;
        String actionKey;
        if (value >= 180) {
            severity = "emergency";
            titleKey = "hr_very_high_title";
            messageKey = "hr_very_high_message";
            actionKey = "hr_very_high_action";
        } else if (value >= 120) {
            severity = "high";
            titleKey = "hr_high_title";
            messageKey = "hr_high_message";
            actionKey = "hr_high_action";
        } else if (value < 40) {
            severity = "high";
            titleKey = "hr_low_title";
            messageKey = "hr_low_message";
            actionKey = "hr_low_action";
        } else {
            severity = "normal";
            titleKey = "hr_normal_title";
            messageKey = "hr_normal_message";
            actionKey = "hr_normal_action";
        }

        String alertId = UUID.randomUUID().toString();
        String title = messages.get(titleKey, locale);
        String message = messages.get(messageKey, locale);
        alerts.insert(
                alertId,
                uid,
                "heart_rate",
                severity,
                title,
                message,
                messages.get(actionKey, locale),
                messages.get("hr_disclaimer", locale),
                detectedAt);
        notifications.createOnce(
                "alert-" + alertId,
                uid,
                "health",
                title,
                message,
                "health",
                detectedAt);
    }
}
