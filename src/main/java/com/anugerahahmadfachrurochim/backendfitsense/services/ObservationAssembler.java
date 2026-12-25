package com.anugerahahmadfachrurochim.backendfitsense.services;

import com.anugerahahmadfachrurochim.backendfitsense.models.BodyMetric;
import com.anugerahahmadfachrurochim.backendfitsense.models.Measurement;
import com.anugerahahmadfachrurochim.backendfitsense.models.User;
import com.anugerahahmadfachrurochim.backendfitsense.repositories.BodyMetricRepository;
import com.anugerahahmadfachrurochim.backendfitsense.repositories.HealthMeasurementRepository;
import com.anugerahahmadfachrurochim.backendfitsense.repositories.UserRepository;
import com.anugerahahmadfachrurochim.backendfitsense.repositories.UserBodyProfileRepository;

import java.time.LocalDate;
import java.time.OffsetDateTime;
import java.time.Period;
import java.util.HashSet;
import java.util.LinkedHashMap;
import java.util.Map;
import java.util.Set;

import org.springframework.stereotype.Component;

/**
 * Builds the canonical ML observation from the data already stored for one
 * user, so the intelligence endpoints never screen an empty payload.
 *
 * <p>Sources, in increasing priority: the user profile, the latest health
 * measurement per metric, and the latest body-metric entries. Only fields the
 * ML observation schema understands are emitted; unknown metrics are ignored.
 */
@Component
public class ObservationAssembler {

    /** Stored measurement metric -> ML observation field. */
    private static final Map<String, String> MEASUREMENT_FIELDS = Map.ofEntries(
            Map.entry("heart_rate", "heart_rate"),
            Map.entry("resting_heart_rate", "resting_heart_rate"),
            Map.entry("pulse_rate_bpm", "pulse_rate_bpm"),
            Map.entry("heart_rate_variability_ms", "heart_rate_variability_ms"),
            Map.entry("systolic_bp", "systolic_bp"),
            Map.entry("diastolic_bp", "diastolic_bp"),
            Map.entry("spo2_percent", "spo2_percent"),
            Map.entry("body_temperature_c", "body_temperature_c"),
            Map.entry("fasting_glucose_mg_dl", "fasting_glucose_mg_dl"),
            Map.entry("hba1c_percent", "hba1c_percent"),
            Map.entry("total_cholesterol_mg_dl", "total_cholesterol_mg_dl"),
            Map.entry("hemoglobin_g_dl", "hemoglobin_g_dl"),
            Map.entry("weight", "body_weight_kg"),
            Map.entry("sleep_minutes", "sleep_hours"),
            // Mobile compatibility and short aliases.
            Map.entry("blood_glucose", "fasting_glucose_mg_dl"),
            Map.entry("glucose", "fasting_glucose_mg_dl"),
            Map.entry("oxygen_saturation", "spo2_percent"),
            Map.entry("spo2", "spo2_percent"),
            Map.entry("temperature", "body_temperature_c"),
            Map.entry("body_temperature", "body_temperature_c"),
            Map.entry("cholesterol", "total_cholesterol_mg_dl"),
            Map.entry("hba1c", "hba1c_percent"),
            Map.entry("hemoglobin", "hemoglobin_g_dl"),
            Map.entry("systolic", "systolic_bp"),
            Map.entry("diastolic", "diastolic_bp"),
            Map.entry("pulse", "pulse_rate_bpm"),
            Map.entry("hrv", "heart_rate_variability_ms"));

    private final UserRepository users;
    private final HealthMeasurementRepository measurements;
    private final BodyMetricRepository bodyMetrics;
    private final UserBodyProfileRepository bodyProfiles;

    public ObservationAssembler(
            UserRepository users,
            HealthMeasurementRepository measurements,
            BodyMetricRepository bodyMetrics,
            UserBodyProfileRepository bodyProfiles) {
        this.users = users;
        this.measurements = measurements;
        this.bodyMetrics = bodyMetrics;
        this.bodyProfiles = bodyProfiles;
    }

    /** One validated-shape observation for the user, never null. */
    public Map<String, Object> observation(String uid) {
        Map<String, Object> observation = new LinkedHashMap<>();
        User user = users.findById(uid).orElse(null);
        Integer age = null;
        if (user != null) {
            put(observation, "height_cm", user.heightCm());
            put(observation, "body_weight_kg", user.weightKg());
            age = age(user.birthDate());
            if (age != null) {
                observation.put("age_years", age);
            }
            String sex = sex(user.gender());
            if (sex != null) {
                observation.put("sex", sex);
            }
        }
        observation.put(
                "profile", age != null && age >= 65 ? "older_adult" : "general");

        // The repository returns newest first, so the first value per field wins.
        Set<String> seen = new HashSet<>();
        for (Measurement measurement :
                measurements.list(uid, null, null, null, 200)) {
            String field = MEASUREMENT_FIELDS.get(measurement.metric());
            if (field == null || !seen.add(field)) {
                continue;
            }
            double value = measurement.value();
            observation.put(
                    field, "sleep_hours".equals(field) ? value / 60.0 : value);
        }

        // Explicit body-metric entries are the most recent physical values.
        Set<String> bodyFields = new HashSet<>();
        for (BodyMetric metric : bodyMetrics.list(uid)) {
            if (metric.weightKg() != null && bodyFields.add("body_weight_kg")) {
                observation.put("body_weight_kg", metric.weightKg());
            }
            if (metric.bodyFatPercent() != null
                    && bodyFields.add("body_fat_percent")) {
                observation.put("body_fat_percent", metric.bodyFatPercent());
            }
            if (metric.waistCm() != null && bodyFields.add("waist_cm")) {
                observation.put("waist_cm", metric.waistCm());
            }
        }

        // The dedicated profile is the source of truth for personalization.
        bodyProfiles.find(uid).ifPresent(profile -> {
            put(observation, "height_cm", profile.heightCm());
            put(observation, "body_weight_kg", profile.weightKg());
            put(observation, "waist_cm", profile.waistCm());
            Integer profileAge = age(profile.birthDate());
            if (profileAge != null) {
                observation.put("age_years", profileAge);
            }
            String profileSex = sex(profile.gender());
            if (profileSex != null) {
                observation.put("sex", profileSex);
            }
            if (profile.fitnessLevel() != null) {
                observation.put("fitness_level", profile.fitnessLevel());
            }
            if (profile.handDominance() != null) {
                observation.put("hand_dominance", profile.handDominance());
            }
            if (profile.exerciseTarget() != null) {
                observation.put("exercise_target", profile.exerciseTarget());
            }
        });

        observation.put("observed_at", OffsetDateTime.now().toString());
        observation.put("source", "manual");
        return observation;
    }

    private static void put(Map<String, Object> target, String key, Double value) {
        if (value != null) {
            target.put(key, value);
        }
    }

    private static Integer age(String birthDate) {
        if (birthDate == null || birthDate.isBlank()) {
            return null;
        }
        try {
            int years = Period.between(
                            LocalDate.parse(birthDate.trim()), LocalDate.now())
                    .getYears();
            return years >= 0 && years <= 120 ? years : null;
        } catch (RuntimeException exception) {
            return null;
        }
    }

    private static String sex(String gender) {
        if (gender == null) {
            return null;
        }
        String value = gender.trim().toLowerCase();
        return switch (value) {
            case "male", "female", "other" -> value;
            default -> null;
        };
    }
}
