package com.anugerahahmadfachrurochim.backendfitsense.repositories;

import com.anugerahahmadfachrurochim.backendfitsense.data.row.HealthSummaryStats;


import java.time.OffsetDateTime;

import org.springframework.jdbc.core.simple.JdbcClient;
import org.springframework.stereotype.Repository;

@Repository
public class HealthSummaryRepository {

    private final JdbcClient jdbc;

    public HealthSummaryRepository(JdbcClient jdbc) {
        this.jdbc = jdbc;
    }

    public HealthSummaryStats stats(String uid, String today) {
        return jdbc.sql("""
                        SELECT COUNT(*)::int AS readings_count,
                               AVG(value)::float8 AS avg_hr,
                               MIN(value)::int AS min_hr,
                               MAX(value)::int AS max_hr,
                               MAX(recorded_at) AS last_measured_at
                        FROM health_measurements
                        WHERE uid = :uid AND metric = 'heart_rate' AND recorded_at::date = :today::date
                        """)
                .param("uid", uid)
                .param("today", today)
                .query((rs, rowNum) -> {
                    OffsetDateTime last =
                            rs.getObject("last_measured_at", OffsetDateTime.class);
                    return new HealthSummaryStats(
                            rs.getInt("readings_count"),
                            nullableRounded(rs.getObject("avg_hr")),
                            nullableInt(rs.getObject("min_hr")),
                            nullableInt(rs.getObject("max_hr")),
                            last == null ? null : last.toString());
                })
                .single();
    }

    private Integer nullableInt(Object value) {
        return value == null ? null : ((Number) value).intValue();
    }

    private Integer nullableRounded(Object value) {
        return value == null ? null : (int) Math.round(((Number) value).doubleValue());
    }
}
