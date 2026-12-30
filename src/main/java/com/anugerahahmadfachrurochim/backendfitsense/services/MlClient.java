package com.anugerahahmadfachrurochim.backendfitsense.services;

import com.anugerahahmadfachrurochim.backendfitsense.properties.MlProperties;


import java.util.Map;

import org.springframework.core.ParameterizedTypeReference;
import org.springframework.http.MediaType;
import org.springframework.http.client.SimpleClientHttpRequestFactory;
import org.springframework.stereotype.Component;
import org.springframework.web.client.RestClient;
import org.springframework.web.client.RestClientException;

/**
 * HTTP adapter between Spring Boot and the Python ML intelligence API.
 */
@Component
public class MlClient {

    private static final ParameterizedTypeReference<Map<String, Object>> MAP_TYPE =
            new ParameterizedTypeReference<>() {
            };

    private final RestClient restClient;
    private final String apiKey;

    public MlClient(MlProperties properties) {
        SimpleClientHttpRequestFactory factory = new SimpleClientHttpRequestFactory();
        int timeoutMillis = (int) properties.timeout().toMillis();
        factory.setConnectTimeout(timeoutMillis);
        factory.setReadTimeout(timeoutMillis);
        this.restClient = RestClient.builder()
                .baseUrl(properties.baseUrl())
                .requestFactory(factory)
                .build();
        this.apiKey = properties.apiKey();
    }

    public Map<String, Object> analyze(Map<String, Object> observation, String locale) {
        try {
            RestClient.RequestBodySpec request = restClient
                    .post()
                    .uri(uriBuilder -> uriBuilder
                            .path("/analyze")
                            .queryParam("locale", locale)
                            .build())
                    .contentType(MediaType.APPLICATION_JSON);
            if (apiKey != null && !apiKey.isBlank()) {
                request.header("x-api-key", apiKey);
            }
            Map<String, Object> response = request
                    .body(observation)
                    .retrieve()
                    .body(MAP_TYPE);
            if (response == null) {
                throw new MlUnavailableException("The ML service returned an empty body.", null);
            }
            return response;
        } catch (RestClientException exception) {
            throw new MlUnavailableException(
                    "The ML intelligence service is unavailable.", exception);
        }
    }


    public Map<String, Object> predictMotion(Map<String, Object> window) {
        try {
            RestClient.RequestBodySpec request = restClient
                    .post()
                    .uri("/motion/predict")
                    .contentType(MediaType.APPLICATION_JSON);
            if (apiKey != null && !apiKey.isBlank()) {
                request.header("x-api-key", apiKey);
            }
            Map<String, Object> response = request.body(window).retrieve().body(MAP_TYPE);
            if (response == null) {
                throw new MlUnavailableException("The ML service returned an empty body.", null);
            }
            return response;
        } catch (RestClientException exception) {
            throw new MlUnavailableException(
                    "The ML motion fallback service is unavailable.", exception);
        }
    }

    public Map<String, Object> goalPlan(Map<String, Object> observation, String locale) {
        try {
            RestClient.RequestBodySpec request = restClient
                    .post()
                    .uri(uriBuilder -> uriBuilder
                            .path("/goal-plan")
                            .queryParam("locale", locale)
                            .build())
                    .contentType(MediaType.APPLICATION_JSON);
            if (apiKey != null && !apiKey.isBlank()) {
                request.header("x-api-key", apiKey);
            }
            Map<String, Object> response = request
                    .body(observation)
                    .retrieve()
                    .body(MAP_TYPE);
            if (response == null) {
                throw new MlUnavailableException("The ML service returned an empty goal plan.", null);
            }
            return response;
        } catch (RestClientException exception) {
            throw new MlUnavailableException(
                    "The ML goal-plan service is unavailable.", exception);
        }
    }

    public Map<String, Object> analyzeSleep(Map<String, Object> payload) {
        return postJson("/sleep/analyze", payload, "The ML sleep analysis service is unavailable.");
    }

    public Map<String, Object> analyzeMindfulness(Map<String, Object> payload) {
        return postJson(
                "/mindfulness/analyze",
                payload,
                "The ML mindfulness analysis service is unavailable.");
    }

    public Map<String, Object> analyzeHydrationNutrition(Map<String, Object> payload) {
        return postJson(
                "/nutrition/analyze",
                payload,
                "The ML hydration & nutrition service is unavailable.");
    }

    public Map<String, Object> analyzeActivity(Map<String, Object> payload) {
        return postJson(
                "/activity/analyze",
                payload,
                "The ML activity performance service is unavailable.");
    }

    private Map<String, Object> postJson(String path, Map<String, Object> body, String errorMessage) {
        try {
            RestClient.RequestBodySpec request = restClient
                    .post()
                    .uri(path)
                    .contentType(MediaType.APPLICATION_JSON);
            if (apiKey != null && !apiKey.isBlank()) {
                request.header("x-api-key", apiKey);
            }
            Map<String, Object> response = request.body(body).retrieve().body(MAP_TYPE);
            if (response == null) {
                throw new MlUnavailableException(errorMessage, null);
            }
            return response;
        } catch (RestClientException exception) {
            throw new MlUnavailableException(errorMessage, exception);
        }
    }
}
