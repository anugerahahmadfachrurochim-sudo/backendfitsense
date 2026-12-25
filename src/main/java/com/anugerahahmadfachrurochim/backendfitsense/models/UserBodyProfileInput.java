package com.anugerahahmadfachrurochim.backendfitsense.models;

/**
 * Request body for PUT /api/body-profile.
 */
public record UserBodyProfileInput(
        String gender,
        String birthDate,
        Double heightCm,
        Double weightKg,
        Double waistCm,
        String fitnessLevel,
        String handDominance,
        String exerciseTarget) {
}
