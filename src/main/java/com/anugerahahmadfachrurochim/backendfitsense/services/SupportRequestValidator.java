package com.anugerahahmadfachrurochim.backendfitsense.services;

import com.anugerahahmadfachrurochim.backendfitsense.models.FieldError;
import com.anugerahahmadfachrurochim.backendfitsense.models.SupportRequestInput;
import java.util.Set;
import org.springframework.stereotype.Component;

/** Validates a support message before it is stored. */
@Component
public class SupportRequestValidator {

    public static final Set<String> CATEGORIES = Set.of("general", "technical", "data", "account");
    public static final int SUBJECT_MAX = 120;
    public static final int MESSAGE_MIN = 10;
    public static final int MESSAGE_MAX = 2000;

    public FieldError validate(SupportRequestInput input) {
        String subject = input.subject() == null ? "" : input.subject().trim();
        String message = input.message() == null ? "" : input.message().trim();
        String category = input.category() == null ? "" : input.category().trim();
        if (subject.isEmpty()) {
            return new FieldError("subject", "validation_support_subject_required");
        }
        if (subject.length() > SUBJECT_MAX) {
            return new FieldError("subject", "validation_support_subject_length");
        }
        if (message.isEmpty()) {
            return new FieldError("message", "validation_support_message_required");
        }
        if (message.length() < MESSAGE_MIN || message.length() > MESSAGE_MAX) {
            return new FieldError("message", "validation_support_message_length");
        }
        if (!category.isEmpty() && !CATEGORIES.contains(category)) {
            return new FieldError("category", "validation_support_category");
        }
        return null;
    }
}
