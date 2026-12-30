package com.anugerahahmadfachrurochim.backendfitsense.services;

import com.anugerahahmadfachrurochim.backendfitsense.http.ApiException;
import com.anugerahahmadfachrurochim.backendfitsense.localization.Messages;
import com.anugerahahmadfachrurochim.backendfitsense.models.HydrationModels.HydrationEntry;
import com.anugerahahmadfachrurochim.backendfitsense.models.HydrationModels.HydrationInput;
import com.anugerahahmadfachrurochim.backendfitsense.models.HydrationModels.HydrationSummary;
import com.anugerahahmadfachrurochim.backendfitsense.repositories.HydrationRepository;
import java.time.LocalDate;
import java.time.OffsetDateTime;
import java.util.Locale;
import java.util.Set;
import java.util.UUID;
import org.springframework.stereotype.Service;

@Service
public class HydrationService {

    private static final Set<String> ALLOWED_SOURCES = Set.of(
            "manual", "wearable", "health_connect", "apple_health", "myfitnesspal");

    private final HydrationRepository repository;
    private final Messages messages;

    public HydrationService(HydrationRepository repository, Messages messages) {
        this.repository = repository;
        this.messages = messages;
    }

    public HydrationSummary summary(String uid, String date) {
        String day = date == null || date.isBlank() ? LocalDate.now().toString() : date.trim();
        return repository.summary(uid, day);
    }

    public HydrationEntry add(String uid, HydrationInput input, String locale) {
        if (input == null || input.amountMl() == null) {
            throw ApiException.validation("amountMl", messages.get("validation_water_required", locale));
        }
        int amountMl = input.amountMl();
        if (amountMl < 10 || amountMl > 5000) {
            throw ApiException.validation("amountMl", messages.get("validation_water_range", locale));
        }
        OffsetDateTime consumedAt = parseNullable(input.consumedAt());
        if (consumedAt == null) consumedAt = OffsetDateTime.now();
        String source = normalizeSource(input.source());
        return repository
                .insert(uid, UUID.randomUUID().toString(), amountMl, consumedAt, source)
                .orElseThrow(() -> new IllegalStateException("hydration insert returned no row"));
    }

    public HydrationEntry delete(String uid, String id, String locale) {
        return repository
                .delete(uid, id)
                .orElseThrow(() -> ApiException.notFound(messages.get("not_found_hydration", locale)));
    }

    private static String normalizeSource(String source) {
        if (source == null || source.isBlank()) return "manual";
        String candidate = source.trim().toLowerCase(Locale.ROOT);
        return ALLOWED_SOURCES.contains(candidate) ? candidate : "manual";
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
