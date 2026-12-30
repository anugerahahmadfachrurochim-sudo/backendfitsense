package com.anugerahahmadfachrurochim.backendfitsense.repositories;

import com.anugerahahmadfachrurochim.backendfitsense.models.NutritionDiary;
import com.anugerahahmadfachrurochim.backendfitsense.models.NutritionEntry;
import com.anugerahahmadfachrurochim.backendfitsense.models.NutritionInput;
import com.anugerahahmadfachrurochim.backendfitsense.models.NutritionTotals;
import com.anugerahahmadfachrurochim.backendfitsense.models.NutritionUpdateInput;

import java.sql.ResultSet;
import java.sql.SQLException;
import java.time.OffsetDateTime;
import java.util.List;
import java.util.Optional;

import org.springframework.jdbc.core.simple.JdbcClient;
import org.springframework.stereotype.Repository;

@Repository
public class NutritionRepository {

    private static final String COLUMNS = """
            id, meal_type, name, calories, protein_g, carbs_g, fat_g, serving_size,
            consumed_at, source
            """;

    private final JdbcClient jdbc;

    public NutritionRepository(JdbcClient jdbc) {
        this.jdbc = jdbc;
    }

    public NutritionDiary diary(String uid, String date) {
        List<NutritionEntry> entries = jdbc.sql("""
                        SELECT %s
                        FROM nutrition_entries
                        WHERE uid = :uid AND consumed_at::date = :date::date
                        ORDER BY consumed_at ASC
                        """.formatted(COLUMNS))
                .param("uid", uid)
                .param("date", date)
                .query(this::map)
                .list();

        double calories = 0;
        double protein = 0;
        double carbs = 0;
        double fat = 0;
        for (NutritionEntry entry : entries) {
            calories += entry.calories();
            protein += entry.proteinG();
            carbs += entry.carbsG();
            fat += entry.fatG();
        }
        return new NutritionDiary(
                date,
                new NutritionTotals(calories, protein, carbs, fat),
                entries);
    }

    /** Entries across a date range, newest first, for the history view. */
    public List<NutritionEntry> history(
            String uid, OffsetDateTime from, OffsetDateTime to, int limit) {
        return jdbc.sql("""
                        SELECT %s
                        FROM nutrition_entries
                        WHERE uid = :uid
                          AND (:from::timestamptz IS NULL OR consumed_at >= :from)
                          AND (:to::timestamptz IS NULL OR consumed_at <= :to)
                        ORDER BY consumed_at DESC
                        LIMIT :limit
                        """.formatted(COLUMNS))
                .param("uid", uid)
                .param("from", from)
                .param("to", to)
                .param("limit", limit)
                .query(this::map)
                .list();
    }

    public Optional<NutritionEntry> insert(
            String uid, String id, NutritionInput input, OffsetDateTime consumedAt) {
        String mealType = input.mealType() == null ? "snack" : input.mealType();
        String source = input.source() == null || input.source().isBlank()
                ? "manual"
                : input.source().trim().toLowerCase();
        return jdbc.sql("""
                        INSERT INTO nutrition_entries (
                            id, uid, meal_type, name, calories, protein_g, carbs_g, fat_g,
                            serving_size, consumed_at, source
                        ) VALUES (
                            :id, :uid, :mealType, :name, :calories, :proteinG, :carbsG, :fatG,
                            :servingSize, :consumedAt, :source
                        )
                        RETURNING %s
                        """.formatted(COLUMNS))
                .param("id", id)
                .param("uid", uid)
                .param("mealType", mealType)
                .param("name", input.name().trim())
                .param("calories", input.calories())
                .param("proteinG", input.proteinG() == null ? 0.0 : input.proteinG())
                .param("carbsG", input.carbsG() == null ? 0.0 : input.carbsG())
                .param("fatG", input.fatG() == null ? 0.0 : input.fatG())
                .param("servingSize", input.servingSize())
                .param("consumedAt", consumedAt)
                .param("source", source)
                .query(this::map)
                .optional();
    }

    public Optional<NutritionEntry> update(
            String uid, String id, NutritionUpdateInput input, OffsetDateTime consumedAt) {
        return jdbc.sql("""
                        UPDATE nutrition_entries SET
                            meal_type = COALESCE(:mealType, meal_type),
                            name = COALESCE(:name, name),
                            calories = COALESCE(:calories, calories),
                            protein_g = COALESCE(:proteinG, protein_g),
                            carbs_g = COALESCE(:carbsG, carbs_g),
                            fat_g = COALESCE(:fatG, fat_g),
                            serving_size = COALESCE(:servingSize, serving_size),
                            consumed_at = COALESCE(:consumedAt, consumed_at)
                        WHERE id = :id AND uid = :uid
                        RETURNING %s
                        """.formatted(COLUMNS))
                .param("id", id)
                .param("uid", uid)
                .param("mealType", input.mealType())
                .param("name", input.name())
                .param("calories", input.calories())
                .param("proteinG", input.proteinG())
                .param("carbsG", input.carbsG())
                .param("fatG", input.fatG())
                .param("servingSize", input.servingSize())
                .param("consumedAt", consumedAt)
                .query(this::map)
                .optional();
    }

    public Optional<NutritionEntry> delete(String uid, String id) {
        return jdbc.sql("""
                        DELETE FROM nutrition_entries
                        WHERE id = :id AND uid = :uid
                        RETURNING %s
                        """.formatted(COLUMNS))
                .param("id", id)
                .param("uid", uid)
                .query(this::map)
                .optional();
    }

    private NutritionEntry map(ResultSet rs, int rowNum) throws SQLException {
        OffsetDateTime consumedAt = rs.getObject("consumed_at", OffsetDateTime.class);
        return new NutritionEntry(
                rs.getString("id"),
                rs.getString("meal_type"),
                rs.getString("name"),
                rs.getDouble("calories"),
                rs.getDouble("protein_g"),
                rs.getDouble("carbs_g"),
                rs.getDouble("fat_g"),
                rs.getString("serving_size"),
                consumedAt == null ? null : consumedAt.toString(),
                rs.getString("source"));
    }
}
