package com.anugerahahmadfachrurochim.backendfitsense.models;

import java.util.List;

public final class MindfulnessModels {

    private MindfulnessModels() {}

    public record MindfulnessSession(
            String id,
            String kind,
            String title,
            int durationSeconds,
            int cycles,
            Integer stressBefore,
            Integer stressAfter,
            String mood,
            String note,
            String source,
            String startedAt,
            String createdAt) {}

    public record MindfulnessSessionInput(
            String kind,
            String title,
            Integer durationSeconds,
            Integer cycles,
            Integer stressBefore,
            Integer stressAfter,
            String mood,
            String note,
            String source,
            String startedAt) {}

    public record MindfulnessSummary(
            int days,
            int sessionsCount,
            int todayMinutes,
            int totalMinutes,
            int streakDays,
            Double averageStressReduction,
            List<MindfulnessSession> sessions) {}
}
