package com.anugerahahmadfachrurochim.backendfitsense.profile;

import com.anugerahahmadfachrurochim.backendfitsense.models.User;
import com.anugerahahmadfachrurochim.backendfitsense.models.UserInput;

import static org.junit.jupiter.api.Assertions.assertEquals;

import org.junit.jupiter.api.Test;

class UserTest {

    @Test
    void completionCountsTheEightCanonicalChecks() {
        UserInput complete = new UserInput(
                "ayu@example.com", "Ayu", null, "Pratama", "ayu", null, null, "female", 165.0,
                58.0, "active", "maintain", "id", "metric", null, null);
        assertEquals(100, User.completionPercent(complete));

        UserInput partial = new UserInput(
                "ayu@example.com", "Ayu", null, "", null, null, null, null, null, null, null, null,
                null, null, null, null);
        assertEquals(13, User.completionPercent(partial));
    }

    @Test
    void fullNameSkipsEmptyParts() {
        assertEquals("Ayu Pratama", User.buildFullName("Ayu", null, "Pratama"));
        assertEquals("Ayu Sari Pratama", User.buildFullName("Ayu", "Sari", "Pratama"));
    }
}
