package com.anugerahahmadfachrurochim.backendfitsense.services;

import com.anugerahahmadfachrurochim.backendfitsense.http.ApiException;
import com.anugerahahmadfachrurochim.backendfitsense.localization.Messages;
import com.anugerahahmadfachrurochim.backendfitsense.models.FieldError;
import com.anugerahahmadfachrurochim.backendfitsense.models.SupportRequest;
import com.anugerahahmadfachrurochim.backendfitsense.models.SupportRequestInput;
import com.anugerahahmadfachrurochim.backendfitsense.repositories.SupportRequestRepository;
import java.util.LinkedHashMap;
import java.util.Map;
import java.util.UUID;
import org.springframework.stereotype.Service;

@Service
public class SupportRequestService {

    private final SupportRequestRepository repository;
    private final SupportRequestValidator validator;
    private final Messages messages;

    public SupportRequestService(
            SupportRequestRepository repository,
            SupportRequestValidator validator,
            Messages messages) {
        this.repository = repository;
        this.validator = validator;
        this.messages = messages;
    }

    public SupportRequest create(String uid, SupportRequestInput input, String locale) {
        FieldError invalid = validator.validate(input);
        if (invalid != null) {
            throw ApiException.validation(
                    invalid.field(), messages.get(invalid.key(), locale));
        }
        return repository.insert(UUID.randomUUID().toString(), uid, input, locale);
    }

    public Map<String, Object> list(String uid) {
        Map<String, Object> body = new LinkedHashMap<>();
        body.put("items", repository.list(uid));
        return body;
    }
}
