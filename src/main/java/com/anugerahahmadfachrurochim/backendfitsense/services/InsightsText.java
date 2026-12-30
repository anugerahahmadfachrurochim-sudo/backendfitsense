package com.anugerahahmadfachrurochim.backendfitsense.services;

import com.anugerahahmadfachrurochim.backendfitsense.localization.Messages;
import java.util.Locale;
import org.springframework.stereotype.Component;

/**
 * Bilingual copy for deterministic insight rules backed by {@link Messages}.
 */
@Component
public class InsightsText {

    private final Messages messages;

    public InsightsText(Messages messages) {
        this.messages = messages;
    }

    public String disclaimer(String locale) {
        return messages.get("insight_disclaimer", locale);
    }

    public String moveMoreTitle(String locale) {
        return messages.get("insight_move_more_title", locale);
    }

    public String moveMoreSummary(String locale, int minutes) {
        return messages.get("insight_move_more_summary", locale, minutes);
    }

    public String activityMinutesEvidence(String locale, int minutes) {
        return messages.get("insight_evidence_activity_minutes", locale, minutes);
    }

    public String sessionsEvidence(String locale, int sessions) {
        return messages.get("insight_evidence_sessions", locale, sessions);
    }

    public String generalRecommendation(String locale) {
        return messages.get("insight_general_recommendation", locale);
    }

    public String moveMoreActionOne(String locale) {
        return messages.get("insight_move_more_action_1", locale);
    }

    public String moveMoreActionTwo(String locale) {
        return messages.get("insight_move_more_action_2", locale);
    }

    public String onTrackTitle(String locale) {
        return messages.get("insight_on_track_title", locale);
    }

    public String onTrackSummary(String locale, int minutes, int sessions) {
        return messages.get("insight_on_track_summary", locale, minutes, sessions);
    }

    public String caloriesEvidence(String locale, double calories) {
        return messages.get("insight_evidence_calories", locale, Math.round(calories));
    }

    public String onTrackAction(String locale) {
        return messages.get("insight_on_track_action", locale);
    }

    public String tryWorkoutTitle(String locale) {
        return messages.get("insight_try_workout_title", locale);
    }

    public String tryWorkoutSummary(String locale) {
        return messages.get("insight_try_workout_summary", locale);
    }

    public String workoutZeroEvidence(String locale) {
        return messages.get("insight_evidence_workout_zero", locale);
    }

    public String tryWorkoutActionOne(String locale) {
        return messages.get("insight_try_workout_action_1", locale);
    }

    public String tryWorkoutActionTwo(String locale) {
        return messages.get("insight_try_workout_action_2", locale);
    }

    public String streakTitle(String locale) {
        return messages.get("insight_streak_title", locale);
    }

    public String streakSummary(String locale, int workouts) {
        return messages.get("insight_streak_summary", locale, workouts);
    }

    public String workoutCountEvidence(String locale, int workouts) {
        return messages.get("insight_evidence_workout_count", locale, workouts);
    }

    public String streakAction(String locale) {
        return messages.get("insight_streak_action", locale);
    }

    public String heartRateTitle(String locale) {
        return messages.get("insight_hr_title", locale);
    }

    public String heartRateSummary(String locale, double average) {
        return messages.get("insight_hr_summary", locale, Math.round(average));
    }

    public String heartRateEvidence(String locale, double average) {
        return messages.get("insight_evidence_hr", locale, Math.round(average));
    }

    public String heartRateActionOne(String locale) {
        return messages.get("insight_hr_action_1", locale);
    }

    public String heartRateActionTwo(String locale) {
        return messages.get("insight_hr_action_2", locale);
    }

    public String comeBackTitle(String locale) {
        return messages.get("insight_comeback_title", locale);
    }

    public String comeBackSummary(String locale, long idleHours) {
        return messages.get("insight_comeback_summary", locale, idleHours);
    }

    public String lastActivityEvidence(String locale, String lastActivity) {
        return messages.get("insight_evidence_last_activity", locale, lastActivity);
    }

    public String comeBackAction(String locale) {
        return messages.get("insight_comeback_action", locale);
    }

    public String number(double value) {
        return String.format(Locale.ROOT, "%.0f", value);
    }
}
