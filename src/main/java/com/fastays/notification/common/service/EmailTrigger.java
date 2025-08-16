package com.fastays.notification.common.service;

import com.amazonaws.services.simpleemail.AmazonSimpleEmailService;
import com.amazonaws.services.simpleemail.model.*;
import freemarker.template.Configuration;
import freemarker.template.Template;
import jakarta.mail.Session;
import jakarta.mail.internet.InternetAddress;
import jakarta.mail.internet.MimeBodyPart;
import jakarta.mail.internet.MimeMessage;
import jakarta.mail.internet.MimeMultipart;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.xhtmlrenderer.pdf.ITextRenderer;

import java.io.ByteArrayOutputStream;
import java.io.StringWriter;
import java.nio.ByteBuffer;
import java.util.Map;
import java.util.Properties;

@Slf4j
@Service
public class EmailTrigger {


    @Autowired
    private Configuration freemarkerConfig;

    @Autowired
    private AmazonSimpleEmailService amazonSES;


    public void sendEmailWithAttachment(String toEmail, String ccEmail, String subject, String emailBody, byte[] pdfBytes, String attachmentName) throws Exception {
        Properties props = new Properties();
        Session session = Session.getDefaultInstance(props);


        MimeMessage mimeMessage = new MimeMessage(session);
        mimeMessage.setFrom(new InternetAddress("info@fastays.com"));
        mimeMessage.setRecipients(MimeMessage.RecipientType.TO, InternetAddress.parse(toEmail));
        if (null != ccEmail && !ccEmail.isBlank()) {
            mimeMessage.setRecipients(MimeMessage.RecipientType.CC, InternetAddress.parse(toEmail));
        }
        mimeMessage.setSubject(subject);

        MimeBodyPart messageBodyPart = new MimeBodyPart();
        messageBodyPart.setContent(emailBody, "text/html");

        MimeBodyPart attachmentPart = new MimeBodyPart();
        attachmentPart.setFileName(attachmentName);
        attachmentPart.setContent(pdfBytes, "application/pdf");

        MimeMultipart multipart = new MimeMultipart();
        multipart.addBodyPart(messageBodyPart);
        multipart.addBodyPart(attachmentPart);

        mimeMessage.setContent(multipart);

        ByteArrayOutputStream outputStream = new ByteArrayOutputStream();
        mimeMessage.writeTo(outputStream);
        RawMessage rawMessage = new RawMessage(ByteBuffer.wrap(outputStream.toByteArray()));

        amazonSES.sendRawEmail(new SendRawEmailRequest().withRawMessage(rawMessage));

        log.info("Email sent successfully to: {}", toEmail);
    }

    public void sendSimpleEmail(String toEmail, String ccEmail, String subject, String body) {
        try {
            Destination destination = new Destination()
                    .withToAddresses(toEmail);

            // Add CC if provided
            if (ccEmail != null && !ccEmail.isEmpty()) {
                destination.withCcAddresses(ccEmail);
            }

            SendEmailRequest request = new SendEmailRequest()
                    .withDestination(destination) // <-- Use the constructed destination with CC
                    .withMessage(new Message()
                            .withBody(new Body().withHtml(new Content().withCharset("UTF-8").withData(body)))
                            .withSubject(new Content().withCharset("UTF-8").withData(subject)))
                    .withSource("info@fastays.com");

            amazonSES.sendEmail(request);
        } catch (Exception e) {
            log.error("Failed to send simple email to {}: {}", toEmail, e.getMessage(), e);
        }
    }

}
