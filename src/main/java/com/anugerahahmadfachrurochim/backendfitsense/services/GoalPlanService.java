package com.anugerahahmadfachrurochim.backendfitsense.services;

import com.anugerahahmadfachrurochim.backendfitsense.http.ApiException;
import com.anugerahahmadfachrurochim.backendfitsense.localization.Messages;
import com.anugerahahmadfachrurochim.backendfitsense.models.FieldError;
import com.anugerahahmadfachrurochim.backendfitsense.models.UserBodyProfile;
import com.anugerahahmadfachrurochim.backendfitsense.repositories.GoalPlanRepository;
import com.anugerahahmadfachrurochim.backendfitsense.repositories.UserBodyProfileRepository;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.Set;
import org.springframework.stereotype.Service;

@Service
public class GoalPlanService {

    private final GoalPlanRepository repository;
    private final UserBodyProfileRepository profileRepository;
    private final GoalPlanValidator validator;
    private final MlClient mlClient;
    private final Messages messages;

    public GoalPlanService(
            GoalPlanRepository repository,
            UserBodyProfileRepository profileRepository,
            GoalPlanValidator validator,
            MlClient mlClient,
            Messages messages) {
        this.repository = repository;
        this.profileRepository = profileRepository;
        this.validator = validator;
        this.mlClient = mlClient;
        this.messages = messages;
    }

    public Map<String, Object> get(String uid, String goal, String locale) {
        validateGoal(goal, locale);
        Map<String, Object> observation = observation(uid, goal);
        Map<String, Object> plan = new HashMap<>(mlClient.goalPlan(observation, locale));
        mergeProgress(plan, repository.completedSteps(uid, goal));
        return plan;
    }

    public Map<String, Object> getRecommended(String uid, String locale) {
        Map<String, Object> observation = observation(uid, null);
        Map<String, Object> plan = new HashMap<>(mlClient.goalPlan(observation, locale));
        String goal = String.valueOf(plan.getOrDefault("goal", ""));
        validateGoal(goal, locale);
        mergeProgress(plan, repository.completedSteps(uid, goal));
        return plan;
    }

    @SuppressWarnings("unchecked")
    public Map<String, Object> getProgress(String uid, String goal, String locale) {
        Map<String, Object> plan = get(uid, goal, locale);
        Object progress = plan.get("progress");
        if (progress instanceof Map<?, ?> raw) {
            Map<String, Object> result = new HashMap<>();
            raw.forEach((key, value) -> result.put(String.valueOf(key), value));
            return result;
        }
        return Map.of("completedSteps", 0, "completionPercent", 0.0);
    }

    public Map<String, Object> updateStep(
            String uid, String goal, String stepId, boolean completed, String locale) {
        validateGoal(goal, locale);
        FieldError invalidStep = validator.step(stepId);
        if (invalidStep != null) {
            throw ApiException.validation(
                    invalidStep.field(), messages.get(invalidStep.key(), locale));
        }
        repository.saveStep(uid, goal, stepId, completed);
        return get(uid, goal, locale);
    }

    public static void mergeProgress(Map<String, Object> plan, Set<String> completed) {
        Object rawSteps = plan.get("steps");
        List<Map<String, Object>> steps = new ArrayList<>();
        if (rawSteps instanceof List<?> list) {
            for (Object item : list) {
                if (!(item instanceof Map<?, ?> raw)) {
                    continue;
                }
                Map<String, Object> step = new HashMap<>();
                raw.forEach((key, value) -> step.put(String.valueOf(key), value));
                String id = String.valueOf(step.getOrDefault("id", ""));
                step.put("completed", completed.contains(id));
                steps.add(step);
            }
        }
        plan.put("steps", steps);

        Map<String, Object> progress = new HashMap<>();
        if (plan.get("progress") instanceof Map<?, ?> rawProgress) {
            rawProgress.forEach((key, value) -> progress.put(String.valueOf(key), value));
        }
        progress.put("completedSteps", completed.size());
        progress.put(
                "completionPercent",
                steps.isEmpty() ? 0.0 : completed.size() * 100.0 / steps.size());
        plan.put("progress", progress);
    }

    private void validateGoal(String goal, String locale) {
        FieldError invalid = validator.goal(goal);
        if (invalid != null) {
            throw ApiException.validation(
                    invalid.field(), messages.get(invalid.key(), locale));
        }
    }

    private void addProfile(Map<String, Object> observation, UserBodyProfile profile) {
        if (profile.heightCm() != null) observation.put("height_cm", profile.heightCm());
        if (profile.weightKg() != null) observation.put("body_weight_kg", profile.weightKg());
        if (profile.waistCm() != null) observation.put("waist_cm", profile.waistCm());
        if (profile.gender() != null) observation.put("sex", profile.gender());
        if (profile.birthDate() != null) observation.put("birth_date", profile.birthDate());
        if (profile.fitnessLevel() != null) {
            observation.put("fitness_level", profile.fitnessLevel());
        }
        if (profile.exerciseTarget() != null) {
            observation.put("exercise_target", profile.exerciseTarget());
        }
        Double bmi = computeBmi(profile.heightCm(), profile.weightKg());
        if (bmi != null) observation.put("bmi", bmi);
        Integer age = computeAgeYears(profile.birthDate());
        if (age != null) observation.put("age_years", age);
    }

    private Map<String, Object> observation(String uid, String goal) {
        Map<String, Object> observation = new HashMap<>();
        if (goal != null) observation.put("goal", goal);
        profileRepository.find(uid).ifPresent(profile -> addProfile(observation, profile));
        // Context for ML/service: this request is for personalized program selection.
        observation.put("source", "mobile_goal_plan");
        return observation;
    }

    private static Double computeBmi(Double heightCm, Double weightKg) {
        if (heightCm == null || weightKg == null || heightCm <= 0) return null;
        double m = heightCm / 100.0;
        if (m <= 0) return null;
        return weightKg / (m * m);
    }

    private static Integer computeAgeYears(String birthDate) {
        if (birthDate == null || birthDate.isBlank()) return null;
        try {
            java.time.LocalDate birth = java.time.LocalDate.parse(birthDate);
            return java.time.Period.between(birth, java.time.LocalDate.now()).getYears();
        } catch (Exception ignored) {
            return null;
        }
    }
}
