package com.anugerahahmadfachrurochim.backendfitsense.services;

import com.anugerahahmadfachrurochim.backendfitsense.models.FieldError;
import com.anugerahahmadfachrurochim.backendfitsense.models.ProfilePayload;

import java.time.LocalDate;
import java.time.format.DateTimeParseException;
import java.util.List;

import org.springframework.stereotype.Component;

/**
 * Port of validate_payload in backend/src/http/handlers/profile.rs.
 */
@Component
public class ProfileValidator {

    public FieldError validate(ProfilePayload payload) {
        if (blank(payload.firstName())) return new FieldError("firstName", "validation_first_name_required");
        if (blank(payload.lastName())) return new FieldError("lastName", "validation_last_name_required");
        if (payload.heightCm() != null && (payload.heightCm() < 80 || payload.heightCm() > 250)) {
            return new FieldError("heightCm", "validation_height_range");
        }
        if (payload.weightKg() != null && (payload.weightKg() < 20 || payload.weightKg() > 300)) {
            return new FieldError("weightKg", "validation_weight_range");
        }
        if (!blank(payload.birthDate())) {
            try {
                LocalDate date = LocalDate.parse(payload.birthDate().trim());
                if (date.isAfter(LocalDate.now())) {
                    return new FieldError("birthDate", "validation_birth_date_future");
                }
            } catch (DateTimeParseException exception) {
                return new FieldError("birthDate", "validation_birth_date_invalid");
            }
        }
        if (!blank(payload.gender())
                && !List.of("male", "female", "other").contains(payload.gender().trim())) {
            return new FieldError("gender", "validation_gender");
        }
        if (!blank(payload.units())
                && !List.of("metric", "imperial").contains(payload.units().trim())) {
            return new FieldError("units", "validation_units");
        }
        if (!blank(payload.activityLevel())
                && !List.of("sedentary", "low", "moderate", "active", "extreme")
                .contains(payload.activityLevel().trim())) {
            return new FieldError("activityLevel", "validation_activity_level");
        }
        if (!blank(payload.goal())
                && !List.of("lose_weight", "maintain", "build_muscle", "endurance", "general_health")
                .contains(payload.goal().trim())) {
            return new FieldError("goal", "validation_fitness_goal");
        }
        if (!blank(payload.locale())
                && !List.of("id", "en").contains(payload.locale().trim())) {
            return new FieldError("locale", "validation_locale");
        }
        if (payload.bio() != null && payload.bio().codePointCount(0, payload.bio().length()) > 500) {
            return new FieldError("bio", "validation_bio_length");
        }
        if (!blank(payload.avatarUrl())) {
            String avatar = payload.avatarUrl().trim();
            boolean dataUri = List.of(
                            "data:image/png;base64,",
                            "data:image/jpeg;base64,",
                            "data:image/webp;base64,")
                    .stream()
                    .anyMatch(avatar::startsWith);
            if (!dataUri && !avatar.startsWith("https://")) {
                return new FieldError("avatarUrl", "validation_avatar_url");
            }
            if (avatar.length() > 512_000) {
                return new FieldError("avatarUrl", "validation_avatar_size");
            }
        }
        return null;
    }

    private static boolean blank(String value) {
        return value == null || value.trim().isEmpty();
    }
}
