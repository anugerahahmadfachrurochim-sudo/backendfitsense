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
                "home",
                english ? "Beginner full body" : "Seluruh tubuh pemula",
                0,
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
                                60,
                                "strength",
                                english ? "Quads, glutes" : "Paha depan, bokong",
                                english ? "Bodyweight" : "Berat badan",
                                "beginner",
                                english
                                        ? "Keep the knees over the toes."
                                        : "Lutut mengikuti arah ujung kaki.",
                                5.0, List.of(), 0, 0),
                        new WorkoutExercise(
                                "ex-pushup",
                                "Push Up",
                                english
                                        ? "3 sets of push-ups; knees may touch the floor."
                                        : "3 set push up, lutut boleh menyentuh lantai.",
                                3,
                                10,
                                null,
                                60,
                                "strength",
                                english ? "Chest, triceps" : "Dada, trisep",
                                english ? "Bodyweight" : "Berat badan",
                                "beginner",
                                english
                                        ? "Keep the body in one straight line."
                                        : "Jaga tubuh dalam satu garis lurus.",
                                8.0, List.of(), 0, 0),
                        new WorkoutExercise(
                                "ex-plank",
                                "Plank",
                                english ? "Hold the plank position." : "Tahan posisi plank.",
                                3,
                                1,
                                30,
                                45,
                                "core",
                                english ? "Core" : "Inti tubuh",
                                english ? "Bodyweight" : "Berat badan",
                                "beginner",
                                english
                                        ? "Brace the abs and do not let the hips sag."
                                        : "Kencangkan perut dan jangan menurunkan pinggul.",
                                3.8, List.of(), 0, 0)));
        WorkoutPlan cardio = new WorkoutPlan(
                "plan-cardio-light",
                english ? "Light Cardio" : "Kardio Ringan",
                english
                        ? "Light cardio for everyday fitness."
                        : "Kardio ringan untuk kebugaran harian.",
                20,
                "beginner",
                false,
                "cardio",
                english ? "Light cardiovascular" : "Kardiovaskular ringan",
                0,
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
                                60,
                                "cardio",
                                english ? "Cardiovascular" : "Kardiovaskular",
                                english ? "Bodyweight" : "Berat badan",
                                "beginner",
                                english
                                        ? "Let the arms swing naturally."
                                        : "Lengan ikut bergerak santai.",
                                6.0, List.of(), 0, 0),
                        new WorkoutExercise(
                                "ex-jack",
                                "Jumping Jack",
                                english
                                        ? "Do jumping jacks at a comfortable rhythm."
                                        : "Lakukan jumping jack dengan ritme nyaman.",
                                3,
                                20,
                                null,
                                45,
                                "cardio",
                                english ? "Cardiovascular" : "Kardiovaskular",
                                english ? "Bodyweight" : "Berat badan",
                                "beginner",
                                english
                                        ? "Land lightly on the balls of your feet."
                                        : "Mendarat ringan di ujung kaki.",
                                8.0, List.of(), 0, 0)));
        return List.of(beginner, cardio);
    }
}

