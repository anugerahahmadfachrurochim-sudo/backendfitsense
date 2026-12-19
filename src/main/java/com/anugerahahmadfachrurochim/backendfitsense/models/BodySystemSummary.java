package com.anugerahahmadfachrurochim.backendfitsense.models;

import java.util.List;

/**
 * Symptoms grouped by body system.
 */
public record BodySystemSummary(String system, List<String> organs, List<String> symptoms) {
}
