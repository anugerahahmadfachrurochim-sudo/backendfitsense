package com.anugerahahmadfachrurochim.backendfitsense.repositories;

import com.anugerahahmadfachrurochim.backendfitsense.models.SupportRequest;
import com.anugerahahmadfachrurochim.backendfitsense.models.SupportRequestInput;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.time.OffsetDateTime;
import java.util.List;
import org.springframework.jdbc.core.simple.JdbcClient;
import org.springframework.stereotype.Repository;

@Repository
public class SupportRequestRepository {

    private static final String COLUMNS =
            "id, category, subject, message, status, created_at";

    private final JdbcClient jdbc;

    public SupportRequestRepository(JdbcClient jdbc) {
        this.jdbc = jdbc;
    }

    public SupportRequest insert(
            String id, String uid, SupportRequestInput input, String locale) {
        String category =
                input.category() == null || input.category().isBlank()
                        ? "general"
                        : input.category().trim();
        return jdbc.sql(
                        """
                        INSERT INTO support_requests (
                            id, uid, category, subject, message, platform, app_version, locale
                        ) VALUES (
                            :id, :uid, :category, :subject, :message, :platform, :appVersion, :locale
                        )
                        RETURNING %s
                        """
                                .formatted(COLUMNS))
                .param("id", id)
                .param("uid", uid)
                .param("category", category)
                .param("subject", input.subject().trim())
                .param("message", input.message().trim())
                .param("platform", input.platform() == null ? "" : input.platform())
                .param(
                        "appVersion",
                        input.appVersion() == null ? "" : input.appVersion())
                .param("locale", locale)
                .query(this::map)
                .single();
    }

    public List<SupportRequest> list(String uid) {
        return jdbc.sql(
                        """
                        SELECT %s
                        FROM support_requests
                        WHERE uid = :uid
                        ORDER BY created_at DESC
                        LIMIT 50
                        """
                                .formatted(COLUMNS))
                .param("uid", uid)
                .query(this::map)
                .list();
    }

    private SupportRequest map(ResultSet rs, int rowNum) throws SQLException {
        OffsetDateTime createdAt = rs.getObject("created_at", OffsetDateTime.class);
        return new SupportRequest(
                rs.getString("id"),
                rs.getString("category"),
                rs.getString("subject"),
                rs.getString("message"),
                rs.getString("status"),
                createdAt == null ? null : createdAt.toString());
    }
}
