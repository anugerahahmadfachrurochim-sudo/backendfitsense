package com.anugerahahmadfachrurochim.backendfitsense.utils;

import com.anugerahahmadfachrurochim.backendfitsense.models.HealthMetricRow;
import com.anugerahahmadfachrurochim.backendfitsense.models.MeasurementInput;

import java.time.OffsetDateTime;
import java.util.ArrayList;
import java.util.List;

import org.springframework.stereotype.Component;

/**
 * Normalizes the canonical and mobile-compatibility measurement payloads.
 */
@Component
public class MeasurementMapper {

    public OffsetDateTime recordedAt(MeasurementInput input) {
        String value = input.recordedAt() != null ? input.recordedAt() : input.measuredAt();
        if (value != null) {
            try {
                return OffsetDateTime.parse(value);
            } catch (Exception ignored) {
                // Fall through to now, matching the Rust parser's default.
            }
        }
        return OffsetDateTime.now();
    }

    public List<HealthMetricRow> rows(MeasurementInput input) {
        if (input.metric() != null && input.value() != null) {
            String unit = input.unit() == null
                    ? defaultUnit(input.metric().trim())
                    : input.unit();
            return List.of(new HealthMetricRow(input.metric().trim(), input.value(), unit));
        }

        List<HealthMetricRow> rows = new ArrayList<>();
        if (input.heartRate() != null) {
            rows.add(new HealthMetricRow("heart_rate", input.heartRate(), "bpm"));
        }
        if (input.restingHeartRate() != null) {
            rows.add(new HealthMetricRow("resting_heart_rate", input.restingHeartRate(), "bpm"));
        }
        if (input.weightKg() != null) {
            rows.add(new HealthMetricRow("weight", input.weightKg(), "kg"));
        }
        if (input.sleepMinutes() != null) {
            rows.add(new HealthMetricRow("sleep_minutes", input.sleepMinutes(), "min"));
        }
        if (input.oxygenSaturation() != null) {
            rows.add(new HealthMetricRow("oxygen_saturation", input.oxygenSaturation(), "%"));
        }
        if (input.steps() != null) {
            rows.add(new HealthMetricRow("steps", input.steps(), "steps"));
        }
        if (input.calories() != null) {
            rows.add(new HealthMetricRow("calories", input.calories(), "kcal"));
        }
        if (input.distanceMeters() != null) {
            rows.add(new HealthMetricRow("distance_meters", input.distanceMeters(), "m"));
        }
        return rows;
    }

    private String defaultUnit(String metric) {
        return switch (metric) {
            case "heart_rate", "resting_heart_rate" -> "bpm";
            case "weight" -> "kg";
            case "sleep_minutes" -> "min";
            case "oxygen_saturation" -> "%";
            case "steps" -> "steps";
            case "calories" -> "kcal";
            case "distance_meters" -> "m";
            default -> "";
        };
    }
}
