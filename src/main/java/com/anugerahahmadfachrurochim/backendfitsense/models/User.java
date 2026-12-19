package com.anugerahahmadfachrurochim.backendfitsense.models;

import java.time.OffsetDateTime;

/**
 * Mirrors backend/src/models/user.rs and its camelCase JSON contract.
 */
public record User(
        String uid,
        String email,
        boolean emailVerified,
        String firstName,
        String middleName,
        String lastName,
        String fullName,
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
        String avatarUrl,
        int profileCompletion,
        String profileCompletedAt,
        String lastLoginAt,
        String createdAt,
        String updatedAt) {

    public static String buildFullName(String first, String middle, String last) {
        return java.util.stream.Stream.of(first, middle, last)
                .filter(value -> value != null && !value.trim().isEmpty())
                .map(String::trim)
                .collect(java.util.stream.Collectors.joining(" "));
    }

    public static int completionPercent(UserInput input) {
        int done = 0;
        int total = 8;
        if (notBlank(input.firstName())) done++;
        if (notBlank(input.lastName())) done++;
        if (notBlank(input.username())) done++;
        if (notBlank(input.gender())) done++;
        if (input.heightCm() != null && input.heightCm() > 0) done++;
        if (input.weightKg() != null && input.weightKg() > 0) done++;
        if (notBlank(input.activityLevel())) done++;
        if (notBlank(input.goal())) done++;
        return (int) Math.round((done * 100.0) / total);
    }

    public static User fromInput(
            String uid, boolean emailVerified, String email, UserInput input, OffsetDateTime now) {
        String fullName = buildFullName(input.firstName(), input.middleName(), input.lastName());
        int completion = completionPercent(input);
        return new User(
                uid,
                email == null ? "" : email.trim().toLowerCase(),
                emailVerified,
                trimToEmpty(input.firstName()),
                blankToNull(input.middleName()),
                trimToEmpty(input.lastName()),
                fullName,
                blankToNull(input.username()),
                blankToNull(input.birthPlace()),
                blankToNull(input.birthDate()),
                blankToNull(input.gender()),
                input.heightCm(),
                input.weightKg(),
                blankToNull(input.activityLevel()),
                blankToNull(input.goal()),
                input.locale() == null ? "en" : input.locale(),
                input.units() == null ? "metric" : input.units(),
                blankToNull(input.bio()),
                blankToNull(input.avatarUrl()),
                completion,
                completion >= 100 ? now.toString() : null,
                now.toString(),
                now.toString(),
                now.toString());
    }

    private static boolean notBlank(String value) {
        return value != null && !value.trim().isEmpty();
    }

    private static String trimToEmpty(String value) {
        return value == null ? "" : value.trim();
    }

    private static String blankToNull(String value) {
        if (value == null) return null;
        String trimmed = value.trim();
        return trimmed.isEmpty() ? null : trimmed;
    }
}
