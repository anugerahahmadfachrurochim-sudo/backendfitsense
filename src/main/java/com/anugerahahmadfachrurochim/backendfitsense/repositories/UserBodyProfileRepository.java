package com.anugerahahmadfachrurochim.backendfitsense.repositories;

import com.anugerahahmadfachrurochim.backendfitsense.models.UserBodyProfile;
import com.anugerahahmadfachrurochim.backendfitsense.models.UserBodyProfileInput;

import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.Optional;

import org.springframework.jdbc.core.simple.JdbcClient;
import org.springframework.stereotype.Repository;

@Repository
public class UserBodyProfileRepository {

    private static final String COLUMNS = """
            gender, birth_date::text AS birth_date, height_cm, weight_kg, waist_cm,
            fitness_level, hand_dominance, exercise_target
            """;

    private final JdbcClient jdbc;

    public UserBodyProfileRepository(JdbcClient jdbc) {
        this.jdbc = jdbc;
    }

    public Optional<UserBodyProfile> find(String uid) {
        return jdbc.sql("SELECT " + COLUMNS + " FROM body_profiles WHERE uid = :uid")
                .param("uid", uid)
                .query(this::map)
                .optional();
    }

    public Optional<UserBodyProfile> upsert(String uid, UserBodyProfileInput input) {
        return jdbc.sql("""
                        INSERT INTO body_profiles (
                            uid, gender, birth_date, height_cm, weight_kg, waist_cm,
                            fitness_level, hand_dominance, exercise_target
                        ) VALUES (
                            :uid, :gender, :birthDate::date, :heightCm, :weightKg, :waistCm,
                            :fitnessLevel, :handDominance, :exerciseTarget
                        )
                        ON CONFLICT (uid) DO UPDATE SET
                            gender = EXCLUDED.gender,
                            birth_date = EXCLUDED.birth_date,
                            height_cm = EXCLUDED.height_cm,
                            weight_kg = EXCLUDED.weight_kg,
                            waist_cm = EXCLUDED.waist_cm,
                            fitness_level = EXCLUDED.fitness_level,
                            hand_dominance = EXCLUDED.hand_dominance,
                            exercise_target = EXCLUDED.exercise_target,
                            updated_at = NOW()
                        RETURNING %s
                        """.formatted(COLUMNS))
                .param("uid", uid)
                .param("gender", input.gender())
                .param("birthDate", input.birthDate())
                .param("heightCm", input.heightCm())
                .param("weightKg", input.weightKg())
                .param("waistCm", input.waistCm())
                .param("fitnessLevel", input.fitnessLevel())
                .param("handDominance", input.handDominance())
                .param("exerciseTarget", input.exerciseTarget())
                .query(this::map)
                .optional();
    }

    private UserBodyProfile map(ResultSet rs, int rowNum) throws SQLException {
        return UserBodyProfile.of(
                rs.getString("gender"),
                rs.getString("birth_date"),
                nullableDouble(rs, "height_cm"),
                nullableDouble(rs, "weight_kg"),
                nullableDouble(rs, "waist_cm"),
                rs.getString("fitness_level"),
                rs.getString("hand_dominance"),
                rs.getString("exercise_target"));
    }

    private Double nullableDouble(ResultSet rs, String column) throws SQLException {
        double value = rs.getDouble(column);
        return rs.wasNull() ? null : value;
    }
}
