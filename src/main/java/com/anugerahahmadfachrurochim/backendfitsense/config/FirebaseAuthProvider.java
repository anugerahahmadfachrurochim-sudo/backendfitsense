package com.anugerahahmadfachrurochim.backendfitsense.config;

import com.google.auth.oauth2.GoogleCredentials;
import com.google.firebase.FirebaseApp;
import com.google.firebase.FirebaseOptions;
import com.google.firebase.auth.FirebaseAuth;
import java.io.IOException;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Component;

/**
 * Lazily initializes Firebase Admin so tests and local runs can skip
 * verification while deployments fail fast when credentials are missing.
 */
@Component
public class FirebaseAuthProvider {

    private final String projectId;
    private final boolean skipVerification;
    private final String developmentUid;
    private volatile FirebaseAuth firebaseAuth;

    public FirebaseAuthProvider(FirebaseProperties properties) {
        this.projectId = properties.projectId();
        this.skipVerification = properties.authSkipVerification();
        this.developmentUid = properties.authDevUid();
    }

    public boolean skipVerification() {
        return skipVerification;
    }

    public String developmentUid() {
        return developmentUid;
    }

    public FirebaseAuth get() {
        FirebaseAuth resolved = firebaseAuth;
        if (resolved != null) {
            return resolved;
        }
        synchronized (this) {
            if (firebaseAuth == null) {
                firebaseAuth = initialize();
            }
            return firebaseAuth;
        }
    }

    private FirebaseAuth initialize() {
        try {
            if (FirebaseApp.getApps().isEmpty()) {
                FirebaseOptions options = FirebaseOptions.builder()
                        .setProjectId(projectId)
                        .setCredentials(GoogleCredentials.getApplicationDefault())
                        .build();
                FirebaseApp.initializeApp(options);
            }
            return FirebaseAuth.getInstance();
        } catch (IOException | IllegalStateException exception) {
            throw new IllegalStateException(
                    "Firebase Admin is not configured. Set GOOGLE_APPLICATION_CREDENTIALS "
                            + "or AUTH_SKIP_VERIFICATION=true for local development.",
                    exception);
        }
    }
}
