package com.anugerahahmadfachrurochim.backendfitsense.nutrition;

import com.anugerahahmadfachrurochim.backendfitsense.http.AuthContextResolver;
import com.anugerahahmadfachrurochim.backendfitsense.localization.LocaleSupport;
import jakarta.servlet.http.HttpServletRequest;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestHeader;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/api/v1/nutrition")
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
}
