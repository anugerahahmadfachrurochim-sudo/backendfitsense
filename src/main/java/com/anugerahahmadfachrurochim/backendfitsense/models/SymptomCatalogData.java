package com.anugerahahmadfachrurochim.backendfitsense.models;

import java.util.List;

/**
 * The JSON resource exported from the Laravel-Rust symptom catalog.
 */
public record SymptomCatalogData(
        List<Symptom> symptoms,
        List<Condition> conditions,
        SymptomLabels labels) {
}
