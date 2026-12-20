package com.anugerahahmadfachrurochim.backendfitsense.controller;

import com.anugerahahmadfachrurochim.backendfitsense.models.NutritionDiary;
import com.anugerahahmadfachrurochim.backendfitsense.models.NutritionEntry;
import com.anugerahahmadfachrurochim.backendfitsense.models.NutritionInput;
import com.anugerahahmadfachrurochim.backendfitsense.models.NutritionUpdateInput;
import com.anugerahahmadfachrurochim.backendfitsense.services.NutritionService;
import com.anugerahahmadfachrurochim.backendfitsense.utils.LocaleSupport;
import com.anugerahahmadfachrurochim.backendfitsense.http.AuthContextResolver;
import jakarta.servlet.http.HttpServletRequest;
import java.util.Map;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestHeader;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/api/nutrition")
public class NutritionController {

    private final NutritionService service;
    private final AuthContextResolver auth;

    public NutritionController(NutritionService service, AuthContextResolver auth) {
        this.service = service;
        this.auth = auth;
    }

    @GetMapping
    public NutritionDiary index(
            HttpServletRequest request, @RequestParam(required = false) String date) {
        return service.index(auth.resolve(request).uid(), date);
    }

    @GetMapping("/history")
    public Map<String, Object> history(
            HttpServletRequest request,
            @RequestParam(required = false) String from,
            @RequestParam(required = false) String to,
            @RequestParam(required = false) Integer limit) {
        return service.history(auth.resolve(request).uid(), from, to, limit);
    }

    @PostMapping
    public Object store(
            HttpServletRequest request,
            @RequestBody NutritionInput input,
            @RequestHeader(value = "Idempotency-Key", required = false) String idempotencyKey) {
        return service.store(
                auth.resolve(request).uid(),
                input,
                idempotencyKey,
                LocaleSupport.code(request));
    }

    @PutMapping("/{id}")
    public NutritionEntry update(
            HttpServletRequest request,
            @PathVariable String id,
            @RequestBody NutritionUpdateInput input) {
        return service.update(
                auth.resolve(request).uid(), id, input, LocaleSupport.code(request));
    }

    @DeleteMapping("/{id}")
    public NutritionEntry delete(HttpServletRequest request, @PathVariable String id) {
        return service.delete(auth.resolve(request).uid(), id, LocaleSupport.code(request));
    }
}
