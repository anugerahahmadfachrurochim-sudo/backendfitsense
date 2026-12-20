package com.anugerahahmadfachrurochim.backendfitsense.services;

import com.anugerahahmadfachrurochim.backendfitsense.models.FieldError;
import com.anugerahahmadfachrurochim.backendfitsense.models.IdempotencyOutcome;
import com.anugerahahmadfachrurochim.backendfitsense.models.NutritionDiary;
import com.anugerahahmadfachrurochim.backendfitsense.models.NutritionEntry;
import com.anugerahahmadfachrurochim.backendfitsense.models.NutritionInput;
import com.anugerahahmadfachrurochim.backendfitsense.models.NutritionUpdateInput;
import com.anugerahahmadfachrurochim.backendfitsense.repositories.NutritionRepository;
import com.anugerahahmadfachrurochim.backendfitsense.utils.JsonHash;
import com.anugerahahmadfachrurochim.backendfitsense.http.ApiException;
import com.anugerahahmadfachrurochim.backendfitsense.localization.Messages;

import java.time.LocalDate;
import java.time.OffsetDateTime;
import java.util.LinkedHashMap;
import java.util.Map;
import java.util.UUID;

import org.springframework.stereotype.Service;
import tools.jackson.databind.ObjectMapper;

@Service
public class NutritionService {

    private final NutritionRepository repository;
    private final NutritionValidator validator;
    private final IdempotencyService idempotency;
    private final Messages messages;
    private final ObjectMapper objectMapper;

    public NutritionService(
            NutritionRepository repository,
            NutritionValidator validator,
            IdempotencyService idempotency,
            Messages messages,
            ObjectMapper objectMapper) {
        this.repository = repository;
        this.validator = validator;
        this.idempotency = idempotency;
        this.messages = messages;
        this.objectMapper = objectMapper;
    }

    public NutritionDiary index(String uid, String date) {
        String day = date == null || date.isBlank() ? LocalDate.now().toString() : date;
        return repository.diary(uid, day);
    }

    /** Diary entries across a range for the history view. */
    public Map<String, Object> history(
            String uid, String from, String to, Integer limit) {
        int resolvedLimit = limit == null ? 100 : Math.max(1, Math.min(limit, 500));
        Map<String, Object> body = new LinkedHashMap<>();
        body.put(
                "items",
                repository.history(
                        uid, parseNullable(from), parseNullable(to), resolvedLimit));
        return body;
    }

    public Object store(String uid, NutritionInput input, String idempotencyKey, String locale) {
        FieldError invalid = validator.validate(input);
        if (invalid != null) {
            throw ApiException.validation(
                    invalid.field(), messages.get(invalid.key(), locale));
        }

        String hash = JsonHash.of(objectMapper, input);
        if (hasKey(idempotencyKey)) {
            IdempotencyOutcome outcome = idempotency.begin(uid, idempotencyKey, hash);
            switch (outcome.status()) {
                case REPLAY -> {
                    return objectMapper.readTree(outcome.body());
                }
                case CONFLICT -> throw ApiException.conflict(
                        "IDEMPOTENCY_KEY_REUSED", messages.get("idempotency_key_reused", locale));
                case FRESH -> {
                    // Continue with the insert below.
                }
            }
        }

        OffsetDateTime consumedAt = parse(input.consumedAt());
        NutritionEntry entry = repository
                .insert(uid, UUID.randomUUID().toString(), input, consumedAt)
                .orElseThrow(() -> new IllegalStateException("nutrition insert returned no row"));

        if (hasKey(idempotencyKey)) {
            idempotency.store(uid, idempotencyKey, hash, objectMapper.writeValueAsString(entry));
        }
        return entry;
    }

    public NutritionEntry update(
            String uid, String id, NutritionUpdateInput input, String locale) {
        FieldError invalid = validator.validateUpdate(input);
        if (invalid != null) {
            throw ApiException.validation(invalid.field(), messages.get(invalid.key(), locale));
        }
        OffsetDateTime consumedAt = input.consumedAt() == null ? null : parse(input.consumedAt());
        return repository
                .update(uid, id, input, consumedAt)
                .orElseThrow(() -> ApiException.notFound(messages.get("not_found_nutrition", locale)));
    }

    public NutritionEntry delete(String uid, String id, String locale) {
        return repository
                .delete(uid, id)
                .orElseThrow(() -> ApiException.notFound(messages.get("not_found_nutrition", locale)));
    }

    private OffsetDateTime parse(String value) {
        OffsetDateTime parsed = parseNullable(value);
        return parsed == null ? OffsetDateTime.now() : parsed;
    }

    private OffsetDateTime parseNullable(String value) {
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
}
