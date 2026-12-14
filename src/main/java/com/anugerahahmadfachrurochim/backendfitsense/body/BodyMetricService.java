package com.anugerahahmadfachrurochim.backendfitsense.body;

import com.anugerahahmadfachrurochim.backendfitsense.http.ApiException;
import com.anugerahahmadfachrurochim.backendfitsense.http.FieldError;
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

    private OffsetDateTime parse(String value) {
        if (value == null || value.isBlank()) return OffsetDateTime.now();
        try {
            return OffsetDateTime.parse(value);
        } catch (Exception exception) {
            return OffsetDateTime.now();
        }
    }
}
