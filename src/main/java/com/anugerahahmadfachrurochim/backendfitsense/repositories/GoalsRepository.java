package com.anugerahahmadfachrurochim.backendfitsense.repositories;

import com.anugerahahmadfachrurochim.backendfitsense.models.GoalsInput;
import com.anugerahahmadfachrurochim.backendfitsense.models.UserGoals;

import java.util.List;
import java.util.Optional;

import org.springframework.jdbc.core.simple.JdbcClient;
import org.springframework.stereotype.Repository;

@Repository
public class GoalsRepository {

    private static final String SELECT = """
            SELECT daily_calorie_target, daily_active_minutes, daily_step_target,
                   weekly_workout_target, target_weight_kg, updated_at::text AS updated_at
            FROM user_goals
            WHERE uid = :uid
            LIMIT 1
            """;

    private static final String UPSERT = """
            INSERT INTO user_goals (
                uid, daily_calorie_target, daily_active_minutes, daily_step_target,
                weekly_workout_target, target_weight_kg
            ) VALUES (
                :uid, COALESCE(:dailyCalorieTarget, 2000), COALESCE(:dailyActiveMinutes, 30),
                COALESCE(:dailyStepTarget, 8000), COALESCE(:weeklyWorkoutTarget, 3),
                :targetWeightKg
            )
            ON CONFLICT (uid) DO UPDATE SET
                daily_calorie_target =
                    COALESCE(EXCLUDED.daily_calorie_target, user_goals.daily_calorie_target),
                daily_active_minutes =
                    COALESCE(EXCLUDED.daily_active_minutes, user_goals.daily_active_minutes),
                daily_step_target =
                    COALESCE(EXCLUDED.daily_step_target, user_goals.daily_step_target),
                weekly_workout_target =
                    COALESCE(EXCLUDED.weekly_workout_target, user_goals.weekly_workout_target),
                target_weight_kg =
                    COALESCE(EXCLUDED.target_weight_kg, user_goals.target_weight_kg),
                updated_at = NOW()
            RETURNING daily_calorie_target, daily_active_minutes, daily_step_target,
                      weekly_workout_target, target_weight_kg, updated_at::text AS updated_at
            """;

    private final JdbcClient jdbc;

    public GoalsRepository(JdbcClient jdbc) {
        this.jdbc = jdbc;
    }

    public Optional<UserGoals> find(String uid) {
        return jdbc.sql(SELECT).param("uid", uid).query(this::map).optional();
    }

    public Optional<UserGoals> upsert(String uid, GoalsInput input) {
        Optional<UserGoals> saved = jdbc.sql(UPSERT)
                .param("uid", uid)
                .param("dailyCalorieTarget", input.dailyCalorieTarget())
                .param("dailyActiveMinutes", input.dailyActiveMinutes())
                .param("dailyStepTarget", input.dailyStepTarget())
                .param("weeklyWorkoutTarget", input.weeklyWorkoutTarget())
                .param("targetWeightKg", input.targetWeightKg())
                .query(this::map)
                .optional();
        saved.ifPresent(goals -> recordHistory(uid, goals));
        return saved;
    }

    /** One snapshot per goals change, newest first. */
    public List<UserGoals> history(String uid, int limit) {
        return jdbc.sql("""
                        SELECT daily_calorie_target, daily_active_minutes, daily_step_target,
                               weekly_workout_target, target_weight_kg,
                               recorded_at::text AS updated_at
                        FROM user_goals_history
                        WHERE uid = :uid
                        ORDER BY recorded_at DESC
                        LIMIT :limit
                        """)
                .param("uid", uid)
                .param("limit", limit)
                .query(this::map)
                .list();
    }

    private void recordHistory(String uid, UserGoals goals) {
        jdbc.sql("""
                        INSERT INTO user_goals_history (
                            uid, daily_calorie_target, daily_active_minutes,
                            daily_step_target, weekly_workout_target, target_weight_kg
                        ) VALUES (
                            :uid, :dailyCalorieTarget, :dailyActiveMinutes,
                            :dailyStepTarget, :weeklyWorkoutTarget, :targetWeightKg
                        )
                        """)
                .param("uid", uid)
                .param("dailyCalorieTarget", goals.dailyCalorieTarget())
                .param("dailyActiveMinutes", goals.dailyActiveMinutes())
                .param("dailyStepTarget", goals.dailyStepTarget())
                .param("weeklyWorkoutTarget", goals.weeklyWorkoutTarget())
                .param("targetWeightKg", goals.targetWeightKg())
                .update();
    }

    private UserGoals map(java.sql.ResultSet rs, int rowNum) throws java.sql.SQLException {
        return new UserGoals(
                rs.getInt("daily_calorie_target"),
                rs.getInt("daily_active_minutes"),
                rs.getInt("daily_step_target"),
                rs.getInt("weekly_workout_target"),
                rs.getObject("target_weight_kg") == null ? null : rs.getDouble("target_weight_kg"),
                rs.getString("updated_at"));
    }
}
