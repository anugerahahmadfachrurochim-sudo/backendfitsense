package com.anugerahahmadfachrurochim.backendfitsense.data.row;

/**
 * Raw bilingual plan row from workout_plans.
 */
public record WorkoutPlanRow(
        String id,
        String title,
        String titleEn,
        String description,
        String descriptionEn,
        int durationMinutes,
        String level,
        boolean isFeatured,
        String category,
        String focus,
        String focusEn) {
}
