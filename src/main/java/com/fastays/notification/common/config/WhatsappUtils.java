package com.fastays.notification.common.config;

import com.fasterxml.jackson.core.type.TypeReference;
import com.fasterxml.jackson.databind.ObjectMapper;
import jakarta.annotation.PostConstruct;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.stereotype.Component;

import java.io.InputStream;
import java.util.Collections;
import java.util.List;
import java.util.Map;

@Component
public class WhatsappUtils {

    private static final Logger logger = LoggerFactory.getLogger(WhatsappUtils.class);

    private Map<String, List<String>> templateParamsMap = Collections.emptyMap();

    @PostConstruct
    public void loadConfig() {
        try {
            ObjectMapper mapper = new ObjectMapper();
            InputStream is = getClass().getClassLoader().getResourceAsStream("masterData/whatsapp-template-params.json");
            if (is != null) {
                templateParamsMap = mapper.readValue(is, new TypeReference<Map<String, List<String>>>() {});
                logger.info("Loaded whatsapp-template-params.json successfully with {} templates", templateParamsMap.size());
            } else {
                logger.error("whatsapp-template-params.json not found in resources!");
            }
        } catch (Exception e) {
            logger.error("Error loading whatsapp-template-params.json", e);
        }
    }

    public List<String> getParamsForTemplate(String templateKey) {
        return templateParamsMap.getOrDefault(templateKey, Collections.emptyList());
    }
}
