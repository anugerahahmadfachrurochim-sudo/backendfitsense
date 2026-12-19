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

    public List<HealthAlert> list(String uid, int limit) {
        return jdbc.sql("""
                        SELECT id, category, severity, title, message, recommended_action,
                               disclaimer, detected_at
                        FROM health_alerts
                        WHERE uid = :uid
                        ORDER BY detected_at DESC
                        LIMIT :limit
                        """)
                .param("uid", uid)
                .param("limit", limit)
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
            String message,
            String action,
            String disclaimer,
            OffsetDateTime detectedAt) {
        jdbc.sql("""
                        INSERT INTO health_alerts (
                            id, uid, category, severity, title, message, recommended_action,
                            disclaimer, detected_at
                        ) VALUES (
                            :id, :uid, :category, :severity, :title, :message, :action,
                            :disclaimer, :detectedAt
                        )
                        """)
                .param("id", id)
                .param("uid", uid)
                .param("category", category)
                .param("severity", severity)
                .param("title", title)
                .param("message", message)
                .param("action", action)
                .param("disclaimer", disclaimer)
                .param("detectedAt", detectedAt)
                .update();
    }
}
