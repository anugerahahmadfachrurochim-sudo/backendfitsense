package com.anugerahahmadfachrurochim.backendfitsense.repositories;

import com.anugerahahmadfachrurochim.backendfitsense.data.row.InsightActivityStats;

import com.anugerahahmadfachrurochim.backendfitsense.models.InsightItem;

import java.time.OffsetDateTime;
import java.util.List;

import org.springframework.jdbc.core.simple.JdbcClient;
import org.springframework.stereotype.Repository;
import tools.jackson.databind.JsonNode;
import tools.jackson.databind.ObjectMapper;

@Repository
public class InsightsRepository {

    private final JdbcClient jdbc;
    private final ObjectMapper objectMapper;

    public InsightsRepository(JdbcClient jdbc, ObjectMapper objectMapper) {
        this.jdbc = jdbc;
        this.objectMapper = objectMapper;
    }

    public InsightActivityStats activity(String uid, OffsetDateTime from) {
        return jdbc.sql("""
                        SELECT COALESCE(SUM(duration_minutes),0)::int AS minutes,
                               COUNT(*)::int AS sessions,
                               COALESCE(SUM(calories),0)::float8 AS calories
                        FROM activities
                        WHERE uid = :uid AND started_at >= :from
                        """)
                .param("uid", uid)
                .param("from", from)
                .query((rs, rowNum) -> new InsightActivityStats(
                        rs.getInt("minutes"), rs.getInt("sessions"), rs.getDouble("calories")))
                .single();
    }

    public int workouts(String uid, OffsetDateTime from) {
        return jdbc.sql("""
                        SELECT COUNT(*)::int AS c
                        FROM workout_sessions
                        WHERE uid = :uid AND completed_at >= :from
                        """)
                .param("uid", uid)
                .param("from", from)
                .query(Integer.class)
                .single();
    }

    public Double heartRateAverage(String uid, OffsetDateTime from) {
        var values = jdbc.sql("""
                        SELECT AVG(value)::float8 AS avg
                        FROM health_measurements
                        WHERE uid = :uid AND metric = 'heart_rate' AND recorded_at >= :from
                        """)
                .param("uid", uid)
                .param("from", from)
                .query(Double.class)
                .list();
        return values.isEmpty() ? null : values.getFirst();
    }

    public OffsetDateTime lastActivity(String uid) {
        var values = jdbc.sql("SELECT MAX(started_at) AS last FROM activities WHERE uid = :uid")
                .param("uid", uid)
                .query((rs, rowNum) -> rs.getObject("last", OffsetDateTime.class))
                .list();
        return values.isEmpty() ? null : values.getFirst();
    }

    public void insert(
            String id,
            String uid,
            String category,
            String priority,
            String title,
            String summary,
            String evidenceJson,
            String actionsJson,
            String disclaimer,
            String modelVersion,
            OffsetDateTime generatedAt,
            String locale) {
        jdbc.sql("""
                        INSERT INTO insights (
                            id, uid, category, priority, title, summary, evidence,
                            recommended_actions, disclaimer, model_version, generated_at, locale
                        ) VALUES (
                            :id, :uid, :category, :priority, :title, :summary, :evidence::jsonb,
                            :actions::jsonb, :disclaimer, :modelVersion, :generatedAt, :locale
                        )
                        ON CONFLICT (id) DO NOTHING
                        """)
                .param("id", id)
                .param("uid", uid)
                .param("category", category)
                .param("priority", priority)
                .param("title", title)
                .param("summary", summary)
                .param("evidence", evidenceJson)
                .param("actions", actionsJson)
                .param("disclaimer", disclaimer)
                .param("modelVersion", modelVersion)
                .param("generatedAt", generatedAt)
                .param("locale", locale)
                .update();
    }

    public List<InsightItem> feed(String uid, String locale) {
        List<InsightItem> rows = jdbc.sql("""
                        SELECT id, category, priority, title, summary, evidence::text AS evidence,
                               recommended_actions::text AS recommended_actions, disclaimer,
                               model_version, generated_at
                        FROM insights
                        WHERE uid = :uid AND locale = :locale
                        ORDER BY generated_at DESC
                        LIMIT 20
                        """)
                .param("uid", uid)
                .param("locale", locale)
                .query((rs, rowNum) -> {
                    OffsetDateTime generatedAt =
                            rs.getObject("generated_at", OffsetDateTime.class);
                    return new InsightItem(
                            rs.getString("id"),
                            rs.getString("category"),
                            rs.getString("priority"),
                            rs.getString("title"),
                            rs.getString("summary"),
                            json(rs.getString("evidence")),
                            json(rs.getString("recommended_actions")),
                            rs.getString("disclaimer"),
                            rs.getString("model_version"),
                            generatedAt == null ? null : generatedAt.toString());
                })
                .list();
        // Daily rule runs can store the same insight repeatedly; keep one row
        // per title so the feed does not show duplicates.
        java.util.Map<String, InsightItem> unique = new java.util.LinkedHashMap<>();
        for (InsightItem row : rows) {
            unique.putIfAbsent(row.title(), row);
        }
        return List.copyOf(unique.values());
    }

    private JsonNode json(String value) {
        try {
            return objectMapper.readTree(value);
        } catch (Exception exception) {
            return objectMapper.createArrayNode();
        }
    }
}
