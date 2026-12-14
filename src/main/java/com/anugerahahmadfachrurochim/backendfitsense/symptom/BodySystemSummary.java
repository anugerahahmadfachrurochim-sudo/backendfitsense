package com.anugerahahmadfachrurochim.backendfitsense.symptom;

import java.util.List;

/** Symptoms grouped by body system. */
public record BodySystemSummary(String system, List<String> organs, List<String> symptoms) {}
