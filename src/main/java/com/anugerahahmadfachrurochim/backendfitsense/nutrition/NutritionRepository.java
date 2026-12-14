package com.anugerahahmadfachrurochim.backendfitsense.nutrition;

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

    public Optional<NutritionEntry> insert(
            String uid, String id, NutritionInput input, OffsetDateTime consumedAt) {
        String mealType = input.mealType() == null ? "snack" : input.mealType();
        return jdbc.sql("""
                INSERT INTO nutrition_entries (
                    id, uid, meal_type, name, calories, protein_g, carbs_g, fat_g,
                    serving_size, consumed_at
                ) VALUES (
                    :id, :uid, :mealType, :name, :calories, :proteinG, :carbsG, :fatG,
                    :servingSize, :consumedAt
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
