package com.anugerahahmadfachrurochim.backendfitsense.repositories;

import com.anugerahahmadfachrurochim.backendfitsense.data.row.AppTextRow;
import com.anugerahahmadfachrurochim.backendfitsense.data.row.LocalizedContentRow;


import java.util.List;

import org.springframework.jdbc.core.simple.JdbcClient;
import org.springframework.stereotype.Repository;

@Repository
public class ContentRepository {

    private final JdbcClient jdbc;

    public ContentRepository(JdbcClient jdbc) {
        this.jdbc = jdbc;
    }

    public List<LocalizedContentRow> settings(String locale, String page) {
        StringBuilder sql = new StringBuilder("""
                SELECT content_key AS key, page, section, content_type, title, subtitle, body,
                       points::text AS points, sort_order, version
                FROM localized_content
                WHERE locale = :locale AND is_active = TRUE
                """);
        if (page != null && !page.isBlank()) {
            sql.append(" AND page = :page");
        }
        sql.append(" ORDER BY page, sort_order, content_key");

        var spec = jdbc.sql(sql.toString()).param("locale", locale);
        if (page != null && !page.isBlank()) {
            spec = spec.param("page", page);
        }
        return spec.query(LocalizedContentRow.class).list();
    }

    public List<AppTextRow> appText(String page) {
        StringBuilder sql = new StringBuilder("""
                SELECT text_key AS key, page, locale, value, sort_order, version
                FROM app_text
                WHERE is_active = TRUE
                """);
        if (page != null && !page.isBlank()) {
            sql.append(" AND page = :page");
        }
        sql.append(" ORDER BY page, sort_order, text_key");

        var spec = jdbc.sql(sql.toString());
        if (page != null && !page.isBlank()) {
            spec = spec.param("page", page);
        }
        return spec.query(AppTextRow.class).list();
    }
}
