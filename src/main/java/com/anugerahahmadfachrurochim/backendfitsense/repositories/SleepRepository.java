package com.anugerahahmadfachrurochim.backendfitsense.repositories;

import com.anugerahahmadfachrurochim.backendfitsense.models.SleepModels.SleepSession;
import com.anugerahahmadfachrurochim.backendfitsense.models.SleepModels.SleepSessionInput;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.time.OffsetDateTime;
import java.util.List;
import java.util.Optional;
import org.springframework.jdbc.core.simple.JdbcClient;
import org.springframework.stereotype.Repository;

@Repository
public class SleepRepository {

    private static final String COLUMNS = """
            id, bedtime, wake_time, duration_minutes, quality_score,
            smart_wake_window_minutes, awakenings, deep_minutes, rem_minutes,
            light_minutes, note, source, created_at
            """;

    private final JdbcClient jdbc;

    public SleepRepository(JdbcClient jdbc) {
        this.jdbc = jdbc;
    }

    public List<SleepSession> list(String uid, OffsetDateTime since, int limit) {
        return jdbc.sql("""
                        SELECT %s
                        FROM sleep_sessions
                        WHERE uid = :uid
                          AND (:since::timestamptz IS NULL OR wake_time >= :since)
                        ORDER BY wake_time DESC
                        LIMIT :limit
                        """.formatted(COLUMNS))
                .param("uid", uid)
                .param("since", since)
                .param("limit", limit)
                .query(this::map)
                .list();
    }

    public Optional<SleepSession> insert(
            String uid,
            String id,
            OffsetDateTime bedtime,
            OffsetDateTime wakeTime,
            int durationMinutes,
            int qualityScore,
            int smartWakeWindowMinutes,
            int awakenings,
            SleepSessionInput input,
            String source) {
        return jdbc.sql("""
                        INSERT INTO sleep_sessions (
                            id, uid, bedtime, wake_time, duration_minutes, quality_score,
                            smart_wake_window_minutes, awakenings, deep_minutes, rem_minutes,
                            light_minutes, note, source
                        ) VALUES (
                            :id, :uid, :bedtime, :wakeTime, :durationMinutes, :qualityScore,
                            :smartWakeWindowMinutes, :awakenings, :deepMinutes, :remMinutes,
                            :lightMinutes, :note, :source
                        )
                        RETURNING %s
                        """.formatted(COLUMNS))
                .param("id", id)
                .param("uid", uid)
                .param("bedtime", bedtime)
                .param("wakeTime", wakeTime)
                .param("durationMinutes", durationMinutes)
                .param("qualityScore", qualityScore)
                .param("smartWakeWindowMinutes", smartWakeWindowMinutes)
                .param("awakenings", awakenings)
                .param("deepMinutes", input.deepMinutes())
                .param("remMinutes", input.remMinutes())
                .param("lightMinutes", input.lightMinutes())
                .param("note", input.note() == null || input.note().isBlank() ? null : input.note().trim())
                .param("source", source)
                .query(this::map)
                .optional();
    }

    public Optional<SleepSession> delete(String uid, String id) {
        return jdbc.sql("""
                        DELETE FROM sleep_sessions
                        WHERE id = :id AND uid = :uid
                        RETURNING %s
                        """.formatted(COLUMNS))
                .param("id", id)
                .param("uid", uid)
                .query(this::map)
                .optional();
    }

    private SleepSession map(ResultSet rs, int rowNum) throws SQLException {
        OffsetDateTime bedtime = rs.getObject("bedtime", OffsetDateTime.class);
        OffsetDateTime wakeTime = rs.getObject("wake_time", OffsetDateTime.class);
        OffsetDateTime createdAt = rs.getObject("created_at", OffsetDateTime.class);
        return new SleepSession(
                rs.getString("id"),
                bedtime == null ? null : bedtime.toString(),
                wakeTime == null ? null : wakeTime.toString(),
                rs.getInt("duration_minutes"),
                rs.getInt("quality_score"),
                rs.getInt("smart_wake_window_minutes"),
                rs.getInt("awakenings"),
                (Integer) rs.getObject("deep_minutes"),
                (Integer) rs.getObject("rem_minutes"),
                (Integer) rs.getObject("light_minutes"),
                rs.getString("note"),
                rs.getString("source"),
                createdAt == null ? null : createdAt.toString());
    }
}
