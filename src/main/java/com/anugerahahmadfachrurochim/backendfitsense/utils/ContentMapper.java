package com.anugerahahmadfachrurochim.backendfitsense.utils;

import com.anugerahahmadfachrurochim.backendfitsense.data.row.AppTextRow;
import com.anugerahahmadfachrurochim.backendfitsense.data.row.LocalizedContentRow;

import com.anugerahahmadfachrurochim.backendfitsense.models.AppTextBundle;
import com.anugerahahmadfachrurochim.backendfitsense.models.AppTextItem;
import com.anugerahahmadfachrurochim.backendfitsense.models.LocalizedContentItem;
import com.anugerahahmadfachrurochim.backendfitsense.models.LocalizedContentPage;

import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

import org.springframework.stereotype.Component;
import tools.jackson.databind.JsonNode;
import tools.jackson.databind.ObjectMapper;

/**
 * Converts database rows into the exact JSON contracts the client expects.
 */
@Component
public class ContentMapper {

    private final ObjectMapper objectMapper;

    public ContentMapper(ObjectMapper objectMapper) {
        this.objectMapper = objectMapper;
    }

    public LocalizedContentItem item(LocalizedContentRow row) {
        return new LocalizedContentItem(
                row.key(),
                row.page(),
                row.section(),
                row.contentType(),
                row.title(),
                row.subtitle(),
                row.body(),
                json(row.points()),
                row.sortOrder(),
                row.version());
    }

    public LocalizedContentPage page(
            String locale,
            boolean fallback,
            String requestedPage,
            List<LocalizedContentRow> rows) {
        List<LocalizedContentItem> items = new ArrayList<>(rows.size());
        String version = "settings-v1";
        for (LocalizedContentRow row : rows) {
            version = row.version();
            items.add(item(row));
        }
        return new LocalizedContentPage(locale, fallback, version, requestedPage, items);
    }

    public AppTextBundle bundle(String requestedPage, List<AppTextRow> rows) {
        Map<String, MutableTextItem> grouped = new LinkedHashMap<>();
        String version = "app-text-v1";
        for (AppTextRow row : rows) {
            version = row.version();
            String groupKey = row.page() + "\u0000" + row.sortOrder() + "\u0000" + row.key();
            MutableTextItem item =
                    grouped.computeIfAbsent(groupKey, ignored -> new MutableTextItem(row));
            item.set(row.locale(), row.value());
        }
        List<AppTextItem> items = new ArrayList<>(grouped.size());
        for (MutableTextItem item : grouped.values()) {
            items.add(item.toItem());
        }
        return new AppTextBundle(version, requestedPage, items);
    }

    private JsonNode json(String value) {
        try {
            return objectMapper.readTree(value);
        } catch (Exception exception) {
            return objectMapper.createArrayNode();
        }
    }

    private static final class MutableTextItem {
        private final String key;
        private final String page;
        private final int sortOrder;
        private String id;
        private String en;

        private MutableTextItem(AppTextRow row) {
            this.key = row.key();
            this.page = row.page();
            this.sortOrder = row.sortOrder();
        }

        private void set(String locale, String value) {
            if ("id".equals(locale)) {
                id = value;
            } else if ("en".equals(locale)) {
                en = value;
            }
        }

        private AppTextItem toItem() {
            return new AppTextItem(key, page, id, en, sortOrder);
        }
    }
}
