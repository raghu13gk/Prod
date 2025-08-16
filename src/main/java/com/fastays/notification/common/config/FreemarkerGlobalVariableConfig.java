package com.fastays.notification.common.config;

import freemarker.template.Configuration;
import freemarker.template.TemplateModelException;
import jakarta.annotation.PostConstruct;
import lombok.RequiredArgsConstructor;

@org.springframework.context.annotation.Configuration
@RequiredArgsConstructor
public class FreemarkerGlobalVariableConfig {

    private final Configuration freemarkerConfig;
    private final NotificationProperties notificationProperties;

    @PostConstruct
    public void exposeFreemarkerVariables() throws TemplateModelException {
        freemarkerConfig.setSharedVariable("customerSupportUrl", notificationProperties.getCustomerSupportUrl());
        freemarkerConfig.setSharedVariable("customerUrl", notificationProperties.getCustomerUrl());
        freemarkerConfig.setSharedVariable("customerTermsAndCondition", notificationProperties.getCustomerTermsAndCondition());
        freemarkerConfig.setSharedVariable("adminUrl", notificationProperties.getAdminUrl());
        freemarkerConfig.setSharedVariable("dmcUrl", notificationProperties.getDmcUrl());
    }
}

