package com.anugerahahmadfachrurochim.backendfitsense.repositories;

import com.anugerahahmadfachrurochim.backendfitsense.models.HealthAlert;

import java.time.OffsetDateTime;
import java.util.List;

import org.springframework.jdbc.core.simple.JdbcClient;
import org.springframework.stereotype.Repository;

@Repository
public class HealthAlertRepository {

    private final JdbcClient jdbc;

    public HealthAlertRepository(JdbcClient jdbc) {
        this.jdbc = jdbc;
    }

    /**
     * Localized projection: the reader's language picks the stored variant and
     * falls back to the canonical column for rows written before both existed.
     */
    public List<HealthAlert> list(String uid, int limit, String locale) {
        return jdbc.sql("""
                        SELECT id, category, severity,
                               CASE WHEN :locale = 'en'
                                   THEN COALESCE(title_en, title) ELSE title END AS title,
                               CASE WHEN :locale = 'en'
                                   THEN COALESCE(message_en, message) ELSE message END AS message,
                               CASE WHEN :locale = 'en'
                                   THEN COALESCE(recommended_action_en, recommended_action)
                                   ELSE recommended_action END AS recommended_action,
                               CASE WHEN :locale = 'en'
                                   THEN COALESCE(disclaimer_en, disclaimer)
                                   ELSE disclaimer END AS disclaimer,
                               detected_at
                        FROM health_alerts
                        WHERE uid = :uid
                        ORDER BY detected_at DESC
                        LIMIT :limit
                        """)
                .param("uid", uid)
                .param("limit", limit)
                .param("locale", locale)
                .query((rs, rowNum) -> {
                    OffsetDateTime detectedAt =
                            rs.getObject("detected_at", OffsetDateTime.class);
                    return new HealthAlert(
                            rs.getString("id"),
                            rs.getString("category"),
                            rs.getString("severity"),
                            rs.getString("title"),
                            rs.getString("message"),
                            rs.getString("recommended_action"),
                            rs.getString("disclaimer"),
                            detectedAt == null ? null : detectedAt.toString());
                })
                .list();
    }

    public void insert(
            String id,
            String uid,
            String category,
            String severity,
            String title,
            String titleEn,
            String message,
            String messageEn,
            String action,
            String actionEn,
            String disclaimer,
            String disclaimerEn,
            OffsetDateTime detectedAt) {
        jdbc.sql("""
                        INSERT INTO health_alerts (
                            id, uid, category, severity,
                            title, title_en, message, message_en,
                            recommended_action, recommended_action_en,
                            disclaimer, disclaimer_en, detected_at
                        ) VALUES (
                            :id, :uid, :category, :severity,
                            :title, :titleEn, :message, :messageEn,
                            :action, :actionEn,
                            :disclaimer, :disclaimerEn, :detectedAt
                        )
                        """)
                .param("id", id)
                .param("uid", uid)
                .param("category", category)
                .param("severity", severity)
                .param("title", title)
                .param("titleEn", titleEn)
                .param("message", message)
                .param("messageEn", messageEn)
                .param("action", action)
                .param("actionEn", actionEn)
                .param("disclaimer", disclaimer)
                .param("disclaimerEn", disclaimerEn)
                .param("detectedAt", detectedAt)
                .update();
    }
}
