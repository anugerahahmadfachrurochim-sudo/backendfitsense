package com.anugerahahmadfachrurochim.backendfitsense.repositories;

import com.anugerahahmadfachrurochim.backendfitsense.models.HealthMetricRow;
import com.anugerahahmadfachrurochim.backendfitsense.models.Measurement;

import java.time.OffsetDateTime;
import java.util.List;

import org.springframework.jdbc.core.simple.JdbcClient;
import org.springframework.stereotype.Repository;

@Repository
public class HealthMeasurementRepository {

    private final JdbcClient jdbc;

    public HealthMeasurementRepository(JdbcClient jdbc) {
        this.jdbc = jdbc;
    }

    public List<Measurement> list(
            String uid, String metric, OffsetDateTime from, OffsetDateTime to, int limit) {
        return jdbc.sql("""
                        SELECT id, uid, metric, value, unit, source, recorded_at, created_at
                        FROM health_measurements
                        WHERE uid = :uid
                          AND (:metric::text IS NULL OR metric = :metric)
                          AND (:from::timestamptz IS NULL OR recorded_at >= :from)
                          AND (:to::timestamptz IS NULL OR recorded_at <= :to)
                        ORDER BY recorded_at DESC
                        LIMIT :limit
                        """)
                .param("uid", uid)
                .param("metric", metric)
                .param("from", from)
                .param("to", to)
                .param("limit", limit)
                .query((rs, rowNum) -> {
                    OffsetDateTime recordedAt =
                            rs.getObject("recorded_at", OffsetDateTime.class);
                    OffsetDateTime createdAt =
                            rs.getObject("created_at", OffsetDateTime.class);
                    return new Measurement(
                            rs.getString("id"),
                            rs.getString("uid"),
                            rs.getString("metric"),
                            rs.getDouble("value"),
                            rs.getString("unit"),
                            rs.getString("source"),
                            recordedAt == null ? null : recordedAt.toString(),
                            createdAt == null ? null : createdAt.toString());
                })
                .list();
    }

    public void insert(
            String id, String uid, HealthMetricRow row, String source, OffsetDateTime recordedAt) {
        jdbc.sql("""
                        INSERT INTO health_measurements (id, uid, metric, value, unit, source, recorded_at)
                        VALUES (:id, :uid, :metric, :value, :unit, :source, :recordedAt)
                        """)
                .param("id", id)
                .param("uid", uid)
                .param("metric", row.metric())
                .param("value", row.value())
                .param("unit", row.unit())
                .param("source", source)
                .param("recordedAt", recordedAt)
                .update();
    }
}
