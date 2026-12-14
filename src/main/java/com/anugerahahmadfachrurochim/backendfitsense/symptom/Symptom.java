package com.anugerahahmadfachrurochim.backendfitsense.symptom;

/** One catalog symptom. Labels are Indonesian by default. */
public record Symptom(
        String id, String label, String system, String organ, boolean redFlag) {}
