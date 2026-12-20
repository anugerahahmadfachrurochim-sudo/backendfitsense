package com.anugerahahmadfachrurochim.backendfitsense.services;

import com.anugerahahmadfachrurochim.backendfitsense.models.FieldError;
import com.anugerahahmadfachrurochim.backendfitsense.models.GoalsInput;
import com.anugerahahmadfachrurochim.backendfitsense.models.UserGoals;
import com.anugerahahmadfachrurochim.backendfitsense.repositories.GoalsRepository;
import com.anugerahahmadfachrurochim.backendfitsense.http.ApiException;
import com.anugerahahmadfachrurochim.backendfitsense.localization.Messages;
import java.util.List;
import org.springframework.stereotype.Service;

@Service
public class GoalsService {

    private final GoalsRepository repository;
    private final GoalsValidator validator;
    private final Messages messages;

    public GoalsService(
            GoalsRepository repository, GoalsValidator validator, Messages messages) {
        this.repository = repository;
        this.validator = validator;
        this.messages = messages;
    }

    public UserGoals show(String uid) {
        return repository.find(uid).orElseGet(UserGoals::defaults);
    }

    public UserGoals update(String uid, GoalsInput input, String locale) {
        FieldError invalid = validator.validate(input);
        if (invalid != null) {
            throw ApiException.validation(invalid.field(), messages.get(invalid.key(), locale));
        }
        return repository
                .upsert(uid, input)
                .orElseThrow(() -> new IllegalStateException("goals upsert returned no row"));
    }

    public List<UserGoals> history(String uid) {
        return repository.history(uid, 50);
    }
}
