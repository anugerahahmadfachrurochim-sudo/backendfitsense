package com.anugerahahmadfachrurochim.backendfitsense.body;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertNull;

import com.anugerahahmadfachrurochim.backendfitsense.models.UserBodyProfile;
import org.junit.jupiter.api.Test;

class UserBodyProfileTest {

    @Test
    void calculatesBmiFromHeightAndWeight() {
        UserBodyProfile profile = UserBodyProfile.of(
                "female",
                "1995-03-12",
                165.0,
                60.0,
                72.0,
                "moderate",
                "right",
                "improve_endurance");

        assertEquals(22.0, profile.bmi());
        assertEquals("moderate", profile.fitnessLevel());
    }

    @Test
    void bmiIsNullWhenHeightOrWeightIsMissing() {
        assertNull(UserBodyProfile.of(
                "male", null, null, 70.0, 85.0, "beginner", "left", "lose_weight").bmi());
    }
}
