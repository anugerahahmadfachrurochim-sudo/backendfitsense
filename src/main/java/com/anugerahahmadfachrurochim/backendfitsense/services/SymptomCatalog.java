package com.anugerahahmadfachrurochim.backendfitsense.services;

import com.anugerahahmadfachrurochim.backendfitsense.models.Condition;
import com.anugerahahmadfachrurochim.backendfitsense.models.Symptom;
import com.anugerahahmadfachrurochim.backendfitsense.models.SymptomCatalogData;

import java.io.IOException;
import java.io.InputStream;
import java.util.ArrayList;
import java.util.List;
import java.util.Optional;

import org.springframework.core.io.ClassPathResource;
import org.springframework.stereotype.Component;
import tools.jackson.databind.ObjectMapper;

/**
 * Loads the symptom catalog exported from the Laravel-Rust source.
 */
@Component
public class SymptomCatalog {

    private final SymptomCatalogData data;

    public SymptomCatalog(ObjectMapper objectMapper) {
        try (InputStream stream =
                     new ClassPathResource("health/symptoms.json").getInputStream()) {
            this.data = objectMapper.readValue(stream, SymptomCatalogData.class);
        } catch (IOException exception) {
            throw new IllegalStateException("Could not load health/symptoms.json", exception);
        }
    }

    public List<Symptom> symptoms() {
        return data.symptoms();
    }

    public List<Condition> conditions() {
        return data.conditions();
    }

    public Optional<Symptom> find(String id) {
        String trimmed = id == null ? "" : id.trim();
        return data.symptoms().stream().filter(symptom -> symptom.id().equals(trimmed)).findFirst();
    }

    public List<Symptom> localizedSymptoms(String locale) {
        List<Symptom> items = new ArrayList<>(data.symptoms().size());
        for (Symptom symptom : data.symptoms()) {
            items.add(new Symptom(
                    symptom.id(),
                    symptomLabel(symptom, locale),
                    systemLabel(symptom.system(), locale),
                    organLabel(symptom.organ(), locale),
                    symptom.redFlag()));
        }
        return items;
    }

    public String symptomLabel(Symptom symptom, String locale) {
        return "en".equals(locale)
                ? data.labels().symptomEn().getOrDefault(symptom.id(), symptom.label())
                : symptom.label();
    }

    public String systemLabel(String system, String locale) {
        return "en".equals(locale)
                ? data.labels().systemEn().getOrDefault(system, system)
                : system;
    }

    public String organLabel(String organ, String locale) {
        return "en".equals(locale)
                ? data.labels().organEn().getOrDefault(organ, organ)
                : organ;
    }

    public String conditionName(Condition condition, String locale) {
        return "en".equals(locale)
                ? data.labels()
                .conditionNameEn()
                .getOrDefault(condition.id(), condition.name())
                : condition.name();
    }

    public String conditionNote(Condition condition, String locale) {
        return "en".equals(locale)
                ? data.labels()
                .conditionNoteEn()
                .getOrDefault(condition.id(), condition.note())
                : condition.note();
    }
}
