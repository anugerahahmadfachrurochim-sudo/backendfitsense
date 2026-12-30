package com.anugerahahmadfachrurochim.backendfitsense.repositories;

import com.anugerahahmadfachrurochim.backendfitsense.models.HydrationModels.HydrationEntry;
import com.anugerahahmadfachrurochim.backendfitsense.models.HydrationModels.HydrationSummary;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.time.OffsetDateTime;
import java.util.List;
import java.util.Optional;
import org.springframework.jdbc.core.simple.JdbcClient;
import org.springframework.stereotype.Repository;

@Repository
public class HydrationRepository {

    private final JdbcClient jdbc;

    public HydrationRepository(JdbcClient jdbc) {
        this.jdbc = jdbc;
    }

    public HydrationSummary summary(String uid, String date) {
        List<HydrationEntry> entries = jdbc.sql("""
                        SELECT id, amount_ml, consumed_at, source
                        FROM hydration_entries
                        WHERE uid = :uid AND consumed_at::date = :date::date
                        ORDER BY consumed_at DESC
                        """)
                .param("uid", uid)
                .param("date", date)
                .query(this::map)
                .list();
        int total = entries.stream().mapToInt(HydrationEntry::amountMl).sum();
        return new HydrationSummary(date, total, entries);
    }

    public Optional<HydrationEntry> insert(
            String uid, String id, int amountMl, OffsetDateTime consumedAt, String source) {
        return jdbc.sql("""
                        INSERT INTO hydration_entries (id, uid, amount_ml, consumed_at, source)
                        VALUES (:id, :uid, :amountMl, :consumedAt, :source)
                        RETURNING id, amount_ml, consumed_at, source
                        """)
                .param("id", id)
                .param("uid", uid)
                .param("amountMl", amountMl)
                .param("consumedAt", consumedAt)
                .param("source", source)
                .query(this::map)
                .optional();
    }

    public Optional<HydrationEntry> delete(String uid, String id) {
        return jdbc.sql("""
                        DELETE FROM hydration_entries
                        WHERE id = :id AND uid = :uid
                        RETURNING id, amount_ml, consumed_at, source
                        """)
                .param("id", id)
                .param("uid", uid)
                .query(this::map)
                .optional();
    }

    private HydrationEntry map(ResultSet rs, int rowNum) throws SQLException {
        OffsetDateTime consumedAt = rs.getObject("consumed_at", OffsetDateTime.class);
        return new HydrationEntry(
                rs.getString("id"),
                rs.getInt("amount_ml"),
                consumedAt == null ? null : consumedAt.toString(),
                rs.getString("source"));
    }
}
