package com.anugerahahmadfachrurochim.backendfitsense.models;

import java.time.LocalDate;
import java.time.Period;

/**
 * Height/weight-derived numbers shown next to the workout catalog.
 *
 * <p>BMI uses height and weight, the ideal range uses height, the calorie
 * estimate of each exercise uses weight, and the automatic goal plus its daily
 * calorie and protein targets use all of them together. Nothing is invented
 * when the profile has not filled a value: the field stays null.
 */
public record BodyProfile(
        Double heightCm,
        Double weightKg,
        Double bmi,
        String bmiCategory,
        Double idealMinKg,
        Double idealMaxKg,
        String goal,
        Integer bmr,
        Integer maintenanceCalories,
        Integer recommendedCalories,
        Integer proteinTargetG,
        Integer maxHeartRate,
        Integer waterTargetMl) {

    public static BodyProfile of(
            Double heightCm,
            Double weightKg,
            Integer ageYears,
            String sex,
            String activityLevel) {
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
        String goal = goal(bmi);
        Integer bmr = basalCalories(weightKg, heightCm, ageYears, sex);
        Integer maintenance = maintenanceCalories(bmr, activityLevel);
        return new BodyProfile(
                heightCm,
                weightKg,
                bmi,
                bmiCategory(bmi),
                min,
                max,
                goal,
                bmr,
                maintenance,
                recommendedCalories(maintenance, goal),
                proteinTarget(weightKg, goal),
                ageYears == null ? null : (int) Math.round(208 - 0.7 * ageYears),
                weightKg == null ? null : (int) Math.round(weightKg * 35));
    }

    /** Stable category id for the BMI value. */
    public static String bmiCategory(Double bmi) {
        if (bmi == null) {
            return null;
        }
        if (bmi < 18.5) {
            return "underweight";
        }
        if (bmi < 25) {
            return "ideal";
        }
        if (bmi < 30) {
            return "overweight";
        }
        return "obese";
    }

    /** Stable goal id derived from BMI: the app decides this automatically. */
    public static String goal(Double bmi) {
        if (bmi == null) {
            return null;
        }
        if (bmi < 18.5) {
            return "gain_weight";
        }
        if (bmi >= 25) {
            return "lose_weight";
        }
        return "build_muscle";
    }

    /** Mifflin-St Jeor basal metabolic rate. */
    private static Integer basalCalories(
            Double weightKg, Double heightCm, Integer ageYears, String sex) {
        if (weightKg == null || heightCm == null || ageYears == null) {
            return null;
        }
        double bmr = 10 * weightKg
                + 6.25 * heightCm
                - 5 * ageYears
                + ("female".equals(sex) ? -161 : 5);
        return (int) Math.round(bmr);
    }

    /** BMR times an activity factor. */
    private static Integer maintenanceCalories(Integer bmr, String activityLevel) {
        if (bmr == null) {
            return null;
        }
        double factor = switch (activityLevel == null ? "" : activityLevel.trim().toLowerCase()) {
            case "sedentary" -> 1.2;
            case "light" -> 1.375;
            case "moderate" -> 1.55;
            case "active" -> 1.725;
            case "very_active", "very active" -> 1.9;
            default -> 1.375;
        };
        return (int) Math.round(bmr * factor);
    }


    private static Integer recommendedCalories(Integer maintenance, String goal) {
        if (maintenance == null || goal == null) {
            return null;
        }
        return switch (goal) {
            case "lose_weight" -> Math.max(1200, maintenance - 500);
            case "gain_weight" -> maintenance + 300;
            default -> maintenance + 200; // build_muscle
        };
    }

    private static Integer proteinTarget(Double weightKg, String goal) {
        if (weightKg == null) {
            return null;
        }
        double factor = switch (goal == null ? "" : goal) {
            case "lose_weight" -> 2.0;
            case "gain_weight", "build_muscle" -> 1.8;
            default -> 1.4;
        };
        return (int) Math.round(weightKg * factor);
    }

    /** Whole years between an ISO birth date and today, or null. */
    public static Integer ageOf(String birthDate) {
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

    /** ML sex vocabulary from the stored gender, or null when unknown. */
    public static String sexOf(String gender) {
        if (gender == null) {
            return null;
        }
        String value = gender.trim().toLowerCase();
        return switch (value) {
            case "male", "female", "other" -> value;
            default -> null;
        };
    }

    private static Double round(Double value) {
        return value == null ? null : Math.round(value * 10) / 10.0;
    }
}
