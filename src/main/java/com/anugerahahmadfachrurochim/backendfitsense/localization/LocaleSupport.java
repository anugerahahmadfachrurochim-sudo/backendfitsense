package com.anugerahahmadfachrurochim.backendfitsense.localization;

import jakarta.servlet.http.HttpServletRequest;
import java.util.Locale;

/** Prefers ?locale=, then Accept-Language, then Indonesian. */
public final class LocaleSupport {

    private LocaleSupport() {}

    public static String code(HttpServletRequest request) {
        String explicit = request.getParameter("locale");
        String tag = explicit != null ? explicit : request.getHeader("Accept-Language");
        if (tag != null && tag.trim().toLowerCase(Locale.ROOT).startsWith("id")) {
            return "id";
        }
        return "en";
    }

    public static Locale locale(HttpServletRequest request) {
        return "en".equals(code(request)) ? Locale.ENGLISH : Locale.of("id");
    }
}
