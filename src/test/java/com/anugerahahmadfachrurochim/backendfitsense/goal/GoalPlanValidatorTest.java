package com.anugerahahmadfachrurochim.backendfitsense.goal;

import static org.junit.jupiter.api.Assertions.assertNull;
import static org.junit.jupiter.api.Assertions.assertNotNull;
import static org.junit.jupiter.api.Assertions.assertEquals;

import com.anugerahahmadfachrurochim.backendfitsense.models.FieldError;
import com.anugerahahmadfachrurochim.backendfitsense.services.GoalPlanValidator;
import org.junit.jupiter.api.Test;

class GoalPlanValidatorTest {

    private final GoalPlanValidator validator = new GoalPlanValidator();

    @Test
    void acceptsDynamicGoalSlugsButRejectsInvalidFormat() {
        assertNull(validator.goal("gain_weight"));
        assertNull(validator.goal("gain_muscle"));
        assertNull(validator.goal("lose_weight"));
        assertNull(validator.goal("running"));
        assertNull(validator.goal("badminton-endurance"));

        assertNotNull(validator.goal(""));
        assertNotNull(validator.goal("UPPERCASE"));
        assertNotNull(validator.goal("bad goal"));
        assertNotNull(validator.goal("x".repeat(65)));
    }

    @Test
    void rejectsBlankOrOversizedStepIds() {
        assertNotNull(validator.step(""));
        assertNotNull(validator.step("x".repeat(121)));
        assertNull(validator.step("gain_muscle-baseline"));
    }
}
