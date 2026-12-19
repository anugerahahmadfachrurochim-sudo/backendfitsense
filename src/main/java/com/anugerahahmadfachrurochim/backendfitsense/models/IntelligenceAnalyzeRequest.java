package com.anugerahahmadfachrurochim.backendfitsense.models;

import java.util.Map;

/**
 * Request body for POST /api/intelligence/analyze.
 */
public record IntelligenceAnalyzeRequest(Map<String, Object> observation, String locale) {
}
