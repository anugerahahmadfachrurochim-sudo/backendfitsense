package com.anugerahahmadfachrurochim.backendfitsense.providers;

import org.springframework.security.oauth2.core.OAuth2Error;
import org.springframework.security.oauth2.core.OAuth2TokenValidator;
import org.springframework.security.oauth2.core.OAuth2TokenValidatorResult;
import org.springframework.security.oauth2.jwt.Jwt;

/**
 * Ensures the token was minted for this Firebase project.
 */
public class FirebaseAudienceValidator implements OAuth2TokenValidator<Jwt> {

    private final String projectId;

    public FirebaseAudienceValidator(String projectId) {
        this.projectId = projectId;
    }

    @Override
    public OAuth2TokenValidatorResult validate(Jwt token) {
        if (projectId == null || projectId.isBlank()) {
            return OAuth2TokenValidatorResult.success();
        }
        if (token.getAudience() != null && token.getAudience().contains(projectId)) {
            return OAuth2TokenValidatorResult.success();
        }
        return OAuth2TokenValidatorResult.failure(
                new OAuth2Error(
                        "invalid_token",
                        "The token audience is not " + projectId,
                        null));
    }
}
