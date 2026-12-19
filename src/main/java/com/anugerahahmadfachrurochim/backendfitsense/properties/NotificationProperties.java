package com.anugerahahmadfachrurochim.backendfitsense.properties;

import org.springframework.boot.context.properties.ConfigurationProperties;

/** Tunables for the notification inbox. */
@ConfigurationProperties(prefix = "fitsense.notifications")
public record NotificationProperties(int feedLimit) {

    public NotificationProperties {
        feedLimit = feedLimit <= 0 ? 100 : Math.min(feedLimit, 200);
    }
}
