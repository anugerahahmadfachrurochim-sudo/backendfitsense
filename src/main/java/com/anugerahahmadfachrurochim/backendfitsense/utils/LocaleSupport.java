package com.anugerahahmadfachrurochim.backendfitsense.utils;

import jakarta.servlet.http.HttpServletRequest;

import java.util.Locale;

/**
 * Prefers the resolved middleware value, then ?locale=, then Accept-Language.
 */
public final class LocaleSupport {

    public static final String ATTRIBUTE = LocaleSupport.class.getName() + ".locale";

    private LocaleSupport() {
    }

    public static String code(HttpServletRequest request) {
        Object resolved = request.getAttribute(ATTRIBUTE);
        if (resolved instanceof String value && !value.isBlank()) {
            return value;
        }
        return fromRequest(request);
    }

    /**
     * Raw negotiation used by LocaleMiddleware before the attribute exists.
     */
    public static String fromRequest(HttpServletRequest request) {
        String explicit = request.getParameter("locale");
        String tag = explicit != null ? explicit : request.getHeader("Accept-Language");
        if (tag != null && tag.trim().toLowerCase(Locale.ROOT).startsWith("id")) {
            return "id";
        }
        return "en";
    }

    public static Locale locale(HttpServletRequest request) {
        return "id".equals(code(request)) ? Locale.of("id") : Locale.ENGLISH;
    }
}
