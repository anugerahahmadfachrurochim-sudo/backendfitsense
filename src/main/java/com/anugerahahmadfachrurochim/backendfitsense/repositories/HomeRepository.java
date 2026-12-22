package com.anugerahahmadfachrurochim.backendfitsense.repositories;

import com.anugerahahmadfachrurochim.backendfitsense.models.HomeAggregates;
import com.anugerahahmadfachrurochim.backendfitsense.models.HomeDaily;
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

    /** Streak, goals, today's intake, body data, and the last workout. */
    public HomeDaily daily(String uid, String locale) {
        int streak = jdbc.sql("""
                        WITH days AS (
                            SELECT started_at::date AS day FROM activities WHERE uid = :uid
                            UNION
                            SELECT completed_at::date FROM workout_sessions WHERE uid = :uid
                        ), ranked AS (
                            SELECT day, ROW_NUMBER() OVER (ORDER BY day DESC) AS rn FROM days
                        ), anchor AS (
                            SELECT MAX(day) AS last_day FROM days
                        )
                        SELECT COUNT(*)::int
                        FROM ranked, anchor
                        WHERE anchor.last_day IS NOT NULL
                          AND ranked.day = anchor.last_day - (ranked.rn - 1)::int
                        """)
                .param("uid", uid)
                .query(Integer.class)
                .single();

        double consumed = jdbc.sql("""
                        SELECT COALESCE(SUM(calories),0)::float8
                        FROM nutrition_entries
                        WHERE uid = :uid AND consumed_at::date = CURRENT_DATE
                        """)
                .param("uid", uid)
                .query(Double.class)
                .single();

        var goals = jdbc.sql("""
                        SELECT daily_calorie_target, daily_active_minutes, weekly_workout_target
                        FROM user_goals
                        WHERE uid = :uid
                        """)
                .param("uid", uid)
                .query((rs, rowNum) -> new int[]{
                        rs.getInt("daily_calorie_target"),
                        rs.getInt("daily_active_minutes"),
                        rs.getInt("weekly_workout_target")})
                .optional();
        int calorieTarget = goals.map(values -> values[0]).orElse(2000);
        int activeTarget = goals.map(values -> values[1]).orElse(30);
        int workoutTarget = goals.map(values -> values[2]).orElse(3);

        Double weight = jdbc.sql("""
                        SELECT weight_kg FROM body_metrics
                        WHERE uid = :uid AND weight_kg IS NOT NULL
                        ORDER BY measured_at DESC
                        LIMIT 1
                        """)
                .param("uid", uid)
                .query((rs, rowNum) -> rs.getObject("weight_kg", Double.class))
                .optional()
                .orElseGet(() -> jdbc.sql(
                                "SELECT weight_kg FROM users WHERE uid = :uid")
                        .param("uid", uid)
                        .query((rs, rowNum) -> rs.getObject("weight_kg", Double.class))
                        .optional()
                        .orElse(null));

        Double height = jdbc.sql("SELECT height_cm FROM users WHERE uid = :uid")
                .param("uid", uid)
                .query((rs, rowNum) -> rs.getObject("height_cm", Double.class))
                .optional()
                .orElse(null);

        var lastWorkout = jdbc.sql("""
                        SELECT s.completed_at,
                               CASE WHEN :locale = 'en'
                                   THEN COALESCE(p.title_en, p.title)
                                   ELSE p.title END AS title
                        FROM workout_sessions s
                        LEFT JOIN workout_plans p ON p.id = s.plan_id
                        WHERE s.uid = :uid
                        ORDER BY s.completed_at DESC
                        LIMIT 1
                        """)
                .param("uid", uid)
                .param("locale", locale)
                .query((rs, rowNum) -> {
                    OffsetDateTime completedAt =
                            rs.getObject("completed_at", OffsetDateTime.class);
                    return new String[]{
                            rs.getString("title"),
                            completedAt == null ? null : completedAt.toString()};
                })
                .optional();

        return new HomeDaily(
                streak,
                consumed,
                calorieTarget,
                activeTarget,
                workoutTarget,
                weight,
                height,
                lastWorkout.map(values -> values[0]).orElse(null),
                lastWorkout.map(values -> values[1]).orElse(null));
    }

    public List<HomeInsight> insights(String uid, String locale) {
        List<HomeInsight> rows = jdbc.sql("""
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
        // The rules run daily, so the same insight can be stored several
        // times; keep the newest row per title.
        java.util.Map<String, HomeInsight> unique = new java.util.LinkedHashMap<>();
        for (HomeInsight row : rows) {
            unique.putIfAbsent(row.title(), row);
        }
        return List.copyOf(unique.values());
    }

    private JsonNode json(String value) {
        try {
            return objectMapper.readTree(value);
        } catch (Exception exception) {
            return objectMapper.createArrayNode();
        }
    }
}
