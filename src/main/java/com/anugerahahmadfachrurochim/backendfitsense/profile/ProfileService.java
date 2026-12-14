package com.anugerahahmadfachrurochim.backendfitsense.profile;

import com.anugerahahmadfachrurochim.backendfitsense.http.ApiException;
import com.anugerahahmadfachrurochim.backendfitsense.http.AuthContext;
import com.anugerahahmadfachrurochim.backendfitsense.http.FieldError;
import com.anugerahahmadfachrurochim.backendfitsense.http.JsonHash;
import com.anugerahahmadfachrurochim.backendfitsense.idempotency.IdempotencyOutcome;
import com.anugerahahmadfachrurochim.backendfitsense.idempotency.IdempotencyService;
import com.anugerahahmadfachrurochim.backendfitsense.localization.Messages;
import java.time.OffsetDateTime;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Service;
import tools.jackson.databind.ObjectMapper;

@Service
public class ProfileService {

    private final UserRepository repository;
    private final ProfileValidator validator;
    private final ProfileMapper mapper;
    private final IdempotencyService idempotency;
    private final Messages messages;
    private final ObjectMapper objectMapper;

    public ProfileService(
            UserRepository repository,
            ProfileValidator validator,
            ProfileMapper mapper,
            IdempotencyService idempotency,
            Messages messages,
            ObjectMapper objectMapper) {
        this.repository = repository;
        this.validator = validator;
        this.mapper = mapper;
        this.idempotency = idempotency;
        this.messages = messages;
        this.objectMapper = objectMapper;
    }

    public User show(AuthContext auth, String locale) {
        return repository
                .findById(auth.uid())
                .orElseThrow(() -> ApiException.notFound(messages.get("not_found_user", locale)));
    }

    public ResponseEntity<?> upsert(
            AuthContext auth, ProfilePayload payload, String idempotencyKey, String locale) {
        FieldError invalid = validator.validate(payload);
        if (invalid != null) {
            throw ApiException.validation(invalid.field(), messages.get(invalid.key(), locale));
        }

        String hash = JsonHash.of(objectMapper, payload);
        if (hasKey(idempotencyKey)) {
            IdempotencyOutcome outcome = idempotency.begin(auth.uid(), idempotencyKey, hash);
            switch (outcome.status()) {
                case REPLAY -> {
                    return ResponseEntity.ok(objectMapper.readTree(outcome.body()));
                }
                case CONFLICT -> throw ApiException.conflict(
                        "IDEMPOTENCY_KEY_REUSED", messages.get("idempotency_key_reused", locale));
                case FRESH -> {
                    // Continue with the write below.
                }
            }
        }

        UserInput input = mapper.toInput(payload, auth.email());
        User saved = repository.upsert(User.fromInput(
                auth.uid(),
                Boolean.TRUE.equals(auth.emailVerified()),
                input.email(),
                input,
                OffsetDateTime.now()));

        if (hasKey(idempotencyKey)) {
            idempotency.store(auth.uid(), idempotencyKey, hash, objectMapper.writeValueAsString(saved));
        }
        return ResponseEntity.ok(saved);
    }

    private static boolean hasKey(String key) {
        return key != null && !key.isBlank();
    }
}
