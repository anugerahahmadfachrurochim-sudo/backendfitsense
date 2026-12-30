package com.anugerahahmadfachrurochim.backendfitsense.services;

import com.anugerahahmadfachrurochim.backendfitsense.models.FoodCatalogModels.FoodItem;
import com.anugerahahmadfachrurochim.backendfitsense.models.FoodCatalogModels.FoodSearchResponse;
import com.anugerahahmadfachrurochim.backendfitsense.repositories.FoodCatalogRepository;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.core.ParameterizedTypeReference;
import org.springframework.http.client.SimpleClientHttpRequestFactory;
import org.springframework.stereotype.Service;
import org.springframework.web.client.RestClient;

/**
 * Searches the PostgreSQL food_catalog (seeded from verified USDA FoodData
 * Central and Open Food Facts v2 records) and enriches searches live via
 * Open Food Facts v2 (no API key needed) and USDA FoodData Central, caching
 * newly discovered items into PostgreSQL.
 */
@Service
public class FoodCatalogService {

    private static final ParameterizedTypeReference<Map<String, Object>> MAP_TYPE =
            new ParameterizedTypeReference<>() {};
    private static final String USER_AGENT =
            "FitSenseResearchApp/1.0 (https://github.com/anugerahahmadfachrurochim/backendfitsense)";

    private final FoodCatalogRepository repository;
    private final RestClient offClient;
    private final RestClient usdaClient;
    private final String usdaApiKey;

    public FoodCatalogService(
            FoodCatalogRepository repository,
            @Value("${fitsense.usda.api-key:DEMO_KEY}") String usdaApiKey) {
        this.repository = repository;
        this.usdaApiKey = usdaApiKey == null || usdaApiKey.isBlank() ? "DEMO_KEY" : usdaApiKey;
        SimpleClientHttpRequestFactory factory = new SimpleClientHttpRequestFactory();
        factory.setConnectTimeout(5000);
        factory.setReadTimeout(7000);
        this.offClient = RestClient.builder()
                .baseUrl("https://world.openfoodfacts.org")
                .requestFactory(factory)
                .build();
        this.usdaClient = RestClient.builder()
                .baseUrl("https://api.nal.usda.gov")
                .requestFactory(factory)
                .build();
    }

    public FoodSearchResponse search(String query, String locale, Integer limit) {
        int resolvedLimit = limit == null ? 20 : Math.max(1, Math.min(limit, 50));
        String cleanQuery = query == null ? "" : query.trim();
        List<FoodItem> local = repository.search(cleanQuery, locale, resolvedLimit);

        if (!cleanQuery.isEmpty() && cleanQuery.length() >= 2 && local.size() < 5) {
            List<FoodItem> live = fetchFromOpenFoodFacts(cleanQuery, Math.min(10, resolvedLimit), locale);
            String sourceTag = "open_food_facts_live";
            if (live.isEmpty()) {
                live = fetchFromUsda(cleanQuery, Math.min(10, resolvedLimit));
                sourceTag = "usda_fdc_live";
            }
            if (!live.isEmpty()) {
                Map<String, FoodItem> merged = new LinkedHashMap<>();
                for (FoodItem item : local) merged.put(item.id(), item);
                for (FoodItem item : live) {
                    if (!merged.containsKey(item.id())) {
                        merged.put(item.id(), item);
                        try {
                            repository.upsert(item);
                        } catch (Exception ignored) {
                            // Best-effort PostgreSQL cache write.
                        }
                    }
                }
                return new FoodSearchResponse(
                        cleanQuery,
                        sourceTag,
                        merged.values().stream().limit(resolvedLimit).toList());
            }
        }
        return new FoodSearchResponse(cleanQuery, "food_catalog", local);
    }

    @SuppressWarnings("unchecked")
    private List<FoodItem> fetchFromOpenFoodFacts(String query, int pageSize, String locale) {
        try {
            Map<String, Object> response = offClient.get()
                    .uri(uriBuilder -> uriBuilder
                            .path("/api/v2/search")
                            .queryParam("search_terms", query)
                            .queryParam("fields", "code,product_name,product_name_en,product_name_id,nutriments")
                            .queryParam("page_size", pageSize)
                            .queryParam("sort_by", "unique_scans_n")
                            .build())
                    .header("User-Agent", USER_AGENT)
                    .retrieve()
                    .body(MAP_TYPE);
            if (response == null) return List.of();
            Object productsObj = response.get("products");
            if (!(productsObj instanceof List<?> products)) return List.of();
            boolean isEn = locale != null && locale.toLowerCase().startsWith("en");
            List<FoodItem> results = new ArrayList<>();
            for (Object entry : products) {
                if (!(entry instanceof Map<?, ?> raw)) continue;
                Map<String, Object> p = (Map<String, Object>) raw;
                String code = String.valueOf(p.getOrDefault("code", "")).trim();
                String nameEn = firstNonBlank(p.get("product_name_en"), p.get("product_name"));
                String nameId = firstNonBlank(p.get("product_name_id"), nameEn);
                if (code.isEmpty() || nameEn.isEmpty() || nameEn.length() > 100) continue;
                Map<String, Object> n = p.get("nutriments") instanceof Map<?, ?> map
                        ? (Map<String, Object>) map
                        : Map.of();
                double kcal = mapNumber(n, "energy-kcal_100g");
                if (kcal <= 0 || kcal > 900) continue;
                double protein = mapNumber(n, "proteins_100g");
                double carbs = mapNumber(n, "carbohydrates_100g");
                double fat = mapNumber(n, "fat_100g");
                results.add(new FoodItem(
                        "off_" + code,
                        code,
                        isEn ? nameEn : nameId,
                        nameId,
                        nameEn,
                        "open_food_facts",
                        "snack",
                        round2(kcal),
                        round2(protein),
                        round2(carbs),
                        round2(fat),
                        100.0,
                        "100 g"));
            }
            return results;
        } catch (Exception ignored) {
            return List.of();
        }
    }

    @SuppressWarnings("unchecked")
    private List<FoodItem> fetchFromUsda(String query, int pageSize) {
        try {
            Map<String, Object> response = usdaClient.get()
                    .uri(uriBuilder -> uriBuilder
                            .path("/fdc/v1/foods/search")
                            .queryParam("api_key", usdaApiKey)
                            .queryParam("query", query)
                            .queryParam("pageSize", pageSize)
                            .queryParam("dataType", "SR Legacy")
                            .build())
                    .header("User-Agent", USER_AGENT)
                    .retrieve()
                    .body(MAP_TYPE);
            if (response == null) return List.of();
            Object foodsObj = response.get("foods");
            if (!(foodsObj instanceof List<?> foods)) return List.of();
            List<FoodItem> results = new ArrayList<>();
            for (Object entry : foods) {
                if (!(entry instanceof Map<?, ?> foodMap)) continue;
                Object fdcObj = foodMap.get("fdcId");
                Object descObj = foodMap.get("description");
                if (fdcObj == null || descObj == null) continue;
                String fdcId = String.valueOf(fdcObj);
                String desc = String.valueOf(descObj).trim();
                List<Map<String, Object>> nutrients = foodMap.get("foodNutrients") instanceof List<?> list
                        ? (List<Map<String, Object>>) list
                        : List.of();
                double kcal = usdaNutrient(nutrients, "208", "957", "958", "KCAL");
                if (kcal <= 0) continue;
                double protein = usdaNutrient(nutrients, "203", null, null, null);
                double carbs = usdaNutrient(nutrients, "205", null, null, null);
                double fat = usdaNutrient(nutrients, "204", null, null, null);
                results.add(new FoodItem(
                        "usda_" + fdcId,
                        fdcId,
                        desc,
                        desc,
                        desc,
                        "usda_fdc",
                        "snack",
                        round2(kcal),
                        round2(protein),
                        round2(carbs),
                        round2(fat),
                        100.0,
                        "100 g"));
            }
            return results;
        } catch (Exception ignored) {
            return List.of();
        }
    }

    private static String firstNonBlank(Object primary, Object fallback) {
        String a = primary == null ? "" : String.valueOf(primary).trim();
        if (!a.isEmpty()) return a;
        return fallback == null ? "" : String.valueOf(fallback).trim();
    }

    private static double mapNumber(Map<String, Object> map, String key) {
        Object val = map.get(key);
        if (val instanceof Number number && number.doubleValue() >= 0) {
            return number.doubleValue();
        }
        return 0.0;
    }

    private static double usdaNutrient(
            List<Map<String, Object>> nutrients,
            String n1,
            String n2,
            String n3,
            String requiredUnit) {
        for (Map<String, Object> n : nutrients) {
            String num = String.valueOf(n.getOrDefault("nutrientNumber", ""));
            if (!num.equals(n1) && !num.equals(n2) && !num.equals(n3)) continue;
            if (requiredUnit != null) {
                String unit = String.valueOf(n.getOrDefault("unitName", "")).toUpperCase();
                if (!unit.isEmpty() && !unit.equals(requiredUnit)) continue;
            }
            Object val = n.get("value");
            if (val instanceof Number number) return number.doubleValue();
        }
        return 0.0;
    }

    private static double round2(double value) {
        return Math.round(value * 100.0) / 100.0;
    }
}
