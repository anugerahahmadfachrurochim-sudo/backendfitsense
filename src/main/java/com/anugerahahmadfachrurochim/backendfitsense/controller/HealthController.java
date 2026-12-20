package com.anugerahahmadfachrurochim.backendfitsense.controller;

import com.anugerahahmadfachrurochim.backendfitsense.models.HealthSummary;
import com.anugerahahmadfachrurochim.backendfitsense.models.MeasurementInput;
import com.anugerahahmadfachrurochim.backendfitsense.models.MeasurementsResponse;
import com.anugerahahmadfachrurochim.backendfitsense.services.HealthService;
import com.anugerahahmadfachrurochim.backendfitsense.services.MlClient;
import com.anugerahahmadfachrurochim.backendfitsense.services.ObservationAssembler;
import com.anugerahahmadfachrurochim.backendfitsense.utils.LocaleSupport;
import com.anugerahahmadfachrurochim.backendfitsense.http.AuthContextResolver;
import jakarta.servlet.http.HttpServletRequest;

import java.util.LinkedHashMap;
import java.util.Map;

import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestHeader;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/api/health")
public class HealthController {

    private final HealthService service;
    private final AuthContextResolver auth;
    private final MlClient mlClient;
    private final ObservationAssembler observations;

    public HealthController(
            HealthService service,
            AuthContextResolver auth,
            MlClient mlClient,
            ObservationAssembler observations) {
        this.service = service;
        this.auth = auth;
        this.mlClient = mlClient;
        this.observations = observations;
    }

    @GetMapping("/summary")
    public HealthSummary summary(HttpServletRequest request) {
        return service.summary(
                auth.resolve(request).uid(), LocaleSupport.code(request));
    }

    @GetMapping("/measurements")
    public MeasurementsResponse measurements(
            HttpServletRequest request,
            @RequestParam(required = false) String metric,
            @RequestParam(required = false) String from,
            @RequestParam(required = false) String to,
            @RequestParam(required = false) Integer limit) {
        return service.measurements(auth.resolve(request).uid(), metric, from, to, limit);
    }

    @PostMapping("/measurements")
    public Object createMeasurement(
            HttpServletRequest request,
            @RequestBody MeasurementInput input,
            @RequestHeader(value = "Idempotency-Key", required = false) String idempotencyKey) {
        return service.createMeasurement(
                auth.resolve(request).uid(),
                input,
                idempotencyKey,
                LocaleSupport.code(request));
    }

    @GetMapping("/alerts")
    public Map<String, Object> alerts(HttpServletRequest request) {
        Map<String, Object> body = new LinkedHashMap<>();
        body.put(
                "items",
                service.alerts(
                        auth.resolve(request).uid(), LocaleSupport.code(request)));
        return body;
    }

    /**
     * ML screening report built from the user's stored health data. Returns
     * the full intelligence envelope so the client keeps status, confidence,
     * data quality, and safety flags next to the report.
     */
    @GetMapping("/assessment")
    public Map<String, Object> assessment(HttpServletRequest request) {
        return mlClient.analyze(
                observations.observation(auth.resolve(request).uid()),
                LocaleSupport.code(request));
    }
}
