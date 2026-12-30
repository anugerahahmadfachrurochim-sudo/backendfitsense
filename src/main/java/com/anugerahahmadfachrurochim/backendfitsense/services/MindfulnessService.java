package com.anugerahahmadfachrurochim.backendfitsense.services;

import com.anugerahahmadfachrurochim.backendfitsense.http.ApiException;
import com.anugerahahmadfachrurochim.backendfitsense.localization.Messages;
import com.anugerahahmadfachrurochim.backendfitsense.models.MindfulnessModels.MindfulnessSession;
import com.anugerahahmadfachrurochim.backendfitsense.models.MindfulnessModels.MindfulnessSessionInput;
import com.anugerahahmadfachrurochim.backendfitsense.models.MindfulnessModels.MindfulnessSummary;
import com.anugerahahmadfachrurochim.backendfitsense.repositories.MindfulnessRepository;
import java.time.LocalDate;
import java.time.OffsetDateTime;
import java.util.HashSet;
import java.util.List;
import java.util.Locale;
import java.util.Set;
import java.util.UUID;
import org.springframework.stereotype.Service;

@Service
public class MindfulnessService {

    private static final Set<String> ALLOWED_KINDS = Set.of(
            "breathing_box", "breathing_478", "breathing_coherent", "meditation", "relax", "sleep_story");
    private static final Set<String> ALLOWED_SOURCES = Set.of(
            "manual", "wearable", "health_connect", "apple_health", "calm");

    private final MindfulnessRepository repository;
    private final Messages messages;

    public MindfulnessService(MindfulnessRepository repository, Messages messages) {
        this.repository = repository;
        this.messages = messages;
    }

    public MindfulnessSummary summary(String uid, Integer days) {
        int resolvedDays = days == null ? 7 : Math.max(1, Math.min(days, 90));
        OffsetDateTime since = OffsetDateTime.now().minusDays(resolvedDays);
        List<MindfulnessSession> sessions = repository.list(uid, since, 100);
        if (sessions.isEmpty()) {
            return new MindfulnessSummary(resolvedDays, 0, 0, 0, 0, null, List.of());
        }
        LocalDate today = LocalDate.now();
        int todaySeconds = 0;
        int totalSeconds = 0;
        double deltaSum = 0;
        int deltaCount = 0;
        Set<LocalDate> activeDays = new HashSet<>();

        for (MindfulnessSession session : sessions) {
            totalSeconds += session.durationSeconds();
            OffsetDateTime started = parseNullable(session.startedAt());
            if (started != null) {
                LocalDate day = started.toLocalDate();
                activeDays.add(day);
                if (day.equals(today)) todaySeconds += session.durationSeconds();
            }
            if (session.stressBefore() != null && session.stressAfter() != null) {
                deltaSum += (session.stressBefore() - session.stressAfter());
                deltaCount++;
            }
        }

        return new MindfulnessSummary(
                resolvedDays,
                sessions.size(),
                Math.round(todaySeconds / 60f),
                Math.round(totalSeconds / 60f),
                computeStreak(activeDays, today),
                deltaCount == 0 ? null : Math.round((deltaSum / deltaCount) * 10.0) / 10.0,
                sessions);
    }

    public List<MindfulnessSession> list(String uid, Integer limit) {
        int resolvedLimit = limit == null ? 50 : Math.max(1, Math.min(limit, 100));
        return repository.list(uid, null, resolvedLimit);
    }

    public MindfulnessSession create(String uid, MindfulnessSessionInput input, String locale) {
        if (input == null || input.durationSeconds() == null) {
            throw ApiException.validation(
                    "durationSeconds", messages.get("validation_mindfulness_duration_required", locale));
        }
        int durationSeconds = input.durationSeconds();
        if (durationSeconds < 10 || durationSeconds > 7200) {
            throw ApiException.validation(
                    "durationSeconds", messages.get("validation_mindfulness_duration_range", locale));
        }
        if (input.stressBefore() != null && (input.stressBefore() < 1 || input.stressBefore() > 10)) {
            throw ApiException.validation("stressBefore", messages.get("validation_stress_range", locale));
        }
        if (input.stressAfter() != null && (input.stressAfter() < 1 || input.stressAfter() > 10)) {
            throw ApiException.validation("stressAfter", messages.get("validation_stress_range", locale));
        }

        String kind = normalizeKind(input.kind());
        String source = normalizeSource(input.source());
        String title = input.title() == null || input.title().isBlank()
                ? defaultTitle(kind, locale)
                : input.title().trim();
        int cycles = input.cycles() == null ? 0 : Math.max(0, Math.min(input.cycles(), 500));
        OffsetDateTime startedAt = parseNullable(input.startedAt());
        if (startedAt == null) startedAt = OffsetDateTime.now();

        return repository
                .insert(
                        uid,
                        UUID.randomUUID().toString(),
                        kind,
                        title,
                        durationSeconds,
                        cycles,
                        input,
                        source,
                        startedAt)
                .orElseThrow(() -> new IllegalStateException("mindfulness insert returned no row"));
    }

    public MindfulnessSession delete(String uid, String id, String locale) {
        return repository
                .delete(uid, id)
                .orElseThrow(() -> ApiException.notFound(messages.get("not_found_mindfulness", locale)));
    }

    public static int computeStreak(Set<LocalDate> activeDays, LocalDate today) {
        if (activeDays.isEmpty()) return 0;
        LocalDate cursor = activeDays.contains(today) ? today : today.minusDays(1);
        int streak = 0;
        while (activeDays.contains(cursor)) {
            streak++;
            cursor = cursor.minusDays(1);
        }
        return streak;
    }

    private static String normalizeKind(String kind) {
        if (kind == null || kind.isBlank()) return "breathing_box";
        String candidate = kind.trim().toLowerCase(Locale.ROOT);
        return ALLOWED_KINDS.contains(candidate) ? candidate : "breathing_box";
    }

    private static String normalizeSource(String source) {
        if (source == null || source.isBlank()) return "manual";
        String candidate = source.trim().toLowerCase(Locale.ROOT);
        return ALLOWED_SOURCES.contains(candidate) ? candidate : "manual";
    }

    private String defaultTitle(String kind, String locale) {
        return switch (kind) {
            case "breathing_478" -> messages.get("mindfulness_title_478", locale);
            case "breathing_coherent" -> messages.get("mindfulness_title_coherent", locale);
            case "meditation" -> messages.get("mindfulness_title_meditation", locale);
            case "relax" -> messages.get("mindfulness_title_relax", locale);
            case "sleep_story" -> messages.get("mindfulness_title_sleep_story", locale);
            default -> messages.get("mindfulness_title_box", locale);
        };
    }

    private static OffsetDateTime parseNullable(String value) {
        if (value == null || value.isBlank()) return null;
        try {
            return OffsetDateTime.parse(value);
        } catch (Exception ignored) {
            return null;
        }
    }
}
