package com.fastays.notification.common.config;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;
import org.springframework.boot.context.properties.ConfigurationProperties;
import org.springframework.stereotype.Component;

@Data
@NoArgsConstructor
@AllArgsConstructor
@Component
@ConfigurationProperties(prefix = "notification.support")
public class NotificationProperties {

    private String ccEmail;
    private String customerSupportUrl;
    private String customerUrl;
    private String customerTermsAndCondition;
    private String adminUrl;
    private String dmcUrl;
}
