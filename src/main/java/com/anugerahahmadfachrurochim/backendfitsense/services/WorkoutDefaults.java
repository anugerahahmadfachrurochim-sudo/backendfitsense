package com.anugerahahmadfachrurochim.backendfitsense.services;

import com.anugerahahmadfachrurochim.backendfitsense.localization.Messages;
import com.anugerahahmadfachrurochim.backendfitsense.models.WorkoutExercise;
import com.anugerahahmadfachrurochim.backendfitsense.models.WorkoutPlan;
import java.util.List;
import org.springframework.stereotype.Component;

/**
 * Fallback plans used only when the database has no workout catalog yet.
 * All user-facing copy comes from {@link Messages}.
 */
@Component
public class WorkoutDefaults {

    private final Messages messages;

    public WorkoutDefaults(Messages messages) {
        this.messages = messages;
    }

    public List<WorkoutPlan> plans(String locale) {
        WorkoutPlan beginner = new WorkoutPlan(
                "plan-beginner-full-body",
                messages.get("workout_default_beginner_title", locale),
                messages.get("workout_default_beginner_desc", locale),
                25,
                "beginner",
                true,
                "home",
                messages.get("workout_default_beginner_focus", locale),
                0,
                List.of(
                        new WorkoutExercise(
                                "ex-squat",
                                messages.get("workout_default_squat_name", locale),
                                messages.get("workout_default_squat_desc", locale),
                                3,
                                12,
                                null,
                                60,
                                "strength",
                                messages.get("workout_default_squat_muscles", locale),
                                messages.get("workout_default_squat_equipment", locale),
                                "beginner",
                                messages.get("workout_default_squat_tips", locale),
                                5.0, List.of(), 0, 0),
                        new WorkoutExercise(
                                "ex-pushup",
                                "Push Up",
                                messages.get("workout_default_pushup_desc", locale),
                                3,
                                10,
                                null,
                                60,
                                "strength",
                                messages.get("workout_default_pushup_muscles", locale),
                                messages.get("workout_default_squat_equipment", locale),
                                "beginner",
                                messages.get("workout_default_pushup_tips", locale),
                                8.0, List.of(), 0, 0),
                        new WorkoutExercise(
                                "ex-plank",
                                "Plank",
                                messages.get("workout_default_plank_desc", locale),
                                3,
                                1,
                                30,
                                45,
                                "core",
                                messages.get("workout_default_plank_muscles", locale),
                                messages.get("workout_default_squat_equipment", locale),
                                "beginner",
                                messages.get("workout_default_plank_tips", locale),
                                3.8, List.of(), 0, 0)));
        WorkoutPlan cardio = new WorkoutPlan(
                "plan-cardio-light",
                messages.get("workout_default_cardio_title", locale),
                messages.get("workout_default_cardio_desc", locale),
                20,
                "beginner",
                false,
                "cardio",
                messages.get("workout_default_cardio_focus", locale),
                0,
                List.of(
                        new WorkoutExercise(
                                "ex-jog",
                                messages.get("workout_default_jog_name", locale),
                                messages.get("workout_default_jog_desc", locale),
                                1,
                                1,
                                600,
                                60,
                                "cardio",
                                messages.get("workout_default_jog_muscles", locale),
                                messages.get("workout_default_squat_equipment", locale),
                                "beginner",
                                messages.get("workout_default_jog_tips", locale),
                                6.0, List.of(), 0, 0),
                        new WorkoutExercise(
                                "ex-jack",
                                "Jumping Jack",
                                messages.get("workout_default_jack_desc", locale),
                                3,
                                20,
                                null,
                                45,
                                "cardio",
                                messages.get("workout_default_jog_muscles", locale),
                                messages.get("workout_default_squat_equipment", locale),
                                "beginner",
                                messages.get("workout_default_jack_tips", locale),
                                8.0, List.of(), 0, 0)));
        return List.of(beginner, cardio);
    }
}
