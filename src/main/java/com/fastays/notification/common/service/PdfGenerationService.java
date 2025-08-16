package com.fastays.notification.common.service;

import freemarker.template.Configuration;
import freemarker.template.Template;
import org.xhtmlrenderer.pdf.ITextRenderer;
import org.springframework.stereotype.Service;

import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.StringWriter;
import java.util.Map;

@Service
public class PdfGenerationService {

    private final Configuration freemarkerConfig;

    public PdfGenerationService(Configuration freemarkerConfig) {
        this.freemarkerConfig = freemarkerConfig;
    }

    /**
     * Generates a PDF based on the given model and template name.
     *
     * @param model           Data model for the PDF
     * @param pdfTemplateName Name of the FreeMarker template file
     * @return byte[] representing the generated PDF
     * @throws Exception if template processing or PDF generation fails
     */
    public byte[] generatePdf(Map<String, Object> model, String pdfTemplateName) throws Exception {
        System.out.println("Generating PDF using template: " + pdfTemplateName);

        // Process the FreeMarker template
        Template pdfTemplate = freemarkerConfig.getTemplate(pdfTemplateName);
        StringWriter writer = new StringWriter();
        pdfTemplate.process(model, writer);

        // Use iTextRenderer to generate PDF from processed HTML string
        try (ByteArrayOutputStream outputStream = new ByteArrayOutputStream()) {
            ITextRenderer renderer = new ITextRenderer();
            renderer.setDocumentFromString(writer.toString(), new File("src/main/resources/static").toURI().toString());
            renderer.layout();
            renderer.createPDF(outputStream);
            return outputStream.toByteArray();
        }
    }

}