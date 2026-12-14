package com.anugerahahmadfachrurochim.backendfitsense.intelligence;

import java.util.Map;

/** Request body for POST /api/v1/intelligence/analyze. */
public record IntelligenceAnalyzeRequest(Map<String, Object> observation, String locale) {}
