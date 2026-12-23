package com.anugerahahmadfachrurochim.backendfitsense.repositories;

import com.anugerahahmadfachrurochim.backendfitsense.models.Notification;
import com.anugerahahmadfachrurochim.backendfitsense.properties.NotificationProperties;
import java.time.OffsetDateTime;
import java.util.List;
import java.util.Optional;
import org.springframework.jdbc.core.simple.JdbcClient;
import org.springframework.stereotype.Repository;

@Repository
public class NotificationRepository {

    /**
     * Localized projection: the reader's language picks the stored variant and
     * falls back to the canonical column for rows written before both existed.
     */
    private static final String COLUMNS = """
            id, category,
            CASE WHEN :locale = 'en' THEN COALESCE(title_en, title) ELSE title END AS title,
            CASE WHEN :locale = 'en' THEN COALESCE(body_en, body) ELSE body END AS body,
            route, is_read, created_at, read_at
            """;

    private final JdbcClient jdbc;
    private final NotificationProperties properties;

    public NotificationRepository(JdbcClient jdbc, NotificationProperties properties) {
        this.jdbc = jdbc;
        this.properties = properties;
    }

    public List<Notification> list(String uid, boolean unreadOnly, String locale) {
        String sql = """
                SELECT %s
                FROM notifications
                WHERE uid = :uid
                """.formatted(COLUMNS)
                + (unreadOnly ? " AND is_read = FALSE" : "")
                + " ORDER BY created_at DESC LIMIT " + properties.feedLimit();
        return jdbc.sql(sql)
                .param("uid", uid)
                .param("locale", locale)
                .query(this::map)
                .list();
    }

    public Optional<Notification> find(String uid, String id, String locale) {
        return jdbc.sql(
                        "SELECT " + COLUMNS
                                + " FROM notifications WHERE uid = :uid AND id = :id")
                .param("uid", uid)
                .param("id", id)
                .param("locale", locale)
                .query(this::map)
                .optional();
    }

    public int unreadCount(String uid) {
        return jdbc.sql("""
                SELECT COUNT(*)::int FROM notifications WHERE uid = :uid AND is_read = FALSE
                """)
                .param("uid", uid)
                .query(Integer.class)
                .single();
    }

    public Optional<Notification> markRead(String uid, String id, String locale) {
        return jdbc.sql("""
                UPDATE notifications
                SET is_read = TRUE, read_at = COALESCE(read_at, NOW())
                WHERE uid = :uid AND id = :id
                RETURNING %s
                """.formatted(COLUMNS))
                .param("uid", uid)
                .param("id", id)
                .param("locale", locale)
                .query(this::map)
                .optional();
    }

    public int markAllRead(String uid) {
        return jdbc.sql("""
                UPDATE notifications
                SET is_read = TRUE, read_at = COALESCE(read_at, NOW())
                WHERE uid = :uid AND is_read = FALSE
                """)
                .param("uid", uid)
                .update();
    }

    public Optional<Notification> delete(String uid, String id, String locale) {
        return jdbc.sql("""
                DELETE FROM notifications
                WHERE uid = :uid AND id = :id
                RETURNING %s
                """.formatted(COLUMNS))
                .param("uid", uid)
                .param("id", id)
                .param("locale", locale)
                .query(this::map)
                .optional();
    }

    /**
     * Idempotent insert so repeated rule runs do not duplicate notifications.
     *
     * @return true only when a new row was actually inserted
     */
    public boolean createOnce(
            String id,
            String uid,
            String category,
            String title,
            String titleEn,
            String body,
            String bodyEn,
            String route,
            OffsetDateTime createdAt) {
        int inserted = jdbc.sql("""
                INSERT INTO notifications (
                    id, uid, category, title, title_en, body, body_en, route, created_at
                ) VALUES (
                    :id, :uid, :category, :title, :titleEn, :body, :bodyEn, :route, :createdAt
                )
                ON CONFLICT (id) DO NOTHING
                """)
                .param("id", id)
                .param("uid", uid)
                .param("category", category)
                .param("title", title)
                .param("titleEn", titleEn)
                .param("body", body)
                .param("bodyEn", bodyEn)
                .param("route", route)
                .param("createdAt", createdAt)
                .update();
        return inserted > 0;
    }

    private Notification map(java.sql.ResultSet rs, int rowNum) throws java.sql.SQLException {
        OffsetDateTime createdAt = rs.getObject("created_at", OffsetDateTime.class);
        OffsetDateTime readAt = rs.getObject("read_at", OffsetDateTime.class);
        return new Notification(
                rs.getString("id"),
                rs.getString("category"),
                rs.getString("title"),
                rs.getString("body"),
                rs.getString("route"),
                rs.getBoolean("is_read"),
                createdAt == null ? null : createdAt.toString(),
                readAt == null ? null : readAt.toString());
    }
}
