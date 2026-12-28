package com.anugerahahmadfachrurochim.backendfitsense.services;

import com.anugerahahmadfachrurochim.backendfitsense.http.ApiException;
import com.anugerahahmadfachrurochim.backendfitsense.localization.Messages;
import com.anugerahahmadfachrurochim.backendfitsense.models.Activity;
import com.anugerahahmadfachrurochim.backendfitsense.models.ActivityOverview;
import com.anugerahahmadfachrurochim.backendfitsense.models.ActivityPayload;
import com.anugerahahmadfachrurochim.backendfitsense.models.FieldError;
import com.anugerahahmadfachrurochim.backendfitsense.models.IdempotencyOutcome;
import com.anugerahahmadfachrurochim.backendfitsense.repositories.ActivityRepository;
import com.anugerahahmadfachrurochim.backendfitsense.utils.JsonHash;

import java.time.OffsetDateTime;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.Set;
import java.util.UUID;

import org.springframework.stereotype.Service;
import tools.jackson.databind.ObjectMapper;

@Service
public class ActivityService {

    private static final Set<String> ALLOWED_SOURCES = Set.of(
            "manual", "wearable", "health_connect", "apple_health", "strava", "garmin", "sensor");

    private final ActivityRepository repository;
    private final ActivityValidator validator;
    private final IdempotencyService idempotency;
    private final Messages messages;
    private final ObjectMapper objectMapper;

    public ActivityService(
            ActivityRepository repository,
            ActivityValidator validator,
            IdempotencyService idempotency,
            Messages messages,
            ObjectMapper objectMapper) {
        this.repository = repository;
        this.validator = validator;
        this.idempotency = idempotency;
        this.messages = messages;
        this.objectMapper = objectMapper;
    }

    public ActivityOverview overview(String uid, String from, String to) {
        List<Activity> activities = repository.list(uid, parse(from), parse(to));
        int totalMinutes = 0;
        double calories = 0;
        for (Activity activity : activities) {
            totalMinutes += activity.durationMinutes();
            calories += activity.calories();
        }
        return new ActivityOverview(totalMinutes, calories, activities);
    }

    public Object create(
            String uid, ActivityPayload payload, String idempotencyKey, String locale) {
        FieldError invalid = validator.validate(payload);
        if (invalid != null) {
            throw ApiException.validation(
                    invalid.field(), messages.get(invalid.key(), locale));
        }

        String hash = JsonHash.of(objectMapper, payload);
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
                    // Continue with the insert.
                }
            }
        }

        String kind = validator.normalizeKind(payload);
        String source = normalizeSource(payload.source());
        double calories = payload.calories() == null
                ? payload.durationMinutes() * 5.0
                : payload.calories();
        String id = UUID.randomUUID().toString();
        OffsetDateTime startedAt = parse(payload.startedAt());
        if (startedAt == null) startedAt = OffsetDateTime.now();

        repository.insert(
                id,
                uid,
                kind,
                payload.title().trim(),
                startedAt,
                payload.durationMinutes(),
                calories,
                payload.averageHeartRate(),
                source);

        Map<String, Object> response = new LinkedHashMap<>();
        response.put("id", id);
        response.put("kind", kind);
        response.put("title", payload.title().trim());
        response.put("startedAt", startedAt.toString());
        response.put("durationMinutes", payload.durationMinutes());
        response.put("calories", calories);
        response.put("averageHeartRate", payload.averageHeartRate());
        response.put("source", source);

        if (hasKey(idempotencyKey)) {
            idempotency.store(uid, idempotencyKey, hash, objectMapper.writeValueAsString(response));
        }
        return response;
    }

    private static String normalizeSource(String source) {
        if (source == null || source.isBlank()) return "manual";
        String candidate = source.trim().toLowerCase(Locale.ROOT);
        return ALLOWED_SOURCES.contains(candidate) ? candidate : "manual";
    }

    private OffsetDateTime parse(String value) {
        if (value == null || value.isBlank()) return null;
        try {
            return OffsetDateTime.parse(value);
        } catch (Exception exception) {
            return null;
        }
    }

    private static boolean hasKey(String key) {
        return key != null && !key.isBlank();
    }

    public void delete(String uid, String id) {
        repository.delete(uid, id);
    }
}
