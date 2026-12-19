package com.anugerahahmadfachrurochim.backendfitsense.services;

import com.anugerahahmadfachrurochim.backendfitsense.data.row.StoredIdempotency;

import com.anugerahahmadfachrurochim.backendfitsense.models.IdempotencyOutcome;

import java.util.Optional;

import org.springframework.jdbc.core.simple.JdbcClient;
import org.springframework.stereotype.Service;

/**
 * Port of backend/src/http/idempotency.rs.
 */
@Service
public class IdempotencyService {

    private final JdbcClient jdbc;

    public IdempotencyService(JdbcClient jdbc) {
        this.jdbc = jdbc;
    }

    public IdempotencyOutcome begin(String uid, String key, String hash) {
        Optional<StoredIdempotency> stored = jdbc.sql("""
                        SELECT request_hash, response_body
                        FROM idempotency_keys
                        WHERE uid = :uid AND idempotency_key = :key
                        LIMIT 1
                        """)
                .param("uid", uid)
                .param("key", key)
                .query((rs, rowNum) ->
                        new StoredIdempotency(rs.getString("request_hash"), rs.getString("response_body")))
                .optional();

        if (stored.isEmpty()) {
            return IdempotencyOutcome.fresh();
        }
        if (!stored.get().requestHash().equals(hash)) {
            return IdempotencyOutcome.conflict();
        }
        return IdempotencyOutcome.replay(stored.get().responseBody());
    }

    public void store(String uid, String key, String hash, String responseBody) {
        jdbc.sql("""
                        INSERT INTO idempotency_keys (uid, idempotency_key, request_hash, response_body)
                        VALUES (:uid, :key, :hash, :body)
                        ON CONFLICT (uid, idempotency_key) DO NOTHING
                        """)
                .param("uid", uid)
                .param("key", key)
                .param("hash", hash)
                .param("body", responseBody)
                .update();
    }
}
