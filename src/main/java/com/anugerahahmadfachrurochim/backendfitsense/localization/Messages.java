package com.anugerahahmadfachrurochim.backendfitsense.localization;

import jakarta.servlet.http.HttpServletRequest;
import org.springframework.context.MessageSource;
import org.springframework.stereotype.Component;

/** Bilingual API messages backed by messages.properties / messages_en.properties. */
@Component
public class Messages {

    private final MessageSource messageSource;

    public Messages(MessageSource messageSource) {
        this.messageSource = messageSource;
    }

    public String get(String key, HttpServletRequest request) {
        return messageSource.getMessage(key, null, key, LocaleSupport.locale(request));
    }

    public String get(String key, String locale) {
        return messageSource.getMessage(
                key, null, key, "en".equals(locale) ? java.util.Locale.ENGLISH : java.util.Locale.of("id"));
    }
}
