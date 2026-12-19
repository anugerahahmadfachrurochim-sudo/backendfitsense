package com.anugerahahmadfachrurochim.backendfitsense.services;

import com.anugerahahmadfachrurochim.backendfitsense.models.BodySystemSummary;
import com.anugerahahmadfachrurochim.backendfitsense.models.Condition;
import com.anugerahahmadfachrurochim.backendfitsense.models.ConditionMatch;
import com.anugerahahmadfachrurochim.backendfitsense.models.Symptom;
import com.anugerahahmadfachrurochim.backendfitsense.models.SymptomAssessment;
import com.anugerahahmadfachrurochim.backendfitsense.models.SymptomCheckResponse;
import com.anugerahahmadfachrurochim.backendfitsense.models.SymptomInput;
import com.anugerahahmadfachrurochim.backendfitsense.repositories.SymptomReportRepository;
import com.anugerahahmadfachrurochim.backendfitsense.localization.Messages;

import java.time.OffsetDateTime;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.UUID;

import org.springframework.stereotype.Service;
import tools.jackson.databind.ObjectMapper;

/**
 * Port of assess_in and the symptom checker handlers.
 */
@Service
public class SymptomService {

    private static final String MODEL_VERSION = "symptom-rules-v1";

    private final SymptomCatalog catalog;
    private final SymptomValidator validator;
    private final SymptomReportRepository reports;
    private final Messages messages;
    private final ObjectMapper objectMapper;

    public SymptomService(
            SymptomCatalog catalog,
            SymptomValidator validator,
            SymptomReportRepository reports,
            Messages messages,
            ObjectMapper objectMapper) {
        this.catalog = catalog;
        this.validator = validator;
        this.reports = reports;
        this.messages = messages;
        this.objectMapper = objectMapper;
    }

    public Map<String, Object> catalog(String locale) {
        Map<String, Object> body = new LinkedHashMap<>();
        body.put("items", catalog.localizedSymptoms(locale));
        body.put("locale", locale);
        return body;
    }

    public SymptomCheckResponse check(String uid, SymptomInput input, String locale) {
        validator.validate(input, catalog, messages, locale);
        SymptomAssessment assessment = assess(input, locale);
        String reportId = UUID.randomUUID().toString();
        OffsetDateTime createdAt = OffsetDateTime.now();
        String severity = input.severity() == null ? "mild" : input.severity().toLowerCase();
        reports.save(
                reportId,
                uid,
                input.symptomIds(),
                severity.isEmpty() ? "mild" : severity,
                input.durationDays(),
                assessment.urgency(),
                objectMapper.writeValueAsString(assessment),
                createdAt);
        return new SymptomCheckResponse(
                reportId,
                createdAt.toString(),
                assessment.urgency(),
                assessment.urgencyLabel(),
                assessment.possibleConditions(),
                assessment.bodySystems(),
                assessment.redFlags(),
                assessment.recommendations(),
                assessment.modelVersion(),
                assessment.disclaimer());
    }

    public Map<String, Object> history(String uid) {
        Map<String, Object> body = new LinkedHashMap<>();
        body.put("items", reports.history(uid));
        return body;
    }

    public SymptomAssessment assess(SymptomInput input, String locale) {
        List<Symptom> selected = new ArrayList<>();
        for (String id : input.symptomIds()) {
            catalog.find(id).ifPresent(selected::add);
        }
        Set<String> selectedIds = new LinkedHashSet<>();
        for (Symptom symptom : selected) {
            selectedIds.add(symptom.id());
        }

        List<ConditionMatch> matches = new ArrayList<>();
        for (Condition condition : catalog.conditions()) {
            List<Map.Entry<String, Double>> matched = condition.symptoms().entrySet().stream()
                    .filter(entry -> selectedIds.contains(entry.getKey()))
                    .toList();
            if (matched.isEmpty()) continue;
            double totalWeight = condition.symptoms().values().stream()
                    .mapToDouble(Double::doubleValue)
                    .sum();
            double matchedWeight = matched.stream()
                    .mapToDouble(Map.Entry::getValue)
                    .sum();
            double overlap = Math.min(
                    matched.size() / (double) condition.symptoms().size(), 1.0);
            double percent = Math.min(
                    (matchedWeight / totalWeight) * 80.0 + overlap * 20.0, 95.0);
            boolean redFlagSelected = selected.stream().anyMatch(Symptom::redFlag);
            if (condition.redFlagCondition() && redFlagSelected) {
                percent = Math.min(percent + 5.0, 95.0);
            }
            if (percent < 20.0) continue;

            List<String> matchedSymptoms = new ArrayList<>();
            for (Map.Entry<String, Double> entry : matched) {
                catalog.find(entry.getKey())
                        .ifPresent(symptom -> matchedSymptoms.add(
                                catalog.symptomLabel(symptom, locale)));
            }
            matches.add(new ConditionMatch(
                    condition.id(),
                    catalog.conditionName(condition, locale),
                    (int) Math.round(percent),
                    condition.severity(),
                    matchedSymptoms,
                    catalog.conditionNote(condition, locale)));
        }
        matches.sort((left, right) -> Integer.compare(right.matchPercent(), left.matchPercent()));
        if (matches.size() > 5) {
            matches = new ArrayList<>(matches.subList(0, 5));
        }

        List<String> redFlags = new ArrayList<>();
        for (Symptom symptom : selected) {
            if (symptom.redFlag()) {
                redFlags.add(catalog.symptomLabel(symptom, locale));
            }
        }

        String severity = input.severity() == null ? "" : input.severity().toLowerCase();
        int top = matches.isEmpty() ? 0 : matches.getFirst().matchPercent();
        String urgency;
        String urgencyKey;
        if (!redFlags.isEmpty()) {
            urgency = "emergency";
            urgencyKey = "urgency_emergency";
        } else if ("severe".equals(severity) && top >= 50) {
            urgency = "urgent";
            urgencyKey = "urgency_urgent";
        } else if (top >= 60 || input.durationDays() >= 7) {
            urgency = "consult_doctor";
            urgencyKey = "urgency_consult_doctor";
        } else {
            urgency = "self_care";
            urgencyKey = "urgency_self_care";
        }

        List<String> recommendations = new ArrayList<>();
        switch (urgency) {
            case "emergency" -> {
                recommendations.add(messages.get("rec_emergency_call", locale));
                recommendations.add(messages.get("rec_emergency_no_drive", locale));
            }
            case "urgent" -> {
                recommendations.add(messages.get("rec_urgent_see_doctor", locale));
                recommendations.add(messages.get("rec_urgent_limit_activity", locale));
            }
            case "consult_doctor" -> {
                recommendations.add(messages.get("rec_consult_book", locale));
                recommendations.add(messages.get("rec_consult_note", locale));
            }
            default -> {
                recommendations.add(messages.get("rec_self_care_rest", locale));
                recommendations.add(messages.get("rec_self_care_seek_help", locale));
            }
        }
        recommendations.add(messages.get("rec_measure_vitals", locale));

        Map<String, MutableSystem> systems = new LinkedHashMap<>();
        for (Symptom symptom : selected) {
            String system = catalog.systemLabel(symptom.system(), locale);
            String organ = catalog.organLabel(symptom.organ(), locale);
            String label = catalog.symptomLabel(symptom, locale);
            systems.computeIfAbsent(system, ignored -> new MutableSystem())
                    .add(organ, label);
        }
        List<BodySystemSummary> bodySystems = new ArrayList<>();
        systems.forEach((system, value) -> bodySystems.add(
                new BodySystemSummary(
                        system,
                        new ArrayList<>(value.organs()),
                        value.symptoms())));

        return new SymptomAssessment(
                urgency,
                messages.get(urgencyKey, locale),
                matches,
                bodySystems,
                redFlags,
                recommendations,
                MODEL_VERSION,
                messages.get("disclaimer_symptoms", locale));
    }
}
