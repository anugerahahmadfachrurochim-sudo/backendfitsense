package com.anugerahahmadfachrurochim.backendfitsense.providers;

import com.anugerahahmadfachrurochim.backendfitsense.properties.FirebaseProperties;

import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.security.oauth2.core.DelegatingOAuth2TokenValidator;
import org.springframework.security.oauth2.core.OAuth2TokenValidator;
import org.springframework.security.oauth2.jwt.Jwt;
import org.springframework.security.oauth2.jwt.JwtDecoder;
import org.springframework.security.oauth2.jwt.JwtValidators;
import org.springframework.security.oauth2.jwt.NimbusJwtDecoder;

/**
 * Builds the Firebase ID-token decoder from Google's public JWKS.
 */
@Configuration
public class AuthServiceProvider {

    private static final String FIREBASE_JWKS =
            "https://www.googleapis.com/service_accounts/v1/jwk/securetoken@system.gserviceaccount.com";

    @Bean
    public JwtDecoder firebaseJwtDecoder(FirebaseProperties properties) {
        String jwksUrl = properties.jwksUrl() == null || properties.jwksUrl().isBlank()
                ? FIREBASE_JWKS
                : properties.jwksUrl();
        String issuer = properties.issuer() == null || properties.issuer().isBlank()
                ? "https://securetoken.google.com/" + properties.projectId()
                : properties.issuer();

        NimbusJwtDecoder decoder = NimbusJwtDecoder.withJwkSetUri(jwksUrl).build();
        OAuth2TokenValidator<Jwt> defaults = JwtValidators.createDefaultWithIssuer(issuer);
        decoder.setJwtValidator(new DelegatingOAuth2TokenValidator<>(
                defaults, new FirebaseAudienceValidator(properties.projectId())));
        return decoder;
    }
}
