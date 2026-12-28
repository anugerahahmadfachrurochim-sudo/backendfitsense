package com.anugerahahmadfachrurochim.backendfitsense.services;

import com.anugerahahmadfachrurochim.backendfitsense.data.row.HealthSummaryStats;

import com.anugerahahmadfachrurochim.backendfitsense.models.HealthAlert;
import com.anugerahahmadfachrurochim.backendfitsense.models.HealthMetricRow;
import com.anugerahahmadfachrurochim.backendfitsense.models.HealthSummary;
import com.anugerahahmadfachrurochim.backendfitsense.models.IdempotencyOutcome;
import com.anugerahahmadfachrurochim.backendfitsense.models.MeasurementInput;
import com.anugerahahmadfachrurochim.backendfitsense.models.MeasurementsResponse;
import com.anugerahahmadfachrurochim.backendfitsense.repositories.HealthAlertRepository;
import com.anugerahahmadfachrurochim.backendfitsense.repositories.HealthMeasurementRepository;
import com.anugerahahmadfachrurochim.backendfitsense.repositories.HealthSummaryRepository;
import com.anugerahahmadfachrurochim.backendfitsense.utils.JsonHash;
import com.anugerahahmadfachrurochim.backendfitsense.utils.MeasurementMapper;
import com.anugerahahmadfachrurochim.backendfitsense.http.ApiException;
import com.anugerahahmadfachrurochim.backendfitsense.localization.Messages;

import java.time.LocalDate;
import java.time.OffsetDateTime;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.UUID;

import org.springframework.stereotype.Service;
import tools.jackson.databind.ObjectMapper;

/**
 * Port of the health summary, measurement, and alert handlers.
 */
@Service
public class HealthService {

    private final HealthSummaryRepository summaryRepository;
    private final HealthAlertRepository alertRepository;
    private final HealthMeasurementRepository measurementRepository;
    private final MeasurementMapper measurementMapper;
    private final MeasurementValidator measurementValidator;
    private final HeartRateAlertService heartRateAlerts;
    private final IdempotencyService idempotency;
    private final Messages messages;
    private final ObjectMapper objectMapper;

    public HealthService(
            HealthSummaryRepository summaryRepository,
            HealthAlertRepository alertRepository,
            HealthMeasurementRepository measurementRepository,
            MeasurementMapper measurementMapper,
            MeasurementValidator measurementValidator,
            HeartRateAlertService heartRateAlerts,
            IdempotencyService idempotency,
            Messages messages,
            ObjectMapper objectMapper) {
        this.summaryRepository = summaryRepository;
        this.alertRepository = alertRepository;
        this.measurementRepository = measurementRepository;
        this.measurementMapper = measurementMapper;
        this.measurementValidator = measurementValidator;
        this.heartRateAlerts = heartRateAlerts;
        this.idempotency = idempotency;
        this.messages = messages;
        this.objectMapper = objectMapper;
    }

    public HealthSummary summary(String uid, String locale) {
        HealthSummaryStats stats =
                summaryRepository.stats(uid, LocalDate.now().toString());
        return new HealthSummary(
                OffsetDateTime.now().toString(),
                stats.minHeartRate(),
                stats.averageHeartRate(),
                stats.minHeartRate(),
                stats.maxHeartRate(),
                stats.readingsCount(),
                "manual",
                stats.lastMeasuredAt(),
                alertRepository.list(uid, 10, locale));
    }

    public MeasurementsResponse measurements(
            String uid, String metric, String from, String to, Integer limit) {
        int resolvedLimit = limit == null ? 100 : Math.max(1, Math.min(limit, 100));
        return new MeasurementsResponse(measurementRepository.list(
                uid,
                metric == null || metric.trim().isEmpty() ? null : metric,
                parse(from),
                parse(to),
                resolvedLimit));
    }

    public List<HealthAlert> alerts(String uid, String locale) {
        return alertRepository.list(uid, 50, locale);
    }

    public Object createMeasurement(
            String uid,
            MeasurementInput input,
            String idempotencyKey,
            String locale) {
        List<HealthMetricRow> rows = measurementMapper.rows(input);
        measurementValidator.validate(rows, messages, locale);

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
                    // Continue with the inserts below.
                }
            }
        }

        OffsetDateTime recordedAt = measurementMapper.recordedAt(input);
        String source = input.source() == null ? "manual" : input.source();
        boolean compatibility = input.metric() == null;
        String firstId = "";
        List<HealthAlert> createdAlerts = new ArrayList<>();
        for (HealthMetricRow row : rows) {
            String id = UUID.randomUUID().toString();
            if (firstId.isEmpty()) firstId = id;
            measurementRepository.insert(id, uid, row, source, recordedAt);
            if (row.metric().startsWith("heart_rate")) {
                createdAlerts.add(heartRateAlerts.maybeCreate(uid, row.value(), recordedAt, locale));
            }
        }

        Map<String, Object> response = new LinkedHashMap<>();
        if (compatibility) {
            response.put("alerts", createdAlerts);
        } else {
            HealthMetricRow first = rows.getFirst();
            response.put("id", firstId);
            response.put("metric", first.metric());
            response.put("value", first.value());
            response.put("unit", first.unit());
            response.put("source", source);
            response.put("recordedAt", recordedAt.toString());
            response.put("alerts", createdAlerts);
        }

        if (hasKey(idempotencyKey)) {
            idempotency.store(uid, idempotencyKey, hash, objectMapper.writeValueAsString(response));
        }
        return response;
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
}
