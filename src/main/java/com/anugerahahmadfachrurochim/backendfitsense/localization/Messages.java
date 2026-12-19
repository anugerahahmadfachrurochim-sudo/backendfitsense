package com.anugerahahmadfachrurochim.backendfitsense.localization;

import com.anugerahahmadfachrurochim.backendfitsense.utils.LocaleSupport;
import jakarta.servlet.http.HttpServletRequest;
import org.springframework.context.MessageSource;
import org.springframework.stereotype.Component;

/**
 * Bilingual API messages backed by messages.properties / messages_en.properties.
 *
 * <p>Keys that are missing return the key itself so a gap is visible instead of
 * silently falling back to the wrong language.
 */
@Component
public class Messages {

    private final MessageSource messageSource;

    public Messages(MessageSource messageSource) {
        this.messageSource = messageSource;
    }

    public String get(String key, HttpServletRequest request) {
        return messageSource.getMessage(key, null, key, LocaleSupport.locale(request));
    }

    public String get(String key, HttpServletRequest request, Object... arguments) {
        return messageSource.getMessage(key, arguments, key, LocaleSupport.locale(request));
    }

    public String get(String key, String locale) {
        return messageSource.getMessage(key, null, key, locale(locale));
    }

    public String get(String key, String locale, Object... arguments) {
        return messageSource.getMessage(key, arguments, key, locale(locale));
    }

    private java.util.Locale locale(String locale) {
        return "en".equals(locale) ? java.util.Locale.ENGLISH : java.util.Locale.of("id");
    }
}
