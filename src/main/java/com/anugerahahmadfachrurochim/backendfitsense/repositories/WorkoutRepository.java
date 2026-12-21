package com.anugerahahmadfachrurochim.backendfitsense.repositories;

import com.anugerahahmadfachrurochim.backendfitsense.data.row.WorkoutExerciseRow;
import com.anugerahahmadfachrurochim.backendfitsense.data.row.WorkoutPlanRow;
import com.anugerahahmadfachrurochim.backendfitsense.data.row.WorkoutPlanTitle;
import com.anugerahahmadfachrurochim.backendfitsense.data.row.WorkoutSessionRow;


import java.time.OffsetDateTime;
import java.util.List;
import java.util.Optional;

import org.springframework.jdbc.core.simple.JdbcClient;
import org.springframework.stereotype.Repository;

@Repository
public class WorkoutRepository {

    private final JdbcClient jdbc;

    public WorkoutRepository(JdbcClient jdbc) {
        this.jdbc = jdbc;
    }

    public int completedSessions(String uid) {
        return jdbc.sql("""
                        SELECT COUNT(*)::int AS c FROM workout_sessions WHERE uid = :uid
                        """)
                .param("uid", uid)
                .query(Integer.class)
                .single();
    }

    public List<WorkoutPlanRow> plans(String category) {
        return jdbc.sql("""
                        SELECT id, title, title_en, description, description_en, duration_minutes,
                               level, is_featured, category, focus, focus_en
                        FROM workout_plans
                        WHERE (:category::text IS NULL OR category = :category)
                        ORDER BY is_featured DESC, category ASC, title ASC
                        LIMIT 50
                        """)
                .param("category", category == null || category.isBlank() ? null : category)
                .query((rs, rowNum) -> new WorkoutPlanRow(
                        rs.getString("id"),
                        rs.getString("title"),
                        rs.getString("title_en"),
                        rs.getString("description"),
                        rs.getString("description_en"),
                        rs.getInt("duration_minutes"),
                        rs.getString("level"),
                        rs.getBoolean("is_featured"),
                        rs.getString("category"),
                        rs.getString("focus"),
                        rs.getString("focus_en")))
                .list();
    }

    public List<WorkoutExerciseRow> exercises(String planId) {
        return jdbc.sql("""
                        SELECT id, name, name_en, instructions, instructions_en, sets, repetitions,
                               duration_seconds, rest_seconds, category, primary_muscles,
                               primary_muscles_en, equipment, equipment_en, difficulty, tips,
                               tips_en, met_value, steps, steps_en
                        FROM workout_exercises
                        WHERE plan_id = :planId
                        ORDER BY sort_order ASC, id ASC
                        """)
                .param("planId", planId)
                .query((rs, rowNum) -> new WorkoutExerciseRow(
                        rs.getString("id"),
                        rs.getString("name"),
                        rs.getString("name_en"),
                        rs.getString("instructions"),
                        rs.getString("instructions_en"),
                        rs.getInt("sets"),
                        rs.getInt("repetitions"),
                        rs.getObject("duration_seconds") == null
                                ? null
                                : rs.getInt("duration_seconds"),
                        rs.getInt("rest_seconds"),
                        rs.getString("category"),
                        rs.getString("primary_muscles"),
                        rs.getString("primary_muscles_en"),
                        rs.getString("equipment"),
                        rs.getString("equipment_en"),
                        rs.getString("difficulty"),
                        rs.getString("tips"),
                        rs.getString("tips_en"),
                        rs.getObject("met_value") == null
                                ? null
                                : rs.getDouble("met_value"),
                        rs.getString("steps"),
                        rs.getString("steps_en")))
                .list();
    }

    /** Completed sessions, newest first, with the plan title for display. */
    public List<WorkoutSessionRow> sessions(String uid, int limit) {
        return jdbc.sql("""
                        SELECT s.id, s.plan_id, p.title, p.title_en, s.started_at,
                               s.completed_at, s.duration_minutes, s.calories_burned,
                               s.notes
                        FROM workout_sessions s
                        LEFT JOIN workout_plans p ON p.id = s.plan_id
                        WHERE s.uid = :uid
                        ORDER BY s.completed_at DESC
                        LIMIT :limit
                        """)
                .param("uid", uid)
                .param("limit", limit)
                .query((rs, rowNum) -> {
                    OffsetDateTime startedAt =
                            rs.getObject("started_at", OffsetDateTime.class);
                    OffsetDateTime completedAt =
                            rs.getObject("completed_at", OffsetDateTime.class);
                    return new WorkoutSessionRow(
                            rs.getString("id"),
                            rs.getString("plan_id"),
                            rs.getString("title"),
                            rs.getString("title_en"),
                            startedAt == null ? null : startedAt.toString(),
                            completedAt == null ? null : completedAt.toString(),
                            rs.getInt("duration_minutes"),
                            rs.getDouble("calories_burned"),
                            rs.getString("notes"));
                })
                .list();
    }

    public Optional<WorkoutPlanTitle> planTitle(String planId) {
        return jdbc.sql("SELECT title, title_en FROM workout_plans WHERE id = :id")
                .param("id", planId)
                .query((rs, rowNum) ->
                        new WorkoutPlanTitle(rs.getString("title"), rs.getString("title_en")))
                .optional();
    }

    public void insertSession(
            String id,
            String uid,
            String planId,
            OffsetDateTime startedAt,
            OffsetDateTime completedAt,
            int durationMinutes,
            double calories,
            String notes) {
        jdbc.sql("""
                        INSERT INTO workout_sessions (
                            id, uid, plan_id, started_at, completed_at, duration_minutes,
                            calories_burned, notes
                        ) VALUES (
                            :id, :uid, :planId, :startedAt, :completedAt, :durationMinutes,
                            :calories, :notes
                        )
                        """)
                .param("id", id)
                .param("uid", uid)
                .param("planId", planId)
                .param("startedAt", startedAt)
                .param("completedAt", completedAt)
                .param("durationMinutes", durationMinutes)
                .param("calories", calories)
                .param("notes", notes)
                .update();
    }

    public void insertActivity(
            String id,
            String uid,
            String title,
            OffsetDateTime startedAt,
            int durationMinutes,
            double calories) {
        jdbc.sql("""
                        INSERT INTO activities (
                            id, uid, kind, title, started_at, duration_minutes, calories,
                            average_heart_rate, source
                        ) VALUES (
                            :id, :uid, 'workout', :title, :startedAt, :durationMinutes, :calories,
                            NULL, 'workout_session'
                        )
                        """)
                .param("id", id)
                .param("uid", uid)
                .param("title", title)
                .param("startedAt", startedAt)
                .param("durationMinutes", durationMinutes)
                .param("calories", calories)
                .update();
    }
}
