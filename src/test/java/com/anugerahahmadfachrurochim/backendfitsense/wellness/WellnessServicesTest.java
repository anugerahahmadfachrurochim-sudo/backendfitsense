package com.anugerahahmadfachrurochim.backendfitsense.wellness;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertNotEquals;
import static org.junit.jupiter.api.Assertions.assertThrows;
import static org.junit.jupiter.api.Assertions.assertTrue;

import com.anugerahahmadfachrurochim.backendfitsense.http.ApiException;
import com.anugerahahmadfachrurochim.backendfitsense.localization.Messages;
import com.anugerahahmadfachrurochim.backendfitsense.models.Activity;
import com.anugerahahmadfachrurochim.backendfitsense.models.HydrationModels.HydrationInput;
import com.anugerahahmadfachrurochim.backendfitsense.models.MindfulnessModels.MindfulnessSessionInput;
import com.anugerahahmadfachrurochim.backendfitsense.models.SleepModels.SleepSession;
import com.anugerahahmadfachrurochim.backendfitsense.services.ActivityService;
import com.anugerahahmadfachrurochim.backendfitsense.services.HydrationService;
import com.anugerahahmadfachrurochim.backendfitsense.services.InsightsText;
import com.anugerahahmadfachrurochim.backendfitsense.services.MindfulnessService;
import com.anugerahahmadfachrurochim.backendfitsense.services.SleepService;
import com.anugerahahmadfachrurochim.backendfitsense.services.WorkoutDefaults;
import java.time.LocalDate;
import java.util.List;
import java.util.Set;
import org.junit.jupiter.api.Test;
import org.springframework.context.support.ResourceBundleMessageSource;

class WellnessServicesTest {

    private static Messages testMessages() {
        ResourceBundleMessageSource source = new ResourceBundleMessageSource();
        source.setBasename("messages");
        source.setDefaultEncoding("UTF-8");
        source.setFallbackToSystemLocale(false);
        return new Messages(source);
    }

    @Test
    void sleepQualityAndConsistencyScoresWorkTransparently() {
        assertEquals(100, SleepService.computeQualityScore(480, 0));
        assertTrue(SleepService.computeQualityScore(300, 2) < 60);
        assertEquals(100, SleepService.computeConsistencyScore(List.of(
                new SleepSession("1", "a", "b", 480, 95, 30, 0, null, null, null, null, "manual", "c"),
                new SleepSession("2", "a", "b", 480, 95, 30, 0, null, null, null, null, "manual", "c"))));
        assertTrue(SleepService.computeConsistencyScore(List.of(
                new SleepSession("1", "a", "b", 300, 70, 30, 0, null, null, null, null, "manual", "c"),
                new SleepSession("2", "a", "b", 540, 95, 30, 0, null, null, null, null, "manual", "c"))) < 20);
    }

    @Test
    void mindfulnessStreakAndValidationWorkInBothLocales() {
        LocalDate today = LocalDate.of(2026, 12, 30);
        assertEquals(3, MindfulnessService.computeStreak(
                Set.of(today, today.minusDays(1), today.minusDays(2)), today));
        assertEquals(2, MindfulnessService.computeStreak(
                Set.of(today.minusDays(1), today.minusDays(2)), today));

        MindfulnessService service = new MindfulnessService(null, testMessages());
        ApiException idErr = assertThrows(
                ApiException.class,
                () -> service.create(
                        "u1",
                        new MindfulnessSessionInput("breathing_box", "Test", 5, 1, null, null, null, null, "manual", null),
                        "id"));
        ApiException enErr = assertThrows(
                ApiException.class,
                () -> service.create(
                        "u1",
                        new MindfulnessSessionInput("breathing_box", "Test", 5, 1, null, null, null, null, "manual", null),
                        "en"));
        assertTrue(idErr.getMessage().contains("10 dan 7200 detik"));
        assertTrue(enErr.getMessage().contains("10 and 7200 seconds"));
    }

    @Test
    void hydrationValidatesRangeInBothLocales() {
        HydrationService service = new HydrationService(null, testMessages());
        ApiException idErr = assertThrows(
                ApiException.class, () -> service.add("u1", new HydrationInput(0, null, "manual"), "id"));
        ApiException enErr = assertThrows(
                ApiException.class, () -> service.add("u1", new HydrationInput(9000, null, "manual"), "en"));
        assertTrue(idErr.getMessage().contains("10 dan 5000 mL"));
        assertTrue(enErr.getMessage().contains("10 and 5000 mL"));
    }

    @Test
    void insightsAndWorkoutDefaultsUseMessagesInBothLocales() {
        Messages messages = testMessages();
        InsightsText insights = new InsightsText(messages);
        WorkoutDefaults defaults = new WorkoutDefaults(messages);

        assertNotEquals(insights.moveMoreTitle("id"), insights.moveMoreTitle("en"));
        assertTrue(insights.moveMoreSummary("id", 90).contains("90 menit"));
        assertTrue(insights.moveMoreSummary("en", 90).contains("90 minutes"));
        assertNotEquals(
                defaults.plans("id").getFirst().title(),
                defaults.plans("en").getFirst().title());
        assertNotEquals(
                messages.get("sleep_analysis_fallback", "id", 420, 88, 90),
                messages.get("sleep_analysis_fallback", "en", 420, 88, 90));
    }

    @Test
    void activityGpxExportEscapesXmlProperly() {
        Activity activity = new Activity(
                "act-1",
                "running",
                "Morning Run & Sprint <Fast>",
                "2026-12-30T06:00:00Z",
                32,
                320.0,
                152,
                "wearable");
        String gpx = ActivityService.buildGpx(activity);
        assertTrue(gpx.contains("<gpx version=\"1.1\""));
        assertTrue(gpx.contains("Morning Run &amp; Sprint &lt;Fast&gt;"));
        assertTrue(gpx.contains("<type>running</type>"));
    }
}
