package com.anugerahahmadfachrurochim.backendfitsense.repositories;

import com.anugerahahmadfachrurochim.backendfitsense.models.SymptomReport;

import java.time.OffsetDateTime;
import java.util.List;

import org.springframework.jdbc.core.simple.JdbcClient;
import org.springframework.stereotype.Repository;
import tools.jackson.databind.JsonNode;
import tools.jackson.databind.ObjectMapper;

@Repository
public class SymptomReportRepository {

    private final JdbcClient jdbc;
    private final ObjectMapper objectMapper;

    public SymptomReportRepository(JdbcClient jdbc, ObjectMapper objectMapper) {
        this.jdbc = jdbc;
        this.objectMapper = objectMapper;
    }

    public void save(
            String id,
            String uid,
            List<String> symptomIds,
            String severity,
            int durationDays,
            String urgency,
            String assessmentJson,
            OffsetDateTime createdAt) {
        jdbc.sql("""
                        INSERT INTO symptom_reports (
                            id, uid, symptom_ids, severity, duration_days, urgency, assessment, created_at
                        ) VALUES (
                            :id, :uid, :symptomIds::jsonb, :severity, :durationDays, :urgency,
                            :assessment::jsonb, :createdAt
                        )
                        """)
                .param("id", id)
                .param("uid", uid)
                .param("symptomIds", objectMapper.writeValueAsString(symptomIds))
                .param("severity", severity)
                .param("durationDays", durationDays)
                .param("urgency", urgency)
                .param("assessment", assessmentJson)
                .param("createdAt", createdAt)
                .update();
    }

    public List<SymptomReport> history(String uid) {
        return jdbc.sql("""
                        SELECT id, urgency, duration_days, assessment::text AS assessment, created_at
                        FROM symptom_reports
                        WHERE uid = :uid
                        ORDER BY created_at DESC
                        LIMIT 20
                        """)
                .param("uid", uid)
                .query((rs, rowNum) -> {
                    JsonNode assessment;
                    try {
                        assessment = objectMapper.readTree(rs.getString("assessment"));
                    } catch (Exception exception) {
                        assessment = objectMapper.createObjectNode();
                    }
                    OffsetDateTime createdAt =
                            rs.getObject("created_at", OffsetDateTime.class);
                    return new SymptomReport(
                            rs.getString("id"),
                            rs.getString("urgency"),
                            rs.getInt("duration_days"),
                            assessment,
                            createdAt == null ? null : createdAt.toString());
                })
                .list();
    }
}
