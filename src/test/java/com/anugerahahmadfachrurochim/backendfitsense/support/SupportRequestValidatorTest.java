package com.anugerahahmadfachrurochim.backendfitsense.support;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertNull;

import com.anugerahahmadfachrurochim.backendfitsense.models.SupportRequestInput;
import com.anugerahahmadfachrurochim.backendfitsense.services.SupportRequestValidator;
import org.junit.jupiter.api.Test;

class SupportRequestValidatorTest {

    private final SupportRequestValidator validator = new SupportRequestValidator();

    @Test
    void acceptsACompleteSupportMessage() {
        assertNull(
                validator.validate(new SupportRequestInput(
                        "technical",
                        "App closes on start",
                        "It closes right after the splash screen.",
                        "android",
                        "1.0.0")));
    }

    @Test
    void requiresSubjectAndMessage() {
        assertEquals(
                "validation_support_subject_required",
                validator
                        .validate(new SupportRequestInput(
                                "general", "  ", "A long enough message.", "", ""))
                        .key());
        assertEquals(
                "validation_support_message_required",
                validator
                        .validate(new SupportRequestInput(
                                "general", "Subject", " ", "", ""))
                        .key());
    }

    @Test
    void enforcesLengthsAndKnownCategory() {
        assertEquals(
                "validation_support_subject_length",
                validator
                        .validate(new SupportRequestInput(
                                "general",
                                "x".repeat(121),
                                "A long enough message.",
                                "",
                                ""))
                        .key());
        assertEquals(
                "validation_support_message_length",
                validator
                        .validate(new SupportRequestInput(
                                "general", "Subject", "short", "", ""))
                        .key());
        assertEquals(
                "validation_support_category",
                validator
                        .validate(new SupportRequestInput(
                                "billing",
                                "Subject",
                                "A long enough message.",
                                "",
                                ""))
                        .key());
    }
}
