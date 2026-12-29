package com.anugerahahmadfachrurochim.backendfitsense.repositories;

import com.anugerahahmadfachrurochim.backendfitsense.models.WearLinkModels.LinkedDevice;
import com.anugerahahmadfachrurochim.backendfitsense.models.WearLinkModels.PairingCodeRecord;
import com.anugerahahmadfachrurochim.backendfitsense.models.WearLinkModels.TokenIdentity;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.time.Instant;
import java.util.List;
import java.util.Optional;
import org.springframework.jdbc.core.simple.JdbcClient;
import org.springframework.stereotype.Repository;

@Repository
public class WearLinkRepository {

    private static final String DEVICE_COLUMNS = """
            id, device_name, email, display_name,
            created_at::text AS created_at,
            last_seen_at::text AS last_seen_at,
            revoked_at::text AS revoked_at
            """;

    private final JdbcClient jdbc;

    public WearLinkRepository(JdbcClient jdbc) {
        this.jdbc = jdbc;
    }

    public void deleteUnusedCodesForUser(String uid) {
        jdbc.sql("DELETE FROM wear_link_codes WHERE uid = :uid AND used_at IS NULL")
                .param("uid", uid)
                .update();
    }

    public void insertCode(
            String codeHash,
            String uid,
            String email,
            String displayName,
            Instant expiresAt) {
        jdbc.sql("""
                        INSERT INTO wear_link_codes (code_hash, uid, email, display_name, expires_at)
                        VALUES (:codeHash, :uid, :email, :displayName, :expiresAt)
                        """)
                .param("codeHash", codeHash)
                .param("uid", uid)
                .param("email", email)
                .param("displayName", displayName == null ? "" : displayName)
                .param("expiresAt", java.sql.Timestamp.from(expiresAt))
                .update();
    }

    /** Atomically marks a valid, unexpired code as used and returns its owner. */
    public Optional<PairingCodeRecord> consumeCode(String codeHash) {
        return jdbc.sql("""
                        UPDATE wear_link_codes
                        SET used_at = NOW()
                        WHERE code_hash = :codeHash
                          AND used_at IS NULL
                          AND expires_at > NOW()
                        RETURNING uid, email, display_name, expires_at::text AS expires_at
                        """)
                .param("codeHash", codeHash)
                .query((rs, rowNum) -> new PairingCodeRecord(
                        rs.getString("uid"),
                        rs.getString("email"),
                        rs.getString("display_name"),
                        rs.getString("expires_at")))
                .optional();
    }

    public LinkedDevice insertDevice(
            String id,
            String uid,
            String email,
            String displayName,
            String deviceName,
            String tokenHash) {
        return jdbc.sql("""
                        INSERT INTO wear_devices (id, uid, email, display_name, device_name, token_hash)
                        VALUES (:id, :uid, :email, :displayName, :deviceName, :tokenHash)
                        RETURNING %s
                        """.formatted(DEVICE_COLUMNS))
                .param("id", id)
                .param("uid", uid)
                .param("email", email)
                .param("displayName", displayName == null ? "" : displayName)
                .param("deviceName", deviceName == null || deviceName.isBlank() ? "Wear OS" : deviceName)
                .param("tokenHash", tokenHash)
                .query(this::mapDevice)
                .single();
    }

    public Optional<TokenIdentity> authenticateTokenHash(String tokenHash) {
        return jdbc.sql("""
                        UPDATE wear_devices
                        SET last_seen_at = NOW()
                        WHERE token_hash = :tokenHash AND revoked_at IS NULL
                        RETURNING id, uid, email, display_name
                        """)
                .param("tokenHash", tokenHash)
                .query((rs, rowNum) -> new TokenIdentity(
                        rs.getString("id"),
                        rs.getString("uid"),
                        rs.getString("email"),
                        rs.getString("display_name")))
                .optional();
    }

    public List<LinkedDevice> listActiveDevices(String uid) {
        return jdbc.sql("""
                        SELECT %s
                        FROM wear_devices
                        WHERE uid = :uid AND revoked_at IS NULL
                        ORDER BY last_seen_at DESC
                        """.formatted(DEVICE_COLUMNS))
                .param("uid", uid)
                .query(this::mapDevice)
                .list();
    }

    public Optional<LinkedDevice> revokeDevice(String uid, String id) {
        return jdbc.sql("""
                        UPDATE wear_devices
                        SET revoked_at = NOW()
                        WHERE uid = :uid AND id = :id AND revoked_at IS NULL
                        RETURNING %s
                        """.formatted(DEVICE_COLUMNS))
                .param("uid", uid)
                .param("id", id)
                .query(this::mapDevice)
                .optional();
    }

    public Optional<LinkedDevice> revokeByTokenHash(String tokenHash) {
        return jdbc.sql("""
                        UPDATE wear_devices
                        SET revoked_at = NOW()
                        WHERE token_hash = :tokenHash AND revoked_at IS NULL
                        RETURNING %s
                        """.formatted(DEVICE_COLUMNS))
                .param("tokenHash", tokenHash)
                .query(this::mapDevice)
                .optional();
    }

    private LinkedDevice mapDevice(ResultSet rs, int rowNum) throws SQLException {
        return new LinkedDevice(
                rs.getString("id"),
                rs.getString("device_name"),
                rs.getString("email"),
                rs.getString("display_name"),
                rs.getString("created_at"),
                rs.getString("last_seen_at"),
                rs.getString("revoked_at"));
    }
}
