package com.anugerahahmadfachrurochim.backendfitsense.services;

import com.anugerahahmadfachrurochim.backendfitsense.http.ApiException;
import com.anugerahahmadfachrurochim.backendfitsense.localization.Messages;
import com.anugerahahmadfachrurochim.backendfitsense.models.BodyProfile;
import com.anugerahahmadfachrurochim.backendfitsense.models.FieldError;
import com.anugerahahmadfachrurochim.backendfitsense.models.IdempotencyOutcome;
import com.anugerahahmadfachrurochim.backendfitsense.models.User;
import com.anugerahahmadfachrurochim.backendfitsense.models.WorkoutExercise;
import com.anugerahahmadfachrurochim.backendfitsense.models.WorkoutOverview;
import com.anugerahahmadfachrurochim.backendfitsense.models.WorkoutPlan;
import com.anugerahahmadfachrurochim.backendfitsense.models.WorkoutSessionInput;
import com.anugerahahmadfachrurochim.backendfitsense.models.WorkoutSessionResponse;
import com.anugerahahmadfachrurochim.backendfitsense.data.row.WorkoutExerciseRow;
import com.anugerahahmadfachrurochim.backendfitsense.data.row.WorkoutPlanRow;
import com.anugerahahmadfachrurochim.backendfitsense.data.row.WorkoutSessionRow;
import com.anugerahahmadfachrurochim.backendfitsense.repositories.UserRepository;
import com.anugerahahmadfachrurochim.backendfitsense.repositories.WorkoutRepository;
import com.anugerahahmadfachrurochim.backendfitsense.utils.JsonHash;

import java.time.Duration;
import java.time.OffsetDateTime;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.UUID;

import org.springframework.stereotype.Service;
import tools.jackson.databind.ObjectMapper;

@Service
public class WorkoutService {

    /** Seconds assumed per repetition when the catalog has no duration. */
    private static final int SECONDS_PER_REPETITION = 4;

    private final WorkoutRepository repository;
    private final WorkoutDefaults defaults;
    private final WorkoutValidator validator;
    private final IdempotencyService idempotency;
    private final Messages messages;
    private final ObjectMapper objectMapper;
    private final UserRepository users;

    public WorkoutService(
            WorkoutRepository repository,
            WorkoutDefaults defaults,
            WorkoutValidator validator,
            IdempotencyService idempotency,
            Messages messages,
            ObjectMapper objectMapper,
            UserRepository users) {
        this.repository = repository;
        this.defaults = defaults;
        this.validator = validator;
        this.idempotency = idempotency;
        this.messages = messages;
        this.objectMapper = objectMapper;
        this.users = users;
    }

    public WorkoutOverview overview(String uid, String locale, String category) {
        return buildOverview(
                uid, locale, repository.plans(category), repository.completedSessions(uid));
    }

    /** Shared mapping used by the category-specific Gym and Fitness services. */
    public WorkoutOverview buildOverview(
            String uid, String locale, List<WorkoutPlanRow> planRows, int completed) {
        User user = users.findById(uid).orElse(null);
        Double heightCm = user == null ? null : user.heightCm();
        Double weightKg = user == null ? null : user.weightKg();
        BodyProfile bodyProfile = BodyProfile.of(
                heightCm,
                weightKg,
                user == null ? null : BodyProfile.ageOf(user.birthDate()),
                user == null ? null : BodyProfile.sexOf(user.gender()),
                user == null ? null : user.activityLevel());

        List<WorkoutPlan> plans = new ArrayList<>();
        for (var plan : planRows) {
            List<WorkoutExercise> exercises = new ArrayList<>();
            int planCalories = 0;
            for (var exercise : repository.exercises(plan.id())) {
                int seconds = estimatedSeconds(exercise);
                int minutes = Math.max(1, (int) Math.round(seconds / 60.0));
                double calories = calorieEstimate(exercise.metValue(), weightKg, seconds);
                planCalories += (int) Math.round(calories);
                exercises.add(new WorkoutExercise(
                        exercise.id(),
                        localized(exercise.name(), exercise.nameEn(), locale),
                        localized(exercise.instructions(), exercise.instructionsEn(), locale),
                        exercise.sets(),
                        exercise.repetitions(),
                        exercise.durationSeconds(),
                        exercise.restSeconds(),
                        exercise.category(),
                        localized(
                                exercise.primaryMuscles(),
                                exercise.primaryMusclesEn(),
                                locale),
                        localized(exercise.equipment(), exercise.equipmentEn(), locale),
                        exercise.difficulty(),
                        localized(exercise.tips(), exercise.tipsEn(), locale),
                        exercise.metValue(),
                        steps(exercise.steps(), exercise.stepsEn(), locale),
                        minutes,
                        calories));
            }
            plans.add(new WorkoutPlan(
                    plan.id(),
                    localized(plan.title(), plan.titleEn(), locale),
                    localized(plan.description(), plan.descriptionEn(), locale),
                    plan.durationMinutes(),
                    plan.level(),
                    plan.isFeatured(),
                    plan.category(),
                    localized(plan.focus(), plan.focusEn(), locale),
                    planCalories,
                    exercises));
        }
        if (plans.isEmpty()) {
            plans = defaults.plans(locale);
        }
        return new WorkoutOverview(completed, plans.size(), plans, bodyProfile);
    }

    /**
     * Wall-clock seconds for one exercise: work time plus the rests between
     * sets. Repetition-based moves assume {@value #SECONDS_PER_REPETITION}
     * seconds per repetition.
     */
    private static int estimatedSeconds(WorkoutExerciseRow exercise) {
        int sets = Math.max(exercise.sets(), 1);
        int work = exercise.durationSeconds() != null
                ? exercise.durationSeconds() * sets
                : sets * Math.max(exercise.repetitions(), 1) * SECONDS_PER_REPETITION;
        int rest = Math.max(sets - 1, 0) * exercise.restSeconds();
        return work + rest;
    }

    /** MET x body weight x hours, rounded to one decimal. */
    private static double calorieEstimate(Double met, Double weightKg, int seconds) {
        if (met == null || weightKg == null || weightKg <= 0) {
            return 0;
        }
        return Math.round(met * weightKg * (seconds / 3600.0) * 10) / 10.0;
    }

    private static List<String> steps(String indonesian, String english, String locale) {
        String value = "en".equals(locale) && english != null && !english.isEmpty()
                ? english
                : indonesian;
        if (value == null || value.isBlank()) {
            return List.of();
        }
        return Arrays.stream(value.split("\n"))
                .map(String::trim)
                .filter(line -> !line.isEmpty())
                .toList();
    }

    public Object saveSession(
            String uid, WorkoutSessionInput input, String idempotencyKey, String locale) {
        FieldError invalid = validator.validate(input);
        if (invalid != null) {
            throw ApiException.validation(
                    invalid.field(), messages.get(invalid.key(), locale));
        }

        OffsetDateTime startedAt = validator.startedAt(input);
        OffsetDateTime completedAt = validator.completedAt(input);
        int durationMinutes =
                (int) Math.max(1, Duration.between(startedAt, completedAt).toMinutes());
        double calories = input.caloriesBurned() == null
                ? durationMinutes * 6.0
                : input.caloriesBurned();

        String hash = JsonHash.of(objectMapper, input);
        if (hasKey(idempotencyKey)) {
            IdempotencyOutcome outcome = idempotency.begin(uid, idempotencyKey, hash);
            switch (outcome.status()) {
                case REPLAY -> {
                    return objectMapper.readTree(outcome.body());
                }
                case CONFLICT -> throw ApiException.conflict(
                        "IDEMPOTENCY_KEY_REUSED",
                        messages.get("idempotency_key_reused", locale));
                case FRESH -> {
                    // Continue with the inserts.
                }
            }
        }

        String sessionId = UUID.randomUUID().toString();
        repository.insertSession(
                sessionId,
                uid,
                input.planId().trim(),
                startedAt,
                completedAt,
                durationMinutes,
                calories,
                input.notes());

        String planTitle = repository
                .planTitle(input.planId().trim())
                .map(title -> localized(title.title(), title.titleEn(), locale))
                .filter(title -> !title.isEmpty())
                .orElse(input.planId().trim());
        String activityTitle = ("en".equals(locale) ? "Workout " : "Latihan ") + planTitle;
        repository.insertActivity(
                UUID.randomUUID().toString(),
                uid,
                activityTitle,
                startedAt,
                durationMinutes,
                calories);

        WorkoutSessionResponse response = new WorkoutSessionResponse("ok", sessionId);
        if (hasKey(idempotencyKey)) {
            idempotency.store(
                    uid, idempotencyKey, hash, objectMapper.writeValueAsString(response));
        }
        return response;
    }

    /** Completed session history with the plan title in the active language. */
    public Map<String, Object> sessions(String uid, String locale) {
        List<Map<String, Object>> items = new ArrayList<>();
        for (WorkoutSessionRow row : repository.sessions(uid, 100)) {
            Map<String, Object> item = new LinkedHashMap<>();
            item.put("id", row.id());
            item.put("planId", row.planId());
            item.put(
                    "planTitle",
                    localized(
                            row.title() == null ? row.planId() : row.title(),
                            row.titleEn(),
                            locale));
            item.put("startedAt", row.startedAt());
            item.put("completedAt", row.completedAt());
            item.put("durationMinutes", row.durationMinutes());
            item.put("caloriesBurned", row.caloriesBurned());
            item.put("notes", row.notes());
            items.add(item);
        }
        Map<String, Object> body = new LinkedHashMap<>();
        body.put("items", items);
        return body;
    }

    private String localized(String base, String english, String locale) {
        return "en".equals(locale) && english != null && !english.isEmpty() ? english : base;
    }

    private static boolean hasKey(String key) {
        return key != null && !key.isBlank();
    }
}
