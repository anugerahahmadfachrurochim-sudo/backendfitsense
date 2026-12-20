package com.anugerahahmadfachrurochim.backendfitsense.repositories;

import com.anugerahahmadfachrurochim.backendfitsense.data.row.ProgressActivityRow;
import com.anugerahahmadfachrurochim.backendfitsense.data.row.ProgressTotals;


import java.time.OffsetDateTime;
import java.util.List;

import org.springframework.jdbc.core.simple.JdbcClient;
import org.springframework.stereotype.Repository;

@Repository
public class ProgressRepository {

    private final JdbcClient jdbc;

    public ProgressRepository(JdbcClient jdbc) {
        this.jdbc = jdbc;
    }

    public List<ProgressActivityRow> activityByDay(String uid, OffsetDateTime from) {
        return jdbc.sql("""
                        SELECT started_at::date AS day,
                               COALESCE(SUM(duration_minutes),0)::int AS active_minutes,
                               COALESCE(SUM(calories),0)::float8 AS calories_burned
                        FROM activities
                        WHERE uid = :uid AND started_at >= :from
                        GROUP BY started_at::date
                        ORDER BY day ASC
                        """)
                .param("uid", uid)
                .param("from", from)
                .query((rs, rowNum) -> new ProgressActivityRow(
                        rs.getObject("day", java.time.LocalDate.class),
                        rs.getInt("active_minutes"),
                        rs.getDouble("calories_burned")))
                .list();
    }

    public int completedWorkouts(String uid, OffsetDateTime from) {
        return jdbc.sql("""
                        SELECT COUNT(*)::int AS c
                        FROM workout_sessions
                        WHERE uid = :uid AND completed_at >= :from
                        """)
                .param("uid", uid)
                .param("from", from)
                .query(Integer.class)
                .single();
    }

    public ProgressTotals totals(String uid, OffsetDateTime from) {
        return jdbc.sql("""
                        SELECT COALESCE(SUM(calories),0)::float8 AS cal,
                               COUNT(DISTINCT started_at::date)::int AS active_days,
                               COALESCE(SUM(duration_minutes),0)::int AS active_minutes,
                               COUNT(*)::int AS sessions,
                               AVG(average_heart_rate)::float8 AS avg_hr
                        FROM activities
                        WHERE uid = :uid AND started_at >= :from
                        """)
                .param("uid", uid)
                .param("from", from)
                .query((rs, rowNum) -> new ProgressTotals(
                        rs.getDouble("cal"),
                        rs.getInt("active_days"),
                        rs.getInt("active_minutes"),
                        rs.getInt("sessions"),
                        (Double) rs.getObject("avg_hr")))
                .single();
    }
}
