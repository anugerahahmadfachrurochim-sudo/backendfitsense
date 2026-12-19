package com.anugerahahmadfachrurochim.backendfitsense.services;

import com.anugerahahmadfachrurochim.backendfitsense.models.WorkoutExercise;
import com.anugerahahmadfachrurochim.backendfitsense.models.WorkoutPlan;

import java.util.List;

import org.springframework.stereotype.Component;

/**
 * Demo plans used only when the database has no workout catalog yet.
 */
@Component
public class WorkoutDefaults {

    public List<WorkoutPlan> plans(String locale) {
        boolean english = "en".equals(locale);
        WorkoutPlan beginner = new WorkoutPlan(
                "plan-beginner-full-body",
                english ? "Full Body Beginner" : "Latihan Seluruh Tubuh Pemula",
                english
                        ? "Full-body training for beginners."
                        : "Latihan seluruh tubuh untuk pemula.",
                25,
                "beginner",
                true,
                List.of(
                        new WorkoutExercise(
                                "ex-squat",
                                english ? "Bodyweight Squat" : "Squat Berat Badan",
                                english
                                        ? "3 sets of squats with an upright posture."
                                        : "3 set squat dengan postur tegak.",
                                3,
                                12,
                                null,
                                60),
                        new WorkoutExercise(
                                "ex-pushup",
                                "Push Up",
                                english
                                        ? "3 sets of push-ups; knees may touch the floor."
                                        : "3 set push up, lutut boleh menyentuh lantai.",
                                3,
                                10,
                                null,
                                60),
                        new WorkoutExercise(
                                "ex-plank",
                                "Plank",
                                english ? "Hold the plank position." : "Tahan posisi plank.",
                                3,
                                1,
                                30,
                                45)));
        WorkoutPlan cardio = new WorkoutPlan(
                "plan-cardio-light",
                english ? "Light Cardio" : "Kardio Ringan",
                english
                        ? "Light cardio for everyday fitness."
                        : "Kardio ringan untuk kebugaran harian.",
                20,
                "beginner",
                false,
                List.of(
                        new WorkoutExercise(
                                "ex-jog",
                                english ? "Jogging in Place" : "Jogging di Tempat",
                                english
                                        ? "Light jogging at a steady rhythm."
                                        : "Jogging ringan dengan ritme stabil.",
                                1,
                                1,
                                600,
                                60),
                        new WorkoutExercise(
                                "ex-jack",
                                "Jumping Jack",
                                english
                                        ? "Do jumping jacks at a comfortable rhythm."
                                        : "Lakukan jumping jack dengan ritme nyaman.",
                                3,
                                20,
                                null,
                                45)));
        return List.of(beginner, cardio);
    }
}
