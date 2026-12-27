package com.anugerahahmadfachrurochim.backendfitsense.services;

import com.anugerahahmadfachrurochim.backendfitsense.models.FieldError;
import java.util.regex.Pattern;
import org.springframework.stereotype.Component;

@Component
public class GoalPlanValidator {

    private static final Pattern GOAL_PATTERN = Pattern.compile("^[a-z0-9_\\-]{2,64}$");

    public FieldError goal(String goal) {
        return goal != null && GOAL_PATTERN.matcher(goal).matches()
                ? null
                : new FieldError("goal", "validation_goal_invalid");
    }

    public FieldError step(String stepId) {
        return stepId != null && !stepId.isBlank() && stepId.length() <= 120
                ? null
                : new FieldError("stepId", "validation_goal_step_invalid");
    }
}
