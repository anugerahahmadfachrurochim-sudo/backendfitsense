package com.anugerahahmadfachrurochim.backendfitsense.services;

import java.util.ArrayList;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Set;

/**
 * Mutable accumulator while grouping selected symptoms by body system.
 */
final class MutableSystem {

    private final Set<String> organs = new LinkedHashSet<>();
    private final List<String> symptoms = new ArrayList<>();

    void add(String organ, String symptom) {
        organs.add(organ);
        symptoms.add(symptom);
    }

    Set<String> organs() {
        return organs;
    }

    List<String> symptoms() {
        return symptoms;
    }
}

