package com.anugerahahmadfachrurochim.backendfitsense.services;

import com.anugerahahmadfachrurochim.backendfitsense.models.HealthMetricRow;
import com.anugerahahmadfachrurochim.backendfitsense.http.ApiException;
import com.anugerahahmadfachrurochim.backendfitsense.localization.Messages;

import java.util.List;

import org.springframework.stereotype.Component;

/**
 * Port of validate_rows in backend/src/http/handlers/health.rs.
 */
@Component
public class MeasurementValidator {

    public void validate(List<HealthMetricRow> rows, Messages messages, String locale) {
        if (rows.isEmpty()) {
            throw ApiException.validation(
                    "metric", messages.get("validation_measurement_required", locale));
        }
        for (HealthMetricRow row : rows) {
            if (!Double.isFinite(row.value()) || row.value() <= 0) {
                throw ApiException.validation(
                        "value", messages.get("validation_measurement_positive", locale));
            }
            if (row.metric().startsWith("heart_rate") && row.value() > 300) {
                throw ApiException.validation(
                        "value", messages.get("validation_heart_rate_max", locale));
            }
            if ("sleep_minutes".equals(row.metric()) && row.value() > 24 * 60) {
                throw ApiException.validation(
                        "value", messages.get("validation_sleep_max", locale));
            }
            if ("oxygen_saturation".equals(row.metric()) && (row.value() < 50 || row.value() > 100)) {
                throw ApiException.validation(
                        "value", messages.get("validation_spo2_range", locale));
            }
        }
    }
}
