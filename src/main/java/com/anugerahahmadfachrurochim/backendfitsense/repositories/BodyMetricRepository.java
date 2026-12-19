package com.anugerahahmadfachrurochim.backendfitsense.repositories;

import com.anugerahahmadfachrurochim.backendfitsense.models.BodyMetric;
import com.anugerahahmadfachrurochim.backendfitsense.models.BodyMetricInput;
import com.anugerahahmadfachrurochim.backendfitsense.models.BodyMetricUpdateInput;

import java.sql.ResultSet;
import java.sql.SQLException;
import java.time.OffsetDateTime;
import java.util.List;
import java.util.Optional;

import org.springframework.jdbc.core.simple.JdbcClient;
import org.springframework.stereotype.Repository;

@Repository
public class BodyMetricRepository {

    private static final String COLUMNS = """
            id, weight_kg, body_fat_percent, muscle_mass_kg, waist_cm, measured_at, source
            """;

    private final JdbcClient jdbc;

    public BodyMetricRepository(JdbcClient jdbc) {
        this.jdbc = jdbc;
    }

    public List<BodyMetric> list(String uid) {
        return jdbc.sql("""
                        SELECT %s
                        FROM body_metrics
                        WHERE uid = :uid
                        ORDER BY measured_at DESC
                        LIMIT 100
                        """.formatted(COLUMNS))
                .param("uid", uid)
                .query(this::map)
                .list();
    }

    public Optional<BodyMetric> insert(
            String uid, String id, BodyMetricInput input, OffsetDateTime measuredAt) {
        return jdbc.sql("""
                        INSERT INTO body_metrics (
                            id, uid, weight_kg, body_fat_percent, muscle_mass_kg, waist_cm, measured_at
                        ) VALUES (
                            :id, :uid, :weightKg, :bodyFatPercent, :muscleMassKg, :waistCm, :measuredAt
                        )
                        RETURNING %s
                        """.formatted(COLUMNS))
                .param("id", id)
                .param("uid", uid)
                .param("weightKg", input.weightKg())
                .param("bodyFatPercent", input.bodyFatPercent())
                .param("muscleMassKg", input.muscleMassKg())
                .param("waistCm", input.waistCm())
                .param("measuredAt", measuredAt)
                .query(this::map)
                .optional();
    }

    public Optional<BodyMetric> update(
            String uid, String id, BodyMetricUpdateInput input, OffsetDateTime measuredAt) {
        return jdbc.sql("""
                        UPDATE body_metrics SET
                            weight_kg = COALESCE(:weightKg, weight_kg),
                            body_fat_percent = COALESCE(:bodyFatPercent, body_fat_percent),
                            muscle_mass_kg = COALESCE(:muscleMassKg, muscle_mass_kg),
                            waist_cm = COALESCE(:waistCm, waist_cm),
                            measured_at = COALESCE(:measuredAt, measured_at)
                        WHERE id = :id AND uid = :uid
                        RETURNING %s
                        """.formatted(COLUMNS))
                .param("id", id)
                .param("uid", uid)
                .param("weightKg", input.weightKg())
                .param("bodyFatPercent", input.bodyFatPercent())
                .param("muscleMassKg", input.muscleMassKg())
                .param("waistCm", input.waistCm())
                .param("measuredAt", measuredAt)
                .query(this::map)
                .optional();
    }

    public Optional<BodyMetric> delete(String uid, String id) {
        return jdbc.sql("""
                        DELETE FROM body_metrics
                        WHERE id = :id AND uid = :uid
                        RETURNING %s
                        """.formatted(COLUMNS))
                .param("id", id)
                .param("uid", uid)
                .query(this::map)
                .optional();
    }

    private BodyMetric map(ResultSet rs, int rowNum) throws SQLException {
        OffsetDateTime measuredAt = rs.getObject("measured_at", OffsetDateTime.class);
        return new BodyMetric(
                rs.getString("id"),
                nullableDouble(rs, "weight_kg"),
                nullableDouble(rs, "body_fat_percent"),
                nullableDouble(rs, "muscle_mass_kg"),
                nullableDouble(rs, "waist_cm"),
                measuredAt == null ? null : measuredAt.toString(),
                rs.getString("source"));
    }

    private Double nullableDouble(ResultSet rs, String column) throws SQLException {
        double value = rs.getDouble(column);
        return rs.wasNull() ? null : value;
    }
}
