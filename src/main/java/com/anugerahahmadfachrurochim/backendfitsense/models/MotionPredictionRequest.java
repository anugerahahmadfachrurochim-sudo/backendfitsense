package com.anugerahahmadfachrurochim.backendfitsense.models;

import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

/**
 * Mobile motion-window payload. The backend translates camelCase fields to the
 * snake_case ML contract.
 */
public record MotionPredictionRequest(String windowId, List<Map<String, Object>> samples) {

    public List<Map<String, Object>> toMlSample(List<Map<String, Object>> input) {
        List<Map<String, Object>> output = new ArrayList<>();
        for (Map<String, Object> sample : input) {
            Map<String, Object> translated = new LinkedHashMap<>();
            copy(sample, translated, "accelerometerX", "accelerometer_x");
            copy(sample, translated, "accelerometerY", "accelerometer_y");
            copy(sample, translated, "accelerometerZ", "accelerometer_z");
            copy(sample, translated, "gyroscopeX", "gyroscope_x");
            copy(sample, translated, "gyroscopeY", "gyroscope_y");
            copy(sample, translated, "gyroscopeZ", "gyroscope_z");
            output.add(translated);
        }
        return output;
    }

    private static void copy(
            Map<String, Object> source,
            Map<String, Object> target,
            String mobileKey,
            String mlKey) {
        if (source.containsKey(mobileKey)) {
            target.put(mlKey, source.get(mobileKey));
        }
    }
}
