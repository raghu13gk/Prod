package com.fastays.notification.common.config;

import com.fasterxml.jackson.annotation.JsonProperty;
import org.springframework.boot.context.properties.ConfigurationProperties;
import org.springframework.boot.context.properties.EnableConfigurationProperties;
import org.springframework.stereotype.Component;

import java.util.Map;

@EnableConfigurationProperties(Msg91PropertiesConfig.class)
@Component
@ConfigurationProperties(prefix = "msg91")
public class Msg91PropertiesConfig {

    private String apiKey;
    private String integratedNumber;
    private Map<String, String> templates;
    private String namespace;

    public String getApiKey() { return apiKey; }
    public void setApiKey(String apiKey) { this.apiKey = apiKey; }

    public String getIntegratedNumber() { return integratedNumber; }
    public void setIntegratedNumber(String integratedNumber) { this.integratedNumber = integratedNumber; }

    public Map<String, String> getTemplates() { return templates; }
    public void setTemplates(Map<String, String> templates) { this.templates = templates; }

    public String getNamespace() { return namespace; }
    public void setNamespace(String namespace) { this.namespace = namespace; }
}