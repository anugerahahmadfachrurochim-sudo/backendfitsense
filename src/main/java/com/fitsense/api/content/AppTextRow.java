package com.fitsense.api.content;

/** One row of the bilingual app_text table. */
public record AppTextRow(
        String key, String page, String locale, String value, int sortOrder, String version) {}
