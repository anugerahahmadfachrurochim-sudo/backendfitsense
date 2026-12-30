package com.anugerahahmadfachrurochim.backendfitsense.repositories;

import com.anugerahahmadfachrurochim.backendfitsense.models.Activity;

import java.time.OffsetDateTime;
import java.util.List;
import java.util.Optional;

import org.springframework.jdbc.core.simple.JdbcClient;
import org.springframework.stereotype.Repository;

@Repository
public class ActivityRepository {

    private final JdbcClient jdbc;

    public ActivityRepository(JdbcClient jdbc) {
        this.jdbc = jdbc;
    }

    public List<Activity> list(String uid, OffsetDateTime from, OffsetDateTime to) {
        return jdbc.sql("""
                        SELECT id, uid, kind, title, started_at, duration_minutes, calories,
                               average_heart_rate, source, created_at
                        FROM activities
                        WHERE uid = :uid
                          AND (:from::timestamptz IS NULL OR started_at >= :from)
                          AND (:to::timestamptz IS NULL OR started_at <= :to)
                        ORDER BY started_at DESC
                        LIMIT 100
                        """)
                .param("uid", uid)
                .param("from", from)
                .param("to", to)
                .query((rs, rowNum) -> {
                    OffsetDateTime startedAt =
                            rs.getObject("started_at", OffsetDateTime.class);
                    return new Activity(
                            rs.getString("id"),
                            rs.getString("kind"),
                            rs.getString("title"),
                            startedAt == null ? null : startedAt.toString(),
                            rs.getInt("duration_minutes"),
                            rs.getDouble("calories"),
                            rs.getObject("average_heart_rate") == null
                                    ? null
                                    : rs.getInt("average_heart_rate"),
                            rs.getString("source"));
                })
                .list();
    }

    public void insert(
            String id,
            String uid,
            String kind,
            String title,
            OffsetDateTime startedAt,
            int durationMinutes,
            double calories,
            Integer averageHeartRate,
            String source) {
        jdbc.sql("""
                        INSERT INTO activities (
                            id, uid, kind, title, started_at, duration_minutes, calories,
                            average_heart_rate, source
                        ) VALUES (
                            :id, :uid, :kind, :title, :startedAt, :durationMinutes, :calories,
                            :averageHeartRate, :source
                        )
                        """)
                .param("id", id)
                .param("uid", uid)
                .param("kind", kind)
                .param("title", title)
                .param("startedAt", startedAt)
                .param("durationMinutes", durationMinutes)
                .param("calories", calories)
                .param("averageHeartRate", averageHeartRate)
                .param("source", source)
                .update();
    }

    public Optional<Activity> findById(String uid, String id) {
        return jdbc.sql("""
                        SELECT id, uid, kind, title, started_at, duration_minutes, calories,
                               average_heart_rate, source, created_at
                        FROM activities
                        WHERE id::text = :id AND uid = :uid
                        LIMIT 1
                        """)
                .param("id", id)
                .param("uid", uid)
                .query((rs, rowNum) -> {
                    OffsetDateTime startedAt =
                            rs.getObject("started_at", OffsetDateTime.class);
                    return new Activity(
                            rs.getString("id"),
                            rs.getString("kind"),
                            rs.getString("title"),
                            startedAt == null ? null : startedAt.toString(),
                            rs.getInt("duration_minutes"),
                            rs.getDouble("calories"),
                            rs.getObject("average_heart_rate") == null
                                    ? null
                                    : rs.getInt("average_heart_rate"),
                            rs.getString("source"));
                })
                .optional();
    }

    public int delete(String uid, String id) {
        return jdbc.sql("""
                        DELETE FROM activities
                        WHERE id::text = :id AND uid = :uid
                        """)
                .param("id", id)
                .param("uid", uid)
                .update();
    }
}
