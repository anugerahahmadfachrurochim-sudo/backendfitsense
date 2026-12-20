package com.anugerahahmadfachrurochim.backendfitsense.services;

import com.anugerahahmadfachrurochim.backendfitsense.data.row.InsightActivityStats;

import com.anugerahahmadfachrurochim.backendfitsense.models.InsightsResponse;
import com.anugerahahmadfachrurochim.backendfitsense.models.RuleInsight;
import com.anugerahahmadfachrurochim.backendfitsense.repositories.InsightsRepository;

import java.time.Duration;
import java.time.LocalDate;
import java.time.OffsetDateTime;
import java.util.ArrayList;
import java.util.List;

import org.springframework.stereotype.Service;
import tools.jackson.databind.ObjectMapper;

@Service
public class InsightsService {

    private static final String RULES_VERSION = "rules-v1";

    private final InsightsRepository repository;
    private final InsightsText text;
    private final NotificationService notifications;
    private final ObjectMapper objectMapper;

    public InsightsService(
            InsightsRepository repository,
            InsightsText text,
            NotificationService notifications,
            ObjectMapper objectMapper) {
        this.repository = repository;
        this.text = text;
        this.notifications = notifications;
        this.objectMapper = objectMapper;
    }

    public InsightsResponse feed(String uid, String locale) {
        ensureRules(uid, locale);
        return new InsightsResponse(repository.feed(uid, locale));
    }

    /**
     * Generates deterministic rules for today and stores one row per locale.
     *
     * <p>Notifications are written with both UI languages so switching between
     * Indonesian and English never leaves the inbox in the other language.
     */
    public void ensureRules(String uid, String locale) {
        OffsetDateTime now = OffsetDateTime.now();
        OffsetDateTime from = now.minusDays(7);
        String day = LocalDate.now().toString();
        InsightActivityStats activity = repository.activity(uid, from);
        int workouts = repository.workouts(uid, from);
        Double heartRate = repository.heartRateAverage(uid, from);
        OffsetDateTime lastActivity = repository.lastActivity(uid);

        String otherLocale = "id".equals(locale) ? "en" : "id";
        List<RuleInsight> rules =
                buildRules(activity, workouts, heartRate, lastActivity, day, locale);
        List<RuleInsight> otherRules =
                buildRules(activity, workouts, heartRate, lastActivity, day, otherLocale);
        boolean english = "en".equals(locale);

        for (int index = 0; index < rules.size(); index++) {
            RuleInsight rule = rules.get(index);
            repository.insert(
                    rule.id(),
                    uid,
                    rule.category(),
                    rule.priority(),
                    rule.title(),
                    rule.summary(),
                    objectMapper.writeValueAsString(rule.evidence()),
                    objectMapper.writeValueAsString(rule.actions()),
                    text.disclaimer(locale),
                    RULES_VERSION,
                    now,
                    locale);
            RuleInsight counterpart =
                    index < otherRules.size() ? otherRules.get(index) : rule;
            notifications.createOnce(
                    "insight-" + baseId(rule.id(), locale),
                    uid,
                    "insight",
                    english ? counterpart.title() : rule.title(),
                    english ? rule.title() : counterpart.title(),
                    english ? counterpart.summary() : rule.summary(),
                    english ? rule.summary() : counterpart.summary(),
                    "insights",
                    now);
        }
    }

    private List<RuleInsight> buildRules(
            InsightActivityStats activity,
            int workouts,
            Double heartRate,
            OffsetDateTime lastActivity,
            String day,
            String locale) {
        List<RuleInsight> rules = new ArrayList<>();

        if (activity.minutes() < 90) {
            rules.add(new RuleInsight(
                    "rule-%s-move-more-%s".formatted(day, locale),
                    "activity",
                    "high",
                    text.moveMoreTitle(locale),
                    text.moveMoreSummary(locale, activity.minutes()),
                    List.of(
                            text.activityMinutesEvidence(locale, activity.minutes()),
                            text.sessionsEvidence(locale, activity.sessions()),
                            text.generalRecommendation(locale)),
                    List.of(
                            text.moveMoreActionOne(locale),
                            text.moveMoreActionTwo(locale))));
        } else {
            rules.add(new RuleInsight(
                    "rule-%s-activity-on-track-%s".formatted(day, locale),
                    "activity",
                    "normal",
                    text.onTrackTitle(locale),
                    text.onTrackSummary(locale, activity.minutes(), activity.sessions()),
                    List.of(
                            text.activityMinutesEvidence(locale, activity.minutes()),
                            text.sessionsEvidence(locale, activity.sessions()),
                            text.caloriesEvidence(locale, activity.calories())),
                    List.of(text.onTrackAction(locale))));
        }

        if (workouts == 0) {
            rules.add(new RuleInsight(
                    "rule-%s-try-workout-%s".formatted(day, locale),
                    "workout",
                    "normal",
                    text.tryWorkoutTitle(locale),
                    text.tryWorkoutSummary(locale),
                    List.of(text.workoutZeroEvidence(locale)),
                    List.of(
                            text.tryWorkoutActionOne(locale),
                            text.tryWorkoutActionTwo(locale))));
        } else if (workouts >= 3) {
            rules.add(new RuleInsight(
                    "rule-%s-workout-streak-%s".formatted(day, locale),
                    "workout",
                    "normal",
                    text.streakTitle(locale),
                    text.streakSummary(locale, workouts),
                    List.of(text.workoutCountEvidence(locale, workouts)),
                    List.of(text.streakAction(locale))));
        }

        if (heartRate != null && heartRate >= 100.0) {
            rules.add(new RuleInsight(
                    "rule-%s-heart-rate-high-%s".formatted(day, locale),
                    "health",
                    "high",
                    text.heartRateTitle(locale),
                    text.heartRateSummary(locale, heartRate),
                    List.of(text.heartRateEvidence(locale, heartRate)),
                    List.of(
                            text.heartRateActionOne(locale),
                            text.heartRateActionTwo(locale))));
        }

        if (lastActivity != null) {
            long idleHours = Math.max(0, Duration.between(lastActivity, OffsetDateTime.now()).toHours());
            if (idleHours >= 72) {
                rules.add(new RuleInsight(
                        "rule-%s-come-back-%s".formatted(day, locale),
                        "consistency",
                        "normal",
                        text.comeBackTitle(locale),
                        text.comeBackSummary(locale, idleHours),
                        List.of(text.lastActivityEvidence(locale, lastActivity.toString())),
                        List.of(text.comeBackAction(locale))));
            }
        }

        return rules;
    }

    /** Rule ids end with the locale; the notification id must not. */
    private static String baseId(String id, String locale) {
        String suffix = "-" + locale;
        return id.endsWith(suffix) ? id.substring(0, id.length() - suffix.length()) : id;
    }
}
