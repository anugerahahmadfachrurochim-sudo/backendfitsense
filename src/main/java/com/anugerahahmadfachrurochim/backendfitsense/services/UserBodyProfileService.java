package com.anugerahahmadfachrurochim.backendfitsense.services;

import com.anugerahahmadfachrurochim.backendfitsense.http.ApiException;
import com.anugerahahmadfachrurochim.backendfitsense.localization.Messages;
import com.anugerahahmadfachrurochim.backendfitsense.models.FieldError;
import com.anugerahahmadfachrurochim.backendfitsense.models.UserBodyProfile;
import com.anugerahahmadfachrurochim.backendfitsense.models.UserBodyProfileInput;
import com.anugerahahmadfachrurochim.backendfitsense.repositories.UserBodyProfileRepository;
import org.springframework.stereotype.Service;

@Service
public class UserBodyProfileService {

    private final UserBodyProfileRepository repository;
    private final UserBodyProfileValidator validator;
    private final Messages messages;

    public UserBodyProfileService(
            UserBodyProfileRepository repository,
            UserBodyProfileValidator validator,
            Messages messages) {
        this.repository = repository;
        this.validator = validator;
        this.messages = messages;
    }

    public UserBodyProfile show(String uid, String locale) {
        return repository.find(uid).orElseThrow(
                () -> ApiException.notFound(messages.get("not_found_body_profile", locale)));
    }

    public UserBodyProfile save(String uid, UserBodyProfileInput input, String locale) {
        FieldError invalid = validator.validate(input);
        if (invalid != null) {
            throw ApiException.validation(
                    invalid.field(), messages.get(invalid.key(), locale));
        }
        return repository.upsert(uid, input)
                .orElseThrow(() -> new IllegalStateException("body profile upsert returned no row"));
    }
}
