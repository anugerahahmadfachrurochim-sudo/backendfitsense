package com.anugerahahmadfachrurochim.backendfitsense.controller;

import com.anugerahahmadfachrurochim.backendfitsense.localization.Messages;
import com.anugerahahmadfachrurochim.backendfitsense.models.ActivityOverview;
import com.anugerahahmadfachrurochim.backendfitsense.models.FoodCatalogModels.FoodSearchResponse;
import com.anugerahahmadfachrurochim.backendfitsense.models.HydrationModels.HydrationEntry;
import com.anugerahahmadfachrurochim.backendfitsense.models.HydrationModels.HydrationInput;
import com.anugerahahmadfachrurochim.backendfitsense.models.HydrationModels.HydrationSummary;
import com.anugerahahmadfachrurochim.backendfitsense.models.NutritionDiary;
import com.anugerahahmadfachrurochim.backendfitsense.models.NutritionEntry;
import com.anugerahahmadfachrurochim.backendfitsense.models.NutritionInput;
import com.anugerahahmadfachrurochim.backendfitsense.models.NutritionUpdateInput;
import com.anugerahahmadfachrurochim.backendfitsense.repositories.UserBodyProfileRepository;
import com.anugerahahmadfachrurochim.backendfitsense.services.ActivityService;
import com.anugerahahmadfachrurochim.backendfitsense.services.FoodCatalogService;
import com.anugerahahmadfachrurochim.backendfitsense.services.HydrationService;
import com.anugerahahmadfachrurochim.backendfitsense.services.MlClient;
import com.anugerahahmadfachrurochim.backendfitsense.services.MlUnavailableException;
import com.anugerahahmadfachrurochim.backendfitsense.services.NutritionService;
import com.anugerahahmadfachrurochim.backendfitsense.utils.LocaleSupport;
import com.anugerahahmadfachrurochim.backendfitsense.http.AuthContextResolver;
import jakarta.servlet.http.HttpServletRequest;
import java.time.LocalDate;
import java.util.LinkedHashMap;
import java.util.List;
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
    private final HydrationService hydrationService;
    private final FoodCatalogService foodCatalogService;
    private final ActivityService activityService;
    private final UserBodyProfileRepository bodyProfileRepository;
    private final MlClient mlClient;
    private final Messages messages;
    private final AuthContextResolver auth;

    public NutritionController(
            NutritionService service,
            HydrationService hydrationService,
            FoodCatalogService foodCatalogService,
            ActivityService activityService,
            UserBodyProfileRepository bodyProfileRepository,
            MlClient mlClient,
            Messages messages,
            AuthContextResolver auth) {
        this.service = service;
        this.hydrationService = hydrationService;
        this.foodCatalogService = foodCatalogService;
        this.activityService = activityService;
        this.bodyProfileRepository = bodyProfileRepository;
        this.mlClient = mlClient;
        this.messages = messages;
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

    @GetMapping("/foods")
    public FoodSearchResponse searchFoods(
            HttpServletRequest request,
            @RequestParam(required = false) String q,
            @RequestParam(required = false) Integer limit) {
        auth.resolve(request);
        return foodCatalogService.search(q, LocaleSupport.code(request), limit);
    }

    @GetMapping("/analysis")
    public Map<String, Object> analysis(
            HttpServletRequest request, @RequestParam(required = false) String date) {
        String uid = auth.resolve(request).uid();
        String locale = LocaleSupport.code(request);
        String day = date == null || date.isBlank() ? LocalDate.now().toString() : date.trim();
        NutritionDiary diary = service.index(uid, day);
        HydrationSummary water = hydrationService.summary(uid, day);
        ActivityOverview activity = activityService.overview(uid, null, null);
        double weightKg = bodyProfileRepository.find(uid).map(p -> p.weightKg()).orElse(65.0);

        Map<String, Object> payload = new LinkedHashMap<>();
        payload.put("locale", locale);
        payload.put("weightKg", weightKg);
        payload.put("activeMinutes", activity.totalMinutes());
        payload.put("caloriesBurned", activity.calories());
        payload.put("currentWaterMl", water.totalMl());
        payload.put("currentCalories", diary.totals().calories());

        try {
            return mlClient.analyzeHydrationNutrition(payload);
        } catch (MlUnavailableException ignored) {
            int waterTarget = (int) Math.round((weightKg * 33.0 + activity.totalMinutes() * 9.0) / 10.0) * 10;
            waterTarget = Math.max(1500, Math.min(5000, waterTarget));
            int remainingWater = Math.max(0, waterTarget - water.totalMl());
            int sip1 = Math.max(120, Math.min(350, (int) Math.round((remainingWater > 0 ? remainingWater / 8.0 : weightKg * 3.0) / 10.0) * 10));
            int sip2 = Math.max(sip1 + 80, Math.min(650, (int) Math.round((remainingWater > 0 ? remainingWater / 4.0 : weightKg * 6.0) / 10.0) * 10));
            int calTarget = (int) Math.round((1150.0 + weightKg * 13.5 + activity.totalMinutes() * 5.0) / 10.0) * 10;
            int remainingCal = Math.max(0, calTarget - (int) Math.round(diary.totals().calories()));
            return Map.of(
                    "status", "fallback",
                    "modelType", "PhysiologyFallback",
                    "dailyWaterTargetMl", waterTarget,
                    "remainingWaterMl", remainingWater,
                    "recommendedServingSizesMl", List.of(sip1, sip2),
                    "dailyCalorieTarget", calTarget,
                    "remainingCalories", remainingCal,
                    "summary", messages.get("nutrition_analysis_fallback", locale, waterTarget, remainingWater, calTarget),
                    "disclaimer", messages.get("wellness_disclaimer", locale));
        }
    }

    @GetMapping("/water")
    public HydrationSummary water(
            HttpServletRequest request, @RequestParam(required = false) String date) {
        return hydrationService.summary(auth.resolve(request).uid(), date);
    }

    @PostMapping("/water")
    public HydrationEntry addWater(
            HttpServletRequest request, @RequestBody HydrationInput input) {
        return hydrationService.add(auth.resolve(request).uid(), input, LocaleSupport.code(request));
    }

    @DeleteMapping("/water/{id}")
    public HydrationEntry deleteWater(HttpServletRequest request, @PathVariable String id) {
        return hydrationService.delete(auth.resolve(request).uid(), id, LocaleSupport.code(request));
    }
}
