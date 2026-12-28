package com.anugerahahmadfachrurochim.backendfitsense.services;

import com.anugerahahmadfachrurochim.backendfitsense.models.HealthAlert;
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

    public HealthAlert maybeCreate(String uid, double value, OffsetDateTime detectedAt, String locale) {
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
        // Store both UI languages; the reader's locale decides the text.
        String titleId = messages.get(titleKey, "id");
        String titleEn = messages.get(titleKey, "en");
        String messageId = messages.get(messageKey, "id");
        String messageEn = messages.get(messageKey, "en");
        String actionId = messages.get(actionKey, "id");
        String actionEn = messages.get(actionKey, "en");
        String disclaimerId = messages.get("hr_disclaimer", "id");
        String disclaimerEn = messages.get("hr_disclaimer", "en");
        alerts.insert(
                alertId,
                uid,
                "heart_rate",
                severity,
                titleId,
                titleEn,
                messageId,
                messageEn,
                actionId,
                actionEn,
                disclaimerId,
                disclaimerEn,
                detectedAt);
        notifications.createOnce(
                "alert-" + alertId,
                uid,
                "health",
                titleId,
                titleEn,
                messageId,
                messageEn,
                "health",
                detectedAt);
        boolean isEn = "en".equalsIgnoreCase(locale);
        return new HealthAlert(
                alertId,
                "heart_rate",
                severity,
                isEn ? titleEn : titleId,
                isEn ? messageEn : messageId,
                isEn ? actionEn : actionId,
                isEn ? disclaimerEn : disclaimerId,
                detectedAt == null ? null : detectedAt.toString());
    }
}
