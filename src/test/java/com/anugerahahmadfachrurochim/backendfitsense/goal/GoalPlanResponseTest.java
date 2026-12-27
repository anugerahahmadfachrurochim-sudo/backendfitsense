package com.anugerahahmadfachrurochim.backendfitsense.goal;

import static org.junit.jupiter.api.Assertions.assertEquals;

import com.anugerahahmadfachrurochim.backendfitsense.models.GoalPlanResponse;
import org.junit.jupiter.api.Test;

class GoalPlanResponseTest {

    @Test
    void exposesTheThreeSupportedGoalsAndTutorialSteps() {
        GoalPlanResponse response = GoalPlanResponse.example("gain_muscle");

        assertEquals("gain_muscle", response.goal());
        assertEquals(1, response.steps().getFirst().order());
        assertEquals("goal-plan-v1", response.modelVersion());
    }
}
