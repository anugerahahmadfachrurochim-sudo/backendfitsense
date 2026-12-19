package com.anugerahahmadfachrurochim.backendfitsense.models;

/**
 * One bilingual copy entry in the app_text response.
 */
public record AppTextItem(
        String key, String page, String id, String en, int sortOrder) {
}
