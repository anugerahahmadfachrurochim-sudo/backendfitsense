package com.anugerahahmadfachrurochim.backendfitsense.http;

import com.anugerahahmadfachrurochim.backendfitsense.models.AuthContext;
import com.anugerahahmadfachrurochim.backendfitsense.localization.Messages;
import jakarta.servlet.http.HttpServletRequest;
import org.springframework.stereotype.Component;

/**
 * Reads the AuthContext attached by FirebaseAuthMiddleware or fails with 401.
 */
@Component
public class AuthContextResolver {

    private final Messages messages;

    public AuthContextResolver(Messages messages) {
        this.messages = messages;
    }

    public AuthContext resolve(HttpServletRequest request) {
        if (request.getAttribute(AuthContext.ATTRIBUTE) instanceof AuthContext context) {
            return context;
        }
        throw ApiException.unauthenticated(messages.get("auth_missing_token", request));
    }
}
