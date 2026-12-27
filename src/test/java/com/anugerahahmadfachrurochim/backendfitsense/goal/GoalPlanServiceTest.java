package com.anugerahahmadfachrurochim.backendfitsense.goal;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertTrue;
import static org.mockito.ArgumentMatchers.any;
import static org.mockito.ArgumentMatchers.eq;
import static org.mockito.Mockito.mock;
import static org.mockito.Mockito.when;

import com.anugerahahmadfachrurochim.backendfitsense.localization.Messages;
import com.anugerahahmadfachrurochim.backendfitsense.models.UserBodyProfile;
import com.anugerahahmadfachrurochim.backendfitsense.repositories.GoalPlanRepository;
import com.anugerahahmadfachrurochim.backendfitsense.repositories.UserBodyProfileRepository;
import com.anugerahahmadfachrurochim.backendfitsense.services.GoalPlanService;
import com.anugerahahmadfachrurochim.backendfitsense.services.GoalPlanValidator;
import com.anugerahahmadfachrurochim.backendfitsense.services.MlClient;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.Optional;
import java.util.Set;
import org.junit.jupiter.api.Test;

class GoalPlanServiceTest {

    @Test
    void mergesPersistedStepCompletionWithoutChangingGeneratedStepContent() {
        Map<String, Object> plan = new java.util.HashMap<>(Map.of(
                "steps", List.of(
                        Map.of("id", "gain_muscle-baseline", "title", "Baseline"),
                        Map.of("id", "gain_muscle-protein", "title", "Protein")),
                "progress", Map.of("completionPercent", 0.0)));

        GoalPlanService.mergeProgress(plan, Set.of("gain_muscle-baseline"));

        @SuppressWarnings("unchecked")
        List<Map<String, Object>> steps = (List<Map<String, Object>>) plan.get("steps");
        assertTrue(Boolean.TRUE.equals(steps.getFirst().get("completed")));
        assertFalse(Boolean.TRUE.equals(steps.get(1).get("completed")));
        assertEquals("Baseline", steps.getFirst().get("title"));
        assertEquals(1, ((Map<?, ?>) plan.get("progress")).get("completedSteps"));
    }

    @Test
    void recommendedPlanUsesTheAuthenticatedProfileTarget() {
        GoalPlanRepository repository = mock(GoalPlanRepository.class);
        UserBodyProfileRepository profiles = mock(UserBodyProfileRepository.class);
        MlClient mlClient = mock(MlClient.class);
        Messages messages = mock(Messages.class);
        UserBodyProfile profile = UserBodyProfile.of(
                "male", "1990-01-01", 190.0, 60.0, 70.0, "beginner", "right", "gain_muscle");
        when(profiles.find("uid-1")).thenReturn(Optional.of(profile));
        when(repository.completedSteps("uid-1", "gain_muscle")).thenReturn(Set.of());
        when(mlClient.goalPlan(any(), eq("en"))).thenReturn(new HashMap<>(Map.of(
                "goal", "gain_muscle",
                "steps", List.of(),
                "progress", Map.of())));

        GoalPlanService service = new GoalPlanService(
                repository, profiles, new GoalPlanValidator(), mlClient, messages);

        assertEquals("gain_muscle", service.getRecommended("uid-1", "en").get("goal"));
    }

    @Test
    void progressEndpointShapeIsAvailableFromTheGeneratedPlan() {
        GoalPlanRepository repository = mock(GoalPlanRepository.class);
        UserBodyProfileRepository profiles = mock(UserBodyProfileRepository.class);
        MlClient mlClient = mock(MlClient.class);
        Messages messages = mock(Messages.class);
        when(profiles.find("uid-1")).thenReturn(Optional.empty());
        when(repository.completedSteps("uid-1", "lose_weight")).thenReturn(Set.of());
        when(mlClient.goalPlan(any(), eq("en"))).thenReturn(new HashMap<>(Map.of(
                "goal", "lose_weight",
                "steps", List.of(),
                "progress", Map.of("completedSteps", 0))));

        GoalPlanService service = new GoalPlanService(
                repository, profiles, new GoalPlanValidator(), mlClient, messages);

        assertEquals(0, service.getProgress("uid-1", "lose_weight", "en").get("completedSteps"));
    }
}
