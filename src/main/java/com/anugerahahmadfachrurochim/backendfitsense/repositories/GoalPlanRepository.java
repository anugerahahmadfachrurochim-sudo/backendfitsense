package com.anugerahahmadfachrurochim.backendfitsense.repositories;

import java.util.HashSet;
import java.util.Set;
import org.springframework.jdbc.core.simple.JdbcClient;
import org.springframework.stereotype.Repository;

@Repository
public class GoalPlanRepository {

    private final JdbcClient jdbc;

    public GoalPlanRepository(JdbcClient jdbc) {
        this.jdbc = jdbc;
    }

    public Set<String> completedSteps(String uid, String goal) {
        return new HashSet<>(jdbc.sql("""
                        SELECT step_id
                        FROM goal_step_progress
                        WHERE uid = :uid AND goal = :goal AND completed = TRUE
                        """)
                .param("uid", uid)
                .param("goal", goal)
                .query(String.class)
                .list());
    }

    public void saveStep(String uid, String goal, String stepId, boolean completed) {
        jdbc.sql("""
                        INSERT INTO goal_step_progress (
                            uid, goal, step_id, completed, completed_at, updated_at
                        ) VALUES (
                            :uid, :goal, :stepId, :completed,
                            CASE WHEN :completed THEN NOW() ELSE NULL END, NOW()
                        )
                        ON CONFLICT (uid, goal, step_id) DO UPDATE SET
                            completed = EXCLUDED.completed,
                            completed_at = EXCLUDED.completed_at,
                            updated_at = NOW()
                        """)
                .param("uid", uid)
                .param("goal", goal)
                .param("stepId", stepId)
                .param("completed", completed)
                .update();
    }
}
