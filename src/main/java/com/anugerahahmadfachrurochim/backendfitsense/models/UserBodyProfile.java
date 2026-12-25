package com.anugerahahmadfachrurochim.backendfitsense.models;

/**
 * Persisted anthropometric and personalization profile for activity monitoring.
 */
public record UserBodyProfile(
        String gender,
        String birthDate,
        Double heightCm,
        Double weightKg,
        Double waistCm,
        String fitnessLevel,
        String handDominance,
        String exerciseTarget,
        Double bmi) {

    public static UserBodyProfile of(
            String gender,
            String birthDate,
            Double heightCm,
            Double weightKg,
            Double waistCm,
            String fitnessLevel,
            String handDominance,
            String exerciseTarget) {
        Double bmi = null;
        if (heightCm != null && heightCm > 0 && weightKg != null && weightKg > 0) {
            bmi = BodyProfile.of(heightCm, weightKg, null, null, null).bmi();
        }
        return new UserBodyProfile(
                gender,
                birthDate,
                heightCm,
                weightKg,
                waistCm,
                fitnessLevel,
                handDominance,
                exerciseTarget,
                bmi);
    }
}
