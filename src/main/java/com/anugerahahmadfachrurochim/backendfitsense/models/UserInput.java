package com.anugerahahmadfachrurochim.backendfitsense.models;

/**
 * Canonical mutable profile input, mirroring UserInput in the Rust model.
 */
public record UserInput(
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
