package com.anugerahahmadfachrurochim.backendfitsense.services;

import com.anugerahahmadfachrurochim.backendfitsense.http.ApiException;
import com.anugerahahmadfachrurochim.backendfitsense.localization.Messages;
import com.anugerahahmadfachrurochim.backendfitsense.models.HealthMetricRow;
import com.anugerahahmadfachrurochim.backendfitsense.models.SleepModels.SleepSession;
import com.anugerahahmadfachrurochim.backendfitsense.models.SleepModels.SleepSessionInput;
import com.anugerahahmadfachrurochim.backendfitsense.models.SleepModels.SleepSummary;
import com.anugerahahmadfachrurochim.backendfitsense.repositories.HealthMeasurementRepository;
import com.anugerahahmadfachrurochim.backendfitsense.repositories.SleepRepository;
import java.time.Duration;
import java.time.OffsetDateTime;
import java.util.List;
import java.util.Locale;
import java.util.Set;
import java.util.UUID;
import org.springframework.stereotype.Service;

@Service
public class SleepService {

    private static final Set<String> ALLOWED_SOURCES = Set.of(
            "manual", "wearable", "health_connect", "apple_health", "sleep_cycle", "sensor");

    private final SleepRepository repository;
    private final HealthMeasurementRepository measurementRepository;
    private final Messages messages;

    public SleepService(
            SleepRepository repository,
            HealthMeasurementRepository measurementRepository,
            Messages messages) {
        this.repository = repository;
        this.measurementRepository = measurementRepository;
        this.messages = messages;
    }

    public SleepSummary summary(String uid, Integer days) {
        int resolvedDays = days == null ? 7 : Math.max(1, Math.min(days, 90));
        OffsetDateTime since = OffsetDateTime.now().minusDays(resolvedDays);
        List<SleepSession> sessions = repository.list(uid, since, 90);
        if (sessions.isEmpty()) {
            return new SleepSummary(resolvedDays, 0, 0, 0, 0, 30, null, List.of());
        }
        int avgDuration = (int) Math.round(sessions.stream()
                .mapToInt(SleepSession::durationMinutes)
                .average()
                .orElse(0));
        int avgQuality = (int) Math.round(sessions.stream()
                .mapToInt(SleepSession::qualityScore)
                .average()
                .orElse(0));
        int consistency = computeConsistencyScore(sessions);
        int smartWake = sessions.getFirst().smartWakeWindowMinutes();
        return new SleepSummary(
                resolvedDays,
                sessions.size(),
                avgDuration,
                avgQuality,
                consistency,
                smartWake > 0 ? smartWake : 30,
                sessions.getFirst(),
                sessions);
    }

    public List<SleepSession> list(String uid, Integer limit) {
        int resolvedLimit = limit == null ? 30 : Math.max(1, Math.min(limit, 100));
        return repository.list(uid, null, resolvedLimit);
    }

    public SleepSession create(String uid, SleepSessionInput input, String locale) {
        if (input == null) {
            throw ApiException.validation("sleep", messages.get("validation_sleep_required", locale));
        }
        OffsetDateTime wakeTime = parseOrDefault(input.wakeTime(), OffsetDateTime.now());
        OffsetDateTime bedtime = parseNullable(input.bedtime());
        int durationMinutes;
        if (input.durationMinutes() != null && input.durationMinutes() > 0) {
            durationMinutes = input.durationMinutes();
            if (bedtime == null) {
                bedtime = wakeTime.minusMinutes(durationMinutes);
            }
        } else if (bedtime != null) {
            long mins = Duration.between(bedtime, wakeTime).toMinutes();
            if (mins <= 0 || mins > 1440) {
                throw ApiException.validation(
                        "durationMinutes", messages.get("validation_sleep_duration_range", locale));
            }
            durationMinutes = (int) mins;
        } else {
            throw ApiException.validation(
                    "durationMinutes", messages.get("validation_sleep_provide_times", locale));
        }

        if (durationMinutes < 1 || durationMinutes > 1440) {
            throw ApiException.validation(
                    "durationMinutes", messages.get("validation_sleep_duration_range", locale));
        }

        int awakenings = input.awakenings() == null ? 0 : Math.max(0, Math.min(input.awakenings(), 100));
        int smartWake = input.smartWakeWindowMinutes() == null
                ? 30
                : Math.max(0, Math.min(input.smartWakeWindowMinutes(), 90));
        int quality = input.qualityScore() != null
                ? Math.max(0, Math.min(input.qualityScore(), 100))
                : computeQualityScore(durationMinutes, awakenings);
        String source = normalizeSource(input.source());

        SleepSession saved = repository
                .insert(
                        uid,
                        UUID.randomUUID().toString(),
                        bedtime,
                        wakeTime,
                        durationMinutes,
                        quality,
                        smartWake,
                        awakenings,
                        input,
                        source)
                .orElseThrow(() -> new IllegalStateException("sleep insert returned no row"));

        // Mirror sleep duration into health_measurements so Health Summary and ML stay unified.
        measurementRepository.insert(
                UUID.randomUUID().toString(),
                uid,
                new HealthMetricRow("sleep_minutes", durationMinutes, "min"),
                source,
                wakeTime);
        return saved;
    }

    public SleepSession delete(String uid, String id, String locale) {
        return repository
                .delete(uid, id)
                .orElseThrow(() -> ApiException.notFound(messages.get("not_found_sleep", locale)));
    }

    /** Transparent educational sleep score (0–100) from duration and awakenings. */
    public static int computeQualityScore(int durationMinutes, int awakenings) {
        double durationScore;
        if (durationMinutes >= 420 && durationMinutes <= 540) {
            durationScore = 100.0;
        } else if (durationMinutes < 420) {
            durationScore = Math.max(20.0, (durationMinutes / 420.0) * 100.0);
        } else {
            double excess = durationMinutes - 540.0;
            durationScore = Math.max(60.0, 100.0 - (excess / 180.0) * 35.0);
        }
        double penalty = Math.min(35.0, Math.max(0, awakenings) * 7.0);
        return (int) Math.round(Math.max(0.0, Math.min(100.0, durationScore - penalty)));
    }

    public static int computeConsistencyScore(List<SleepSession> sessions) {
        if (sessions.size() <= 1) return sessions.isEmpty() ? 0 : 100;
        double mean = sessions.stream().mapToInt(SleepSession::durationMinutes).average().orElse(0);
        double variance = sessions.stream()
                .mapToDouble(s -> Math.pow(s.durationMinutes() - mean, 2))
                .average()
                .orElse(0);
        double stdDev = Math.sqrt(variance);
        return (int) Math.round(Math.max(0.0, Math.min(100.0, 100.0 - (stdDev / 120.0) * 100.0)));
    }

    private static String normalizeSource(String source) {
        if (source == null || source.isBlank()) return "manual";
        String candidate = source.trim().toLowerCase(Locale.ROOT);
        return ALLOWED_SOURCES.contains(candidate) ? candidate : "manual";
    }

    private static OffsetDateTime parseOrDefault(String value, OffsetDateTime fallback) {
        OffsetDateTime parsed = parseNullable(value);
        return parsed == null ? fallback : parsed;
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
