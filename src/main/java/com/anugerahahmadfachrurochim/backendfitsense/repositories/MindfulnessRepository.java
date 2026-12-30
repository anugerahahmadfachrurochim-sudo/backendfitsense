package com.anugerahahmadfachrurochim.backendfitsense.repositories;

import com.anugerahahmadfachrurochim.backendfitsense.models.MindfulnessModels.MindfulnessSession;
import com.anugerahahmadfachrurochim.backendfitsense.models.MindfulnessModels.MindfulnessSessionInput;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.time.OffsetDateTime;
import java.util.List;
import java.util.Optional;
import org.springframework.jdbc.core.simple.JdbcClient;
import org.springframework.stereotype.Repository;

@Repository
public class MindfulnessRepository {

    private static final String COLUMNS = """
            id, kind, title, duration_seconds, cycles, stress_before, stress_after,
            mood, note, source, started_at, created_at
            """;

    private final JdbcClient jdbc;

    public MindfulnessRepository(JdbcClient jdbc) {
        this.jdbc = jdbc;
    }

    public List<MindfulnessSession> list(String uid, OffsetDateTime since, int limit) {
        return jdbc.sql("""
                        SELECT %s
                        FROM mindfulness_sessions
                        WHERE uid = :uid
                          AND (:since::timestamptz IS NULL OR started_at >= :since)
                        ORDER BY started_at DESC
                        LIMIT :limit
                        """.formatted(COLUMNS))
                .param("uid", uid)
                .param("since", since)
                .param("limit", limit)
                .query(this::map)
                .list();
    }

    public Optional<MindfulnessSession> insert(
            String uid,
            String id,
            String kind,
            String title,
            int durationSeconds,
            int cycles,
            MindfulnessSessionInput input,
            String source,
            OffsetDateTime startedAt) {
        return jdbc.sql("""
                        INSERT INTO mindfulness_sessions (
                            id, uid, kind, title, duration_seconds, cycles,
                            stress_before, stress_after, mood, note, source, started_at
                        ) VALUES (
                            :id, :uid, :kind, :title, :durationSeconds, :cycles,
                            :stressBefore, :stressAfter, :mood, :note, :source, :startedAt
                        )
                        RETURNING %s
                        """.formatted(COLUMNS))
                .param("id", id)
                .param("uid", uid)
                .param("kind", kind)
                .param("title", title)
                .param("durationSeconds", durationSeconds)
                .param("cycles", cycles)
                .param("stressBefore", input.stressBefore())
                .param("stressAfter", input.stressAfter())
                .param("mood", input.mood() == null || input.mood().isBlank() ? null : input.mood().trim())
                .param("note", input.note() == null || input.note().isBlank() ? null : input.note().trim())
                .param("source", source)
                .param("startedAt", startedAt)
                .query(this::map)
                .optional();
    }

    public Optional<MindfulnessSession> delete(String uid, String id) {
        return jdbc.sql("""
                        DELETE FROM mindfulness_sessions
                        WHERE id = :id AND uid = :uid
                        RETURNING %s
                        """.formatted(COLUMNS))
                .param("id", id)
                .param("uid", uid)
                .query(this::map)
                .optional();
    }

    private MindfulnessSession map(ResultSet rs, int rowNum) throws SQLException {
        OffsetDateTime startedAt = rs.getObject("started_at", OffsetDateTime.class);
        OffsetDateTime createdAt = rs.getObject("created_at", OffsetDateTime.class);
        return new MindfulnessSession(
                rs.getString("id"),
                rs.getString("kind"),
                rs.getString("title"),
                rs.getInt("duration_seconds"),
                rs.getInt("cycles"),
                (Integer) rs.getObject("stress_before"),
                (Integer) rs.getObject("stress_after"),
                rs.getString("mood"),
                rs.getString("note"),
                rs.getString("source"),
                startedAt == null ? null : startedAt.toString(),
                createdAt == null ? null : createdAt.toString());
    }
}
