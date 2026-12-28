package com.anugerahahmadfachrurochim.backendfitsense.controller;

import com.anugerahahmadfachrurochim.backendfitsense.http.AuthContextResolver;
import com.anugerahahmadfachrurochim.backendfitsense.models.MotionPredictionRequest;
import com.anugerahahmadfachrurochim.backendfitsense.services.MlClient;
import com.anugerahahmadfachrurochim.backendfitsense.repositories.ActivityPredictionRepository;
import com.anugerahahmadfachrurochim.backendfitsense.utils.LocaleSupport;
import jakarta.servlet.http.HttpServletRequest;
import java.util.LinkedHashMap;
import java.util.Map;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/api/activity")
public class MotionPredictionController {

    private final MlClient mlClient;
    private final AuthContextResolver auth;
    private final ActivityPredictionRepository predictions;

    public MotionPredictionController(
            MlClient mlClient,
            AuthContextResolver auth,
            ActivityPredictionRepository predictions) {
        this.mlClient = mlClient;
        this.auth = auth;
        this.predictions = predictions;
    }

    @PostMapping("/fallback-prediction")
    public Map<String, Object> fallback(
            HttpServletRequest httpRequest,
            @RequestBody MotionPredictionRequest request) {
        Map<String, Object> payload = new LinkedHashMap<>();
        payload.put("window_id", request.windowId());
        payload.put("locale", LocaleSupport.code(httpRequest));
        payload.put("samples", request.toMlSample(request.samples()));
        Map<String, Object> result = new LinkedHashMap<>(mlClient.predictMotion(payload));
        result.putIfAbsent("windowId", request.windowId());
        predictions.upsert(auth.resolve(httpRequest).uid(), result);
        return result;
    }
}
