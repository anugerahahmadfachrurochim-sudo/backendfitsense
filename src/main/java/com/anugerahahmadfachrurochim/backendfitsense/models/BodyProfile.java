package com.anugerahahmadfachrurochim.backendfitsense.models;

/**
 * Height/weight-derived numbers shown next to the workout catalog.
 *
 * <p>BMI uses height and weight; the ideal range uses height only; the calorie
 * estimate of each exercise uses weight. Nothing is invented when the profile
 * has not filled a value: the field stays null.
 */
public record BodyProfile(
        Double heightCm,
        Double weightKg,
        Double bmi,
        Double idealMinKg,
        Double idealMaxKg) {

    public static BodyProfile of(Double heightCm, Double weightKg) {
        Double bmi = null;
        Double min = null;
        Double max = null;
        if (heightCm != null && heightCm > 0) {
            double meters = heightCm / 100.0;
            if (weightKg != null && weightKg > 0) {
                bmi = round(weightKg / (meters * meters));
            }
            min = round(18.5 * meters * meters);
            max = round(24.9 * meters * meters);
        }
        return new BodyProfile(heightCm, weightKg, bmi, min, max);
    }

    private static Double round(Double value) {
        return value == null ? null : Math.round(value * 10) / 10.0;
    }
}
