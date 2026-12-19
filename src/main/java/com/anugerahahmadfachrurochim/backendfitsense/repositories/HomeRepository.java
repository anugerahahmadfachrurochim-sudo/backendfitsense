package com.anugerahahmadfachrurochim.backendfitsense.repositories;

import com.anugerahahmadfachrurochim.backendfitsense.models.HomeAggregates;
import com.anugerahahmadfachrurochim.backendfitsense.models.HomeInsight;

import java.time.OffsetDateTime;
import java.util.List;

import org.springframework.jdbc.core.simple.JdbcClient;
import org.springframework.stereotype.Repository;
import tools.jackson.databind.JsonNode;
import tools.jackson.databind.ObjectMapper;

@Repository
public class HomeRepository {

    private final JdbcClient jdbc;
    private final ObjectMapper objectMapper;

    public HomeRepository(JdbcClient jdbc, ObjectMapper objectMapper) {
        this.jdbc = jdbc;
        this.objectMapper = objectMapper;
    }

    public HomeAggregates aggregates(String uid, OffsetDateTime from) {
        var activity = jdbc.sql("""
                        SELECT COALESCE(SUM(duration_minutes),0)::int AS minutes,
                               COALESCE(SUM(calories),0)::float8 AS calories
                        FROM activities
                        WHERE uid = :uid AND started_at >= :from
                        """)
                .param("uid", uid)
                .param("from", from)
                .query((rs, rowNum) ->
                        new double[]{
                                rs.getInt("minutes"), rs.getDouble("calories")
                        })
                .optional();

        int minutes = activity.map(values -> (int) values[0]).orElse(0);
        double calories = activity.map(values -> values[1]).orElse(0.0);

        int workouts = jdbc.sql("""
                        SELECT COUNT(*)::int AS completed
                        FROM workout_sessions
                        WHERE uid = :uid AND completed_at >= :from
                        """)
                .param("uid", uid)
                .param("from", from)
                .query(Integer.class)
                .single();

        double averageHeartRate = jdbc.sql("""
                        SELECT COALESCE(AVG(value),0)::float8 AS avg_hr
                        FROM health_measurements
                        WHERE uid = :uid AND metric = 'heart_rate' AND recorded_at >= :from
                        """)
                .param("uid", uid)
                .param("from", from)
                .query(Double.class)
                .single();

        int activeDays = jdbc.sql("""
                        SELECT COUNT(DISTINCT started_at::date)::int AS days
                        FROM activities
                        WHERE uid = :uid AND started_at >= :from
                        """)
                .param("uid", uid)
                .param("from", from)
                .query(Integer.class)
                .single();

        return new HomeAggregates(
                minutes, calories, workouts, (int) Math.round(averageHeartRate), activeDays);
    }

    public List<HomeInsight> insights(String uid, String locale) {
        return jdbc.sql("""
                        SELECT id, category, priority, title, summary, evidence::text AS evidence,
                               recommended_actions::text AS recommended_actions, disclaimer, model_version
                        FROM insights
                        WHERE uid = :uid AND locale = :locale
                        ORDER BY generated_at DESC
                        LIMIT 3
                        """)
                .param("uid", uid)
                .param("locale", locale)
                .query((rs, rowNum) -> new HomeInsight(
                        rs.getString("id"),
                        rs.getString("category"),
                        rs.getString("priority"),
                        rs.getString("title"),
                        rs.getString("summary"),
                        json(rs.getString("evidence")),
                        json(rs.getString("recommended_actions")),
                        rs.getString("disclaimer"),
                        rs.getString("model_version")))
                .list();
    }

    private JsonNode json(String value) {
        try {
            return objectMapper.readTree(value);
        } catch (Exception exception) {
            return objectMapper.createArrayNode();
        }
    }
}
