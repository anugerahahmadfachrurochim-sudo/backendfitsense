package com.anugerahahmadfachrurochim.backendfitsense.models;

import java.util.List;

public final class SleepModels {

    private SleepModels() {}

    public record SleepSession(
            String id,
            String bedtime,
            String wakeTime,
            int durationMinutes,
            int qualityScore,
            int smartWakeWindowMinutes,
            int awakenings,
            Integer deepMinutes,
            Integer remMinutes,
            Integer lightMinutes,
            String note,
            String source,
            String createdAt) {}

    public record SleepSessionInput(
            String bedtime,
            String wakeTime,
            Integer durationMinutes,
            Integer qualityScore,
            Integer smartWakeWindowMinutes,
            Integer awakenings,
            Integer deepMinutes,
            Integer remMinutes,
            Integer lightMinutes,
            String note,
            String source) {}

    public record SleepSummary(
            int days,
            int sessionsCount,
            int averageDurationMinutes,
            int averageQualityScore,
            int consistencyScore,
            int recommendedSmartWakeWindowMinutes,
            SleepSession latest,
            List<SleepSession> sessions) {}
}
