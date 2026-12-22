package com.anugerahahmadfachrurochim.backendfitsense.body;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertNull;

import com.anugerahahmadfachrurochim.backendfitsense.models.BodyProfile;
import org.junit.jupiter.api.Test;

class BodyProfileTest {

    @Test
    void bmiAndIdealRangeUseHeightAndWeight() {
        BodyProfile profile = BodyProfile.of(170.0, 65.0, 30, "male", "moderate");

        assertEquals(22.5, profile.bmi());
        assertEquals("ideal", profile.bmiCategory());
        assertEquals(53.5, profile.idealMinKg());
        assertEquals(72.0, profile.idealMaxKg());
        assertEquals(1568, profile.bmr());
        assertEquals(187, profile.maxHeartRate()); // 208 - 0.7 * 30
        assertEquals(2275, profile.waterTargetMl()); // 65 * 35
    }

    @Test
    void goalFollowsBmi() {
        assertEquals("gain_weight", BodyProfile.goal(17.0));
        assertEquals("build_muscle", BodyProfile.goal(22.0));
        assertEquals("lose_weight", BodyProfile.goal(27.5));
        assertNull(BodyProfile.goal(null));

        assertEquals("underweight", BodyProfile.bmiCategory(17.0));
        assertEquals("ideal", BodyProfile.bmiCategory(22.0));
        assertEquals("overweight", BodyProfile.bmiCategory(27.5));
        assertEquals("obese", BodyProfile.bmiCategory(31.0));
        assertNull(BodyProfile.bmiCategory(null));
    }

    @Test
    void calorieTargetsFollowTheGoal() {
        // BMR = 10*65 + 6.25*170 - 5*30 + 5 = 1567.5; x1.55 activity = 2430.
        BodyProfile profile = BodyProfile.of(170.0, 65.0, 30, "male", "moderate");

        assertEquals(2430, profile.maintenanceCalories());
        assertEquals(2630, profile.recommendedCalories()); // build_muscle +200
        assertEquals(117, profile.proteinTargetG()); // 65 * 1.8
    }

    @Test
    void missingProfileValuesStayNull() {
        BodyProfile profile = BodyProfile.of(null, null, null, null, null);

        assertNull(profile.bmi());
        assertNull(profile.maintenanceCalories());
        assertNull(profile.recommendedCalories());
        assertNull(profile.proteinTargetG());
    }

    @Test
    void ageAndSexHelpersAcceptRealProfileValues() {
        assertEquals("male", BodyProfile.sexOf(" Male "));
        assertNull(BodyProfile.sexOf("martian"));
        assertNull(BodyProfile.ageOf(null));
        assertNull(BodyProfile.ageOf("not-a-date"));
    }
}
