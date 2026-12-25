package com.anugerahahmadfachrurochim.backendfitsense.motion;

import static org.junit.jupiter.api.Assertions.assertEquals;

import com.anugerahahmadfachrurochim.backendfitsense.models.MotionPredictionRequest;
import java.util.List;
import java.util.Map;
import org.junit.jupiter.api.Test;

class MotionPredictionRequestTest {

    @Test
    void mapsMobileMotionPayloadToMlContract() {
        MotionPredictionRequest request = new MotionPredictionRequest(
                "window-1",
                List.of(Map.of("accelerometerX", 1.0, "gyroscopeZ", 0.2)));

        assertEquals("window-1", request.windowId());
        assertEquals(1.0, request.toMlSample(List.of(
                Map.of("accelerometerX", 1.0, "gyroscopeZ", 0.2))).get(0).get("accelerometer_x"));
        assertEquals(0.2, request.toMlSample(List.of(
                Map.of("accelerometerX", 1.0, "gyroscopeZ", 0.2))).get(0).get("gyroscope_z"));
    }
}
