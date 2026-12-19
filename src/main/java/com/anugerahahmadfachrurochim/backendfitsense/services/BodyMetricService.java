package com.anugerahahmadfachrurochim.backendfitsense.services;

import com.anugerahahmadfachrurochim.backendfitsense.models.BodyMetric;
import com.anugerahahmadfachrurochim.backendfitsense.models.BodyMetricInput;
import com.anugerahahmadfachrurochim.backendfitsense.models.BodyMetricUpdateInput;
import com.anugerahahmadfachrurochim.backendfitsense.models.BodyMetricsResponse;
import com.anugerahahmadfachrurochim.backendfitsense.models.FieldError;
import com.anugerahahmadfachrurochim.backendfitsense.repositories.BodyMetricRepository;
import com.anugerahahmadfachrurochim.backendfitsense.http.ApiException;
import com.anugerahahmadfachrurochim.backendfitsense.localization.Messages;

import java.time.OffsetDateTime;
import java.util.UUID;

import org.springframework.stereotype.Service;

@Service
public class BodyMetricService {

    private final BodyMetricRepository repository;
    private final BodyMetricValidator validator;
    private final Messages messages;

    public BodyMetricService(
            BodyMetricRepository repository,
            BodyMetricValidator validator,
            Messages messages) {
        this.repository = repository;
        this.validator = validator;
        this.messages = messages;
    }

    public BodyMetricsResponse index(String uid) {
        return new BodyMetricsResponse(repository.list(uid));
    }

    public BodyMetric store(String uid, BodyMetricInput input, String locale) {
        FieldError invalid = validator.validate(input);
        if (invalid != null) {
            throw ApiException.validation(
                    invalid.field(), messages.get(invalid.key(), locale));
        }
        return repository
                .insert(uid, UUID.randomUUID().toString(), input, parse(input.measuredAt()))
                .orElseThrow(() -> new IllegalStateException("body metric insert returned no row"));
    }

    public BodyMetric update(
            String uid, String id, BodyMetricUpdateInput input, String locale) {
        FieldError invalid = validator.validateUpdate(input);
        if (invalid != null) {
            throw ApiException.validation(
                    invalid.field(), messages.get(invalid.key(), locale));
        }
        OffsetDateTime measuredAt = input.measuredAt() == null ? null : parse(input.measuredAt());
        return repository
                .update(uid, id, input, measuredAt)
                .orElseThrow(() -> ApiException.notFound(messages.get("not_found_body_metric", locale)));
    }

    public BodyMetric delete(String uid, String id, String locale) {
        return repository
                .delete(uid, id)
                .orElseThrow(() -> ApiException.notFound(messages.get("not_found_body_metric", locale)));
    }

    private OffsetDateTime parse(String value) {
        if (value == null || value.isBlank()) return OffsetDateTime.now();
        try {
            return OffsetDateTime.parse(value);
        } catch (Exception exception) {
            return OffsetDateTime.now();
        }
    }
}
