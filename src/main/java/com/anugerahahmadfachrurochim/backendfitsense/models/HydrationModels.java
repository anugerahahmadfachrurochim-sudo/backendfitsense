package com.anugerahahmadfachrurochim.backendfitsense.models;

import java.util.List;

public final class HydrationModels {

    private HydrationModels() {}

    public record HydrationEntry(
            String id,
            int amountMl,
            String consumedAt,
            String source) {}

    public record HydrationInput(
            Integer amountMl,
            String consumedAt,
            String source) {}

    public record HydrationSummary(
            String date,
            int totalMl,
            List<HydrationEntry> entries) {}
}
