package com.anugerahahmadfachrurochim.backendfitsense.repositories;

import com.anugerahahmadfachrurochim.backendfitsense.models.FoodCatalogModels.FoodItem;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.List;
import org.springframework.jdbc.core.simple.JdbcClient;
import org.springframework.stereotype.Repository;

@Repository
public class FoodCatalogRepository {

    private static final String COLUMNS = """
            id, external_code, name_id, name_en, dataset_source, default_meal_type,
            calories_per_100g, protein_per_100g, carbs_per_100g, fat_per_100g,
            default_serving_g, serving_label
            """;

    private final JdbcClient jdbc;

    public FoodCatalogRepository(JdbcClient jdbc) {
        this.jdbc = jdbc;
    }

    public List<FoodItem> search(String query, String locale, int limit) {
        String normalized = query == null ? "" : query.trim().toLowerCase();
        String pattern = "%" + normalized + "%";
        return jdbc.sql("""
                        SELECT %s
                        FROM food_catalog
                        WHERE :q = ''
                           OR LOWER(name_id) LIKE :pattern
                           OR LOWER(name_en) LIKE :pattern
                           OR LOWER(COALESCE(external_code, '')) = :q
                        ORDER BY
                          CASE
                            WHEN :q <> '' AND (LOWER(name_id) LIKE :prefix OR LOWER(name_en) LIKE :prefix) THEN 0
                            ELSE 1
                          END,
                          name_id ASC
                        LIMIT :limit
                        """.formatted(COLUMNS))
                .param("q", normalized)
                .param("pattern", pattern)
                .param("prefix", normalized + "%")
                .param("limit", limit)
                .query((rs, rowNum) -> map(rs, locale))
                .list();
    }

    public void upsert(FoodItem item) {
        jdbc.sql("""
                        INSERT INTO food_catalog (
                            id, external_code, name_id, name_en, dataset_source, default_meal_type,
                            calories_per_100g, protein_per_100g, carbs_per_100g, fat_per_100g,
                            default_serving_g, serving_label
                        ) VALUES (
                            :id, :externalCode, :nameId, :nameEn, :datasetSource, :defaultMealType,
                            :caloriesPer100g, :proteinPer100g, :carbsPer100g, :fatPer100g,
                            :defaultServingG, :servingLabel
                        )
                        ON CONFLICT (id) DO UPDATE SET
                            external_code = EXCLUDED.external_code,
                            name_en = EXCLUDED.name_en,
                            dataset_source = EXCLUDED.dataset_source,
                            calories_per_100g = EXCLUDED.calories_per_100g,
                            protein_per_100g = EXCLUDED.protein_per_100g,
                            carbs_per_100g = EXCLUDED.carbs_per_100g,
                            fat_per_100g = EXCLUDED.fat_per_100g,
                            default_serving_g = EXCLUDED.default_serving_g,
                            serving_label = EXCLUDED.serving_label
                        """)
                .param("id", item.id())
                .param("externalCode", item.externalCode())
                .param("nameId", item.nameId())
                .param("nameEn", item.nameEn())
                .param("datasetSource", item.datasetSource())
                .param("defaultMealType", item.defaultMealType())
                .param("caloriesPer100g", item.caloriesPer100g())
                .param("proteinPer100g", item.proteinPer100g())
                .param("carbsPer100g", item.carbsPer100g())
                .param("fatPer100g", item.fatPer100g())
                .param("defaultServingG", item.defaultServingG())
                .param("servingLabel", item.servingLabel())
                .update();
    }

    private FoodItem map(ResultSet rs, String locale) throws SQLException {
        String nameId = rs.getString("name_id");
        String nameEn = rs.getString("name_en");
        boolean isEn = locale != null && locale.toLowerCase().startsWith("en");
        String display = isEn ? nameEn : nameId;
        return new FoodItem(
                rs.getString("id"),
                rs.getString("external_code"),
                display,
                nameId,
                nameEn,
                rs.getString("dataset_source"),
                rs.getString("default_meal_type"),
                rs.getDouble("calories_per_100g"),
                rs.getDouble("protein_per_100g"),
                rs.getDouble("carbs_per_100g"),
                rs.getDouble("fat_per_100g"),
                rs.getDouble("default_serving_g"),
                rs.getString("serving_label"));
    }
}
