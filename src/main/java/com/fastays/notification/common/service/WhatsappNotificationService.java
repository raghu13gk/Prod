package com.fastays.notification.common.service;

import com.fastays.notification.common.config.Msg91PropertiesConfig;
import lombok.Builder;
import lombok.Data;
import org.json.JSONArray;
import org.json.JSONObject;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Service;

import java.io.InputStream;
import java.io.OutputStream;
import java.net.HttpURLConnection;
import java.net.URL;
import java.util.List;
import java.util.logging.Logger;

@Service
public class WhatsappNotificationService {

    private static final Logger logger = Logger.getLogger(WhatsappNotificationService.class.getName());

    @Autowired
    Msg91PropertiesConfig msg91PropertiesConfig;

    @Value("${msg91.integratedNumber}")
    private String INTEGRATED_NUMBER;

    private static final String MSG91_API_URL = "https://api.msg91.com/api/v5/whatsapp/whatsapp-outbound-message/bulk/";

    /**
     * Sends a dynamic WhatsApp message using a template with dynamic body values.
     */

    public void sendDynamicWhatsAppTemplate(String templateName, String namespace, List<String> phoneNumbers, List<String> bodyValues) {
        try {
            JSONObject payload = new JSONObject();
            payload.put("integrated_number", msg91PropertiesConfig.getIntegratedNumber());
            payload.put("content_type", "template");

            JSONObject wrapper = new JSONObject();
            wrapper.put("messaging_product", "whatsapp");
            wrapper.put("type", "template");

            JSONObject template = new JSONObject();
            template.put("name", templateName);
            template.put("namespace", namespace);

            JSONObject language = new JSONObject();
            language.put("code", "en");
            language.put("policy", "deterministic");
            template.put("language", language);

            JSONArray toAndComponentsArray = new JSONArray();

            for (String phone : phoneNumbers) {
                if (!phone.startsWith("91")) {
                    phone = "91" + phone;
                }

                JSONObject recipient = new JSONObject();
                recipient.put("to", new JSONArray().put(phone));

                // Components JSONObject to hold different components like body_1, body_2, header_1, etc.
                JSONObject components = new JSONObject();

                // Add body parameters dynamically
                if (bodyValues != null && !bodyValues.isEmpty()) {
                    for (int i = 0; i < bodyValues.size(); i++) {
                        JSONObject param = new JSONObject();
                        param.put("type", "text");
                        param.put("value", bodyValues.get(i));
                        components.put("body_" + (i + 1), param);
                    }
                }

                recipient.put("components", components);
                toAndComponentsArray.put(recipient);
            }

            template.put("to_and_components", toAndComponentsArray);
            wrapper.put("template", template);
            payload.put("payload", wrapper);

            logger.info("Final WhatsApp Payload to MSG91: " + payload.toString(2));
            sendRequest(payload);

        } catch (Exception e) {
            logger.severe("Error sending WhatsApp template: " + e.getMessage());
        }
    }


    public void sendWhatsAppTemplate(String templateName, String namespace, List<String> phoneNumbers, List<String> bodyValues) {
        WhatsAppRequest whatsAppRequest = WhatsAppRequest.builder()
                .templateName(templateName)
                .templateNamespace(namespace)
                .phoneNumbers(phoneNumbers)
                .bodyValues(bodyValues)
                .build();

        send(whatsAppRequest);
    }

    /**
     * Sends a WhatsApp message with a PDF using the default template and header.
     */
    public void sendWhatsAppMessage(String templateName, String recipientPhone, String firstName, String pdfUrl, String pdfUserName) {
        try {

            JSONObject payload = constructTemplateWithPdfPayload(templateName, recipientPhone, firstName, null, null);
            sendRequest(payload);
        } catch (Exception e) {
            logger.severe("Error sending WhatsApp message with PDF: " + e.getMessage());
        }
    }

    private void send(WhatsAppRequest request) {
        try {
            JSONObject payload = new JSONObject();
            payload.put("integrated_number", msg91PropertiesConfig.getIntegratedNumber());
            payload.put("content_type", "template");

            JSONObject wrapper = new JSONObject();
            wrapper.put("messaging_product", "whatsapp");
            wrapper.put("type", "template");

            JSONObject template = new JSONObject();
            template.put("name", request.getTemplateName());
            template.put("namespace", request.getTemplateNamespace());

            JSONObject language = new JSONObject();
            language.put("code", "en");
            language.put("policy", "deterministic");
            template.put("language", language);

            JSONArray toAndComponentsArray = new JSONArray();

            for (String phone : request.getPhoneNumbers()) {
                if (!phone.startsWith("91")) {
                    phone = "91" + phone;
                }

                JSONObject recipient = new JSONObject();
                recipient.put("to", new JSONArray().put(phone));

                JSONObject components = new JSONObject();

                if (request.getBodyValues() != null) {
                    int index = 1;
                    for (String bodyValue : request.getBodyValues()) {
                        JSONObject param = new JSONObject();
                        param.put("type", "text");
                        param.put("value", bodyValue);
                        components.put("body_" + index, param);
                        index++;
                    }
                }

                recipient.put("components", components);
                toAndComponentsArray.put(recipient);
            }

            template.put("to_and_components", toAndComponentsArray);
            wrapper.put("template", template);
            payload.put("payload", wrapper);

            logger.info("WhatsApp payload to send: " + payload.toString(2));
            sendRequest(payload);

        } catch (Exception e) {
            logger.severe("Error sending WhatsApp message: " + e.getMessage());
        }
    }

    public <string> void sendWhatsAppMessageWithPdf(String templateName, String recipientPhone, String firstName, String pdfUrl, String pdfUserName, String subject) {
        try {
            JSONObject payload = constructPayload(templateName, recipientPhone, firstName, pdfUrl, pdfUserName,subject);
            logger.info("WhatsApp Payload: " + payload.toString());
            sendRequest(payload);
        } catch (Exception e) {
            logger.severe("Error sending WhatsApp message: " + e.getMessage());
        }
    }


    private JSONObject constructPayload(String templateName, String recipientPhone, String firstName, String pdfUrl, String pdfUserName, String subject) {
        JSONObject payload = new JSONObject();
        payload.put("integrated_number", INTEGRATED_NUMBER);
        payload.put("content_type", "template");

        JSONObject payloadWrapper = new JSONObject();
        payloadWrapper.put("messaging_product", "whatsapp");
        payloadWrapper.put("type", "template");

        JSONObject template = new JSONObject();
        template.put("name", templateName);

        JSONObject language = new JSONObject();
        language.put("code", "en_GB");
        language.put("policy", "deterministic");

        template.put("language", language);
        template.put("namespace", JSONObject.NULL);

        // to_and_components array (List of recipients with personalized data)
        JSONObject toAndComponents = new JSONObject();
        toAndComponents.append("to", recipientPhone);

        // Components
        JSONObject components = new JSONObject();

        // Header (PDF attachment)
        JSONObject header = new JSONObject();
        header.put("filename", pdfUserName);
        header.put("type", "document");
        header.put("value", pdfUrl);
        components.put("header_1", header);

        // Body (Dynamic First Name)
        JSONObject body1 = new JSONObject();
        body1.put("type", "text");
        body1.put("value", firstName);
        components.put("body_1", body1);

        JSONObject body2 = new JSONObject();
        body2.put("type", "text");
        body2.put("value", subject);
        components.put("body_2", body2);


        toAndComponents.put("components", components);
        template.append("to_and_components", toAndComponents);
        payloadWrapper.put("template", template);
        payload.put("payload", payloadWrapper);

        return payload;
    }

    /**
     * Builds the payload for a WhatsApp template message with PDF (legacy default single-recipient flow).
     */
    private JSONObject constructTemplateWithPdfPayload(String templateName, String recipientPhone, String firstName, String pdfUrl, String pdfUserName) {
        JSONObject payload = new JSONObject();
        payload.put("integrated_number", msg91PropertiesConfig.getIntegratedNumber());
        payload.put("content_type", "template");

        JSONObject payloadWrapper = new JSONObject();
        payloadWrapper.put("messaging_product", "whatsapp");
        payloadWrapper.put("type", "template");

        JSONObject template = new JSONObject();
        template.put("name", templateName);

        JSONObject language = new JSONObject();
        language.put("code", "en_GB");
        language.put("policy", "deterministic");

        template.put("language", language);
        template.put("namespace", JSONObject.NULL);

        JSONObject toAndComponents = new JSONObject();
        JSONArray toList = new JSONArray();
        toList.put(recipientPhone.startsWith("91") ? recipientPhone : "91" + recipientPhone);
        toAndComponents.put("to", toList);

        JSONObject components = new JSONObject();

        JSONObject header = new JSONObject();
        header.put("filename", pdfUserName);
        header.put("type", "document");
        header.put("value", pdfUrl);
        components.put("header_1", header);

        JSONObject body = new JSONObject();
        body.put("type", "text");
        body.put("value", firstName);
        components.put("body_1", body);

        toAndComponents.put("components", components);
        JSONArray toAndComponentsList = new JSONArray();
        toAndComponentsList.put(toAndComponents);
        template.put("to_and_components", toAndComponentsList);
        payloadWrapper.put("template", template);
        payload.put("payload", payloadWrapper);

        return payload;
    }

    /**
     * Sends the constructed payload to MSG91.
     */
    private void sendRequest(JSONObject payload) throws Exception {
        URL url = new URL(MSG91_API_URL);
        HttpURLConnection conn = (HttpURLConnection) url.openConnection();
        conn.setRequestMethod("POST");
        conn.setRequestProperty("Content-Type", "application/json");
        conn.setRequestProperty("authkey", msg91PropertiesConfig.getApiKey());
        conn.setDoOutput(true);

        try (OutputStream os = conn.getOutputStream()) {
            os.write(payload.toString().getBytes());
            os.flush();
        }

        int responseCode = conn.getResponseCode();
        logger.info("Response Code: " + responseCode);

        if (responseCode != 200) {
            InputStream errorStream = conn.getErrorStream();
            if (errorStream != null) {
                String errorMessage = new String(errorStream.readAllBytes());
                logger.severe("MSG91 Error Response: " + errorMessage);
            }
        }
    }

    @Data
    @Builder
    public static class WhatsAppRequest {
        private String templateName;
        private String templateNamespace;
        private List<String> phoneNumbers;
        private List<String> bodyValues;
    }
}
