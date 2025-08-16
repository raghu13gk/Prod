package com.fastays.notification.common;

import com.amazonaws.services.simpleemail.AmazonSimpleEmailService;
import com.fastays.notification.common.config.Msg91PropertiesConfig;
import com.fastays.notification.common.config.NotificationProperties;
import com.fastays.notification.common.config.WhatsappUtils;
import com.fastays.notification.common.service.EmailTrigger;
import com.fastays.notification.common.service.PdfGenerationService;
import com.fastays.notification.common.service.PdfStorageService;
import com.fastays.notification.common.service.WhatsappNotificationService;
import freemarker.template.Configuration;
import freemarker.template.Template;
import lazydevs.mapper.utils.SerDe;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.kafka.annotation.KafkaListener;
import org.springframework.stereotype.Service;
import org.springframework.ui.freemarker.FreeMarkerTemplateUtils;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.Set;

@Slf4j
@Service
public class CommonConsumer {

    @Autowired
    private NotificationProperties notificationProperties;

    @Value("${kafka.topic}")
    private String topic;

    @Value("${kafka.group-id}")
    private String groupId;

    @Autowired
    private WhatsappUtils whatsappUtils;  // Inject your utils class

    //TBO Ticket raise for cancellation in-progress
    public static final String RAISE_SUPPORT_TICKET = "RAISE_SUPPORT_TICKET";

    // Hotel, Bus and Tour
    public static final String BOOKING_SUCCESSFUL = "BOOKING_SUCCESSFUL";
    public static final String CANCELLATION_SUCCESSFUL = "CANCELLATION_SUCCESSFUL";
    public static final String BOOKING_FAILED = "BOOKING_FAILED";
    public static final String PARTIAL_CANCELLATION = "PARTIAL_CANCELLATION";

    // DMC Notifications
    public static final String PORTAL_ACCESS_GRANTED = "PORTAL_ACCESS_GRANTED";
    public static final String TOUR_UPDATED_BY_DMC = "TOUR_UPDATED_BY_DMC";
    public static final String DMC_ACCOUNT_CREATED = "DMC_ACCOUNT_CREATED";
    public static final String DMC_ACCOUNT_UPDATED = "DMC_ACCOUNT_UPDATED";
    public static final String PACKAGE_CREATED = "PACKAGE_CREATED";
    public static final String DMC_ADMIN_SUCCESSFUL_BOOKING = "DMC_ADMIN_SUCCESSFUL_BOOKING";
    public static final String DMC_ACCOUNT_STATUS = "DMC_ACCOUNT_STATUS";
    public static final String PACKAGE_STATUS = "PACKAGE_STATUS";
    public static final String BOOKING_SUCCESSFUL_TO_DMC = "BOOKING_SUCCESSFUL_TO_DMC";
    public static final String BOOKING_SUCCESSFUL_TO_ADMIN = "BOOKING_SUCCESSFUL_TO_ADMIN";
    public static final String ADMIN_CREATION_BY_SUPER_ADMIN = "ADMIN_CREATION_BY_SUPER_ADMIN";


    @Autowired
    private EmailTrigger emailTrigger;

    @Autowired
    private Configuration freemarkerConfig;

    @Autowired
    private WhatsappNotificationService whatsappNotificationService;

    @Autowired
    private PdfGenerationService pdfGenerationService;

    @Autowired
    private PdfStorageService pdfStorageService;

    @Autowired
    private AmazonSimpleEmailService amazonSES;

    @Autowired
    private Msg91PropertiesConfig msg91PropertiesConfig;

    private final Set<String> pdfNotRequiredEvents = Set.of(
            PORTAL_ACCESS_GRANTED,
            TOUR_UPDATED_BY_DMC,
            DMC_ACCOUNT_CREATED,
            DMC_ACCOUNT_UPDATED,
            PACKAGE_CREATED,
            DMC_ADMIN_SUCCESSFUL_BOOKING,
            RAISE_SUPPORT_TICKET,
            DMC_ACCOUNT_STATUS,
            PACKAGE_STATUS,
            BOOKING_SUCCESSFUL_TO_DMC,
            BOOKING_SUCCESSFUL_TO_ADMIN,
            ADMIN_CREATION_BY_SUPER_ADMIN
    );
    private final Set<String> flightFolderChange = Set.of(
            BOOKING_SUCCESSFUL
    );
    @KafkaListener(topics = "${kafka.topic}", groupId = "${kafka.group-id}")

    public void listen(String message) {
        try {
            log.info("Received Kafka Message: {}", message);


            EventDTO event = SerDe.JSON.deserialize(message, EventDTO.class);
            String recipientEmail = event.getEmailAddress();
            String recipientPhone = event.getPhoneNumber();

            String firstName = "user";
            if (event.getProduct() == Product.BUS || event.getProduct() == Product.HOTEL) {
                recipientPhone = (String) event.getData().getOrDefault("phoneNumber", "User");

                firstName = (String) event.getData().getOrDefault("firstName", "User");
            }

            String whatsappTemplateKey;

            if (Product.TOUR.equals(event.getProduct())
                    && pdfNotRequiredEvents.contains(event.getEventType())
                    && !"DMC_ACCOUNT_CREATED".equals(event.getEventType())
                    && !"ADMIN_CREATION_BY_SUPER_ADMIN".equals(event.getEventType())) {
                whatsappTemplateKey = handleTourEvent(event, recipientPhone);
                if (whatsappTemplateKey == null) return;
            } else {
                whatsappTemplateKey = "fastays_common_template";
            }

            String whatsappTemplateName = msg91PropertiesConfig.getTemplates().get(whatsappTemplateKey);
            if (whatsappTemplateName == null || whatsappTemplateName.isBlank()) {
                log.warn("No WhatsApp template found for key: {}", whatsappTemplateKey);
                return;
            }

            // Existing email + PDF generation logic remains unchanged
            String emailTemplate = String.format("%s_%s_EMAIL.ftl", event.getProduct(), event.getEventType());

            String subject = getSubject(event);
            if (subject == null) return;

            String emailBody = generateEmailBody(event.getData(), emailTemplate);

            Map<String, Object> model = event.getData();
            if (model == null) {
                model = new HashMap<>();
            }

            String ccEmail=null;
            if(event.getEventType().equals("RAISE_SUPPORT_TICKET")){
                ccEmail = notificationProperties.getCcEmail();
            }

            if (!pdfNotRequiredEvents.contains(event.getEventType())) {
                String pdfTemplate = String.format("%s_%s_PDF.ftl", event.getProduct(), event.getEventType());
                event.getData().put("emailAddress", event.getEmailAddress());
                byte[] pdfBytes = pdfGenerationService.generatePdf(event.getData(), pdfTemplate);

                String pdfUserName;
                String product = event.getProduct().name();
                String eventType = event.getEventType();

                if (product.equalsIgnoreCase("BUS") || product.equalsIgnoreCase("HOTEL")) {
                    pdfUserName = String.format(
                            "Fastays_%s_Ticket_%s.pdf",
                            convertToCamelCase(product),
                            event.getData().getOrDefault("firstName", "user")
                    );
                } else if (product.equalsIgnoreCase("FLIGHT") &&
                        (eventType.equalsIgnoreCase("BOOKING_SUCCESSFUL") || eventType.equalsIgnoreCase("CANCELLATION_SUCCESSFUL"))) {
                    Map<String, Object> bookingDetails = (Map<String, Object>) ((Map<String, Object>) ((List<Object>) event.getData().get("childBookings")).get(0)).get("bookingDetails");
                    List<Map<String, Object>> passengers = (List<Map<String, Object>>) bookingDetails.get("passengers");
                    firstName = (String) passengers.get(0).getOrDefault("name", "user");

                    pdfUserName = String.format(
                            "Fastays_%s_Ticket_%s.pdf",
                            convertToCamelCase(product),
                            passengers.get(0).getOrDefault("name", "user")
                    );
                } else if (product.equalsIgnoreCase("FLIGHT") && eventType.equalsIgnoreCase("BOOKING_FAILED")) {
                    Map<String, Object> metadata = (Map<String, Object>) event.getData().get("metadata");
                    List<Map<String, Object>> passengers = (List<Map<String, Object>>) metadata.get("passengers");
                    firstName = (String) passengers.get(0).getOrDefault("firstName", "user");
                    String lastName = (String) passengers.get(0).getOrDefault("lastName", "");
                    pdfUserName = String.format(
                            "Fastays_%s_Ticket_%s.pdf",
                            convertToCamelCase(product),
                            firstName + "_" + lastName
                    );
                } else {
                    // Fallback case
                    pdfUserName = String.format(
                            "Fastays_%s_Ticket_user.pdf",
                            convertToCamelCase(product)
                    );
                }

                log.info("Extracted recipientPhone: {}", recipientPhone);
                log.info("Extracted firstName: {}", firstName);

                if (event.getId() != null) {
                    String pdfFileName = String.format("%s.pdf", event.getId());

                    String pdfFolder;
                    if (flightFolderChange.contains(event.getEventType())) {
                        pdfFolder = String.format("%s/%s", event.getProduct(), "BOOKING_SUCCESSFUL");
                        log.info("PDF is stored in folder 'flight/BOOKING_SUCCESSFUL'");
                    } else {
                        pdfFolder = String.format("%s/%s", event.getProduct(), event.getEventType());
                    }

                    String pdfUrl = pdfStorageService.uploadPdfToS3(pdfBytes, pdfFileName, pdfFolder);

                    if (pdfUrl == null || pdfUrl.isEmpty()) {
                        log.error("Failed to upload PDF to S3. Skipping WhatsApp notification.");
                    } else {
                        whatsappNotificationService.sendWhatsAppMessageWithPdf(
                                whatsappTemplateName,
                                recipientPhone,
                                firstName,
                                pdfUrl,
                                pdfUserName,
                                subject
                        );
                    }
                }
                emailTrigger.sendEmailWithAttachment(recipientEmail, null, subject, emailBody, pdfBytes, pdfUserName);
            } else {

                try {
                    emailTrigger.sendSimpleEmail(recipientEmail, ccEmail, subject, emailBody);
                } catch (Exception e) {
                    System.err.println("Failed to send email: " + e.getMessage());
                }

                try {
                    whatsappNotificationService.sendWhatsAppMessage(whatsappTemplateName, recipientPhone, firstName, null, null);
                } catch (Exception e) {
                    System.err.println("Failed to send WhatsApp message: " + e.getMessage());
                }
            }

        } catch (Exception e) {
            log.error("Error processing Kafka message: {}", e.getMessage(), e);
        }
    }


    private String handleTourEvent(EventDTO event, String recipientPhone) {
        String approvalStatus = ((String) event.getData().getOrDefault("approvalStatus", "IN_REVIEW")).toLowerCase();
        String role = ("approved".equals(approvalStatus) || "rejected".equals(approvalStatus))
                ? "admin"
                : "dmc_agent";

        String whatsappTemplateKey = event.getEventType().toLowerCase() + "_by_" + role + "_" + approvalStatus;
        String whatsappTemplateName = msg91PropertiesConfig.getTemplates().get(whatsappTemplateKey);

        if (whatsappTemplateName == null || whatsappTemplateName.isBlank()) {
            log.warn("No WhatsApp template found for key: {}", whatsappTemplateKey);
            return null;
        }

        List<String> paramKeys = whatsappUtils.getParamsForTemplate(whatsappTemplateKey);
        List<String> bodyValues = paramKeys.stream()
                .map(key -> event.getData().getOrDefault(key, "NA").toString())
                .toList();

        if ("approved".equals(approvalStatus) || "rejected".equals(approvalStatus)) {
            whatsappNotificationService.sendDynamicWhatsAppTemplate(
                    whatsappTemplateName,
                    msg91PropertiesConfig.getNamespace(),
                    List.of(recipientPhone),
                    bodyValues
            );
        } else {
            whatsappNotificationService.sendWhatsAppTemplate(
                    whatsappTemplateName,
                    msg91PropertiesConfig.getNamespace(),
                    List.of(recipientPhone),
                    bodyValues
            );
        }

        return whatsappTemplateKey;
    }

    private String getSubject(EventDTO event) {
        String subject;
        switch (event.getEventType()) {
            case BOOKING_SUCCESSFUL ->
                    subject = String.format("%s Booking Confirmation", convertToCamelCase(event.getProduct().name()));
            case CANCELLATION_SUCCESSFUL ->
                    subject = String.format("%s Cancellation Confirmation", convertToCamelCase(event.getProduct().name()));
            case BOOKING_FAILED ->
                    subject = String.format("%s Booking Failed", convertToCamelCase(event.getProduct().name()));
            case PORTAL_ACCESS_GRANTED ->
                    subject = String.format("%s Portal Access Granted", convertToCamelCase(event.getProduct().name()));
            case TOUR_UPDATED_BY_DMC ->
                    subject = String.format("Dmc details updated");
            case DMC_ACCOUNT_CREATED ->
                    subject = String.format("Dmc Creation");
            case DMC_ACCOUNT_UPDATED ->
                    subject = String.format("Dmc Details Updated");
            case PACKAGE_CREATED ->
                    subject = String.format("Tour and Package Created");
            case DMC_ADMIN_SUCCESSFUL_BOOKING ->
                    subject = String.format("New Package Booking Notification");
            case DMC_ACCOUNT_STATUS ->
                    subject = String.format("DMC Account Status");
            case PACKAGE_STATUS ->
                    subject = String.format("Tour Package Status");
            case RAISE_SUPPORT_TICKET ->
                    subject = String.format("Ticket - Pending State");
            case PARTIAL_CANCELLATION ->
                    subject = String.format("%s Partial Cancellation", convertToCamelCase(event.getProduct().name()));
            case BOOKING_SUCCESSFUL_TO_DMC ->
                    subject = String.format("Tour and Package booked successfully");
            case BOOKING_SUCCESSFUL_TO_ADMIN ->
                    subject = String.format("Tour and Package booked successfully");
            case ADMIN_CREATION_BY_SUPER_ADMIN ->
                    subject = String.format("Admin Account Created");
            default -> {
                log.warn("Unknown eventType received: {}", event.getEventType());
                //TODO: send email to fastayas technical team ..  that this has happened. send full event as json in the mail body.
                return null;
            }
        }
        return subject;
    }

    private String convertToCamelCase(String str) {
        if (str == null || str.isEmpty()) {
            return str;
        }
        return str.substring(0, 1).toUpperCase() + str.substring(1).toLowerCase();
    }

    private String generateEmailBody(Map<String, Object> model, String emailTemplate) throws Exception {
        Template template = freemarkerConfig.getTemplate(emailTemplate);
        return FreeMarkerTemplateUtils.processTemplateIntoString(template, model);
    }
}