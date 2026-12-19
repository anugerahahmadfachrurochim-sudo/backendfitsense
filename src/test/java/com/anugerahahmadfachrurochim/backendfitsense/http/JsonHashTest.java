package com.anugerahahmadfachrurochim.backendfitsense.http;

import com.anugerahahmadfachrurochim.backendfitsense.utils.JsonHash;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertNotEquals;

import java.util.LinkedHashMap;
import java.util.Map;

import org.junit.jupiter.api.Test;
import tools.jackson.databind.ObjectMapper;

class JsonHashTest {

    private final ObjectMapper mapper = new ObjectMapper();

    @Test
    void objectKeyOrderDoesNotChangeTheHash() {
        Map<String, Object> first = new LinkedHashMap<>();
        first.put("firstName", "Ayu");
        first.put("heightCm", 165);
        Map<String, Object> second = new LinkedHashMap<>();
        second.put("heightCm", 165);
        second.put("firstName", "Ayu");

        assertEquals(
                JsonHash.of(mapper, first),
                JsonHash.of(mapper, second));
    }

    @Test
    void differentPayloadsHashDifferently() {
        assertNotEquals(
                JsonHash.of(mapper, Map.of("weightKg", 58)),
                JsonHash.of(mapper, Map.of("weightKg", 59)));
    }
}
