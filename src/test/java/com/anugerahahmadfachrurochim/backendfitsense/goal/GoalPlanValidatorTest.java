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
    void acceptsOnlyTheThreeSupportedGoals() {
        assertNull(validator.goal("gain_weight"));
        assertNull(validator.goal("gain_muscle"));
        assertNull(validator.goal("lose_weight"));

        FieldError invalid = validator.goal("unknown");
        assertNotNull(invalid);
        assertEquals("goal", invalid.field());
    }

    @Test
    void rejectsBlankOrOversizedStepIds() {
        assertNotNull(validator.step(""));
        assertNotNull(validator.step("x".repeat(121)));
        assertNull(validator.step("gain_muscle-baseline"));
    }
}
