package com.anugerahahmadfachrurochim.backendfitsense.repositories;

import java.util.Map;
import org.springframework.jdbc.core.simple.JdbcClient;
import org.springframework.stereotype.Repository;

@Repository
public class ActivityPredictionRepository {

    private final JdbcClient jdbc;

    public ActivityPredictionRepository(JdbcClient jdbc) {
        this.jdbc = jdbc;
    }

    public void upsert(String uid, Map<String, Object> prediction) {
        jdbc.sql("""
                INSERT INTO activity_predictions (
                    window_id, uid, activity, confidence, is_unknown, source,
                    model_version, feature_version
                ) VALUES (
                    :windowId, :uid, :activity, :confidence, :isUnknown, :source,
                    :modelVersion, :featureVersion
                )
                ON CONFLICT (uid, window_id) DO UPDATE SET
                    activity = EXCLUDED.activity,
                    confidence = EXCLUDED.confidence,
                    is_unknown = EXCLUDED.is_unknown,
                    source = EXCLUDED.source,
                    model_version = EXCLUDED.model_version,
                    feature_version = EXCLUDED.feature_version
                """)
                .param("windowId", prediction.get("windowId"))
                .param("uid", uid)
                .param("activity", prediction.getOrDefault("activity", "other"))
                .param("confidence", prediction.getOrDefault("confidence", 0.0))
                .param("isUnknown", prediction.getOrDefault("isUnknown", true))
                .param("source", prediction.getOrDefault("source", "backend_fallback"))
                .param("modelVersion", prediction.getOrDefault("modelVersion", "unknown"))
                .param("featureVersion", prediction.getOrDefault("featureVersion", "unknown"))
                .update();
    }
}
