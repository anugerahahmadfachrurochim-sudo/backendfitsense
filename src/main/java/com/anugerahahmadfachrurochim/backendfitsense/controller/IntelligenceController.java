package com.anugerahahmadfachrurochim.backendfitsense.controller;

import com.anugerahahmadfachrurochim.backendfitsense.models.IntelligenceAnalyzeRequest;
import com.anugerahahmadfachrurochim.backendfitsense.services.MlClient;

import java.util.Map;

import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

/**
 * Bridges the mobile intelligence client to the Python ML service.
 */
@RestController
@RequestMapping("/api/intelligence")
public class IntelligenceController {

    private final MlClient mlClient;

    public IntelligenceController(MlClient mlClient) {
        this.mlClient = mlClient;
    }

    @PostMapping("/analyze")
    public Map<String, Object> analyze(@RequestBody IntelligenceAnalyzeRequest request) {
        String locale = request.locale() == null ? "en" : request.locale();
        return mlClient.analyze(request.observation(), locale);
    }
}
