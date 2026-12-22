package com.anugerahahmadfachrurochim.backendfitsense.repositories;

import com.anugerahahmadfachrurochim.backendfitsense.models.UserSession;

import java.util.List;
import java.util.Optional;

import org.springframework.jdbc.core.simple.JdbcClient;
import org.springframework.stereotype.Repository;

@Repository
public class SessionRepository {

    private static final String COLUMNS = """
            id, device_name, platform, ip_address, created_at::text AS created_at,
            last_seen_at::text AS last_seen_at, revoked_at::text AS revoked_at
            """;

    private final JdbcClient jdbc;

    public SessionRepository(JdbcClient jdbc) {
        this.jdbc = jdbc;
    }

    /** Registers a device or refreshes its heartbeat. */
    public Optional<UserSession> touch(
            String id, String uid, String deviceName, String platform, String ipAddress) {
        return jdbc.sql("""
                        INSERT INTO user_sessions (
                            id, uid, device_name, platform, ip_address
                        ) VALUES (
                            :id, :uid, :deviceName, :platform, :ipAddress
                        )
                        ON CONFLICT (id) DO UPDATE SET
                            device_name = EXCLUDED.device_name,
                            platform = EXCLUDED.platform,
                            ip_address = EXCLUDED.ip_address,
                            last_seen_at = NOW(),
                            revoked_at = NULL
                        RETURNING %s
                        """.formatted(COLUMNS))
                .param("id", id)
                .param("uid", uid)
                .param("deviceName", deviceName)
                .param("platform", platform)
                .param("ipAddress", ipAddress)
                .query(this::map)
                .optional();
    }

    public List<UserSession> active(String uid) {
        return jdbc.sql("""
                        SELECT %s
                        FROM user_sessions
                        WHERE uid = :uid AND revoked_at IS NULL
                        ORDER BY last_seen_at DESC
                        """.formatted(COLUMNS))
                .param("uid", uid)
                .query(this::map)
                .list();
    }

    public Optional<UserSession> revoke(String uid, String id) {
        return jdbc.sql("""
                        UPDATE user_sessions
                        SET revoked_at = NOW()
                        WHERE uid = :uid AND id = :id AND revoked_at IS NULL
                        RETURNING %s
                        """.formatted(COLUMNS))
                .param("uid", uid)
                .param("id", id)
                .query(this::map)
                .optional();
    }

    private UserSession map(java.sql.ResultSet rs, int rowNum) throws java.sql.SQLException {
        return new UserSession(
                rs.getString("id"),
                rs.getString("device_name"),
                rs.getString("platform"),
                rs.getString("ip_address"),
                rs.getString("created_at"),
                rs.getString("last_seen_at"),
                rs.getString("revoked_at"));
    }
}
