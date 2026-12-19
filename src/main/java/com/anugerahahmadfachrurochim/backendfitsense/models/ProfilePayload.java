package com.anugerahahmadfachrurochim.backendfitsense.models;

/**
 * Request body for PUT /api/users/me.
 */
public record ProfilePayload(
        String email,
        String firstName,
        String middleName,
        String lastName,
        String username,
        String birthPlace,
        String birthDate,
        String gender,
        Double heightCm,
        Double weightKg,
        String activityLevel,
        String goal,
        String locale,
        String units,
        String bio,
        String avatarUrl) {
}
