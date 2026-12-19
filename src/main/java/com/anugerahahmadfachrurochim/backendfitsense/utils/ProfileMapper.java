package com.anugerahahmadfachrurochim.backendfitsense.utils;

import com.anugerahahmadfachrurochim.backendfitsense.models.ProfilePayload;
import com.anugerahahmadfachrurochim.backendfitsense.models.UserInput;
import org.springframework.stereotype.Component;

/**
 * Converts the HTTP payload into the canonical model input.
 */
@Component
public class ProfileMapper {

    public UserInput toInput(ProfilePayload payload, String fallbackEmail) {
        String email = payload.email() == null || payload.email().trim().isEmpty()
                ? (fallbackEmail == null ? "" : fallbackEmail)
                : payload.email();
        return new UserInput(
                email,
                payload.firstName(),
                payload.middleName(),
                payload.lastName(),
                payload.username(),
                payload.birthPlace(),
                payload.birthDate(),
                payload.gender(),
                payload.heightCm(),
                payload.weightKg(),
                payload.activityLevel(),
                payload.goal(),
                payload.locale(),
                payload.units(),
                payload.bio(),
                payload.avatarUrl());
    }
}
