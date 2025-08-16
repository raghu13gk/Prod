package com.fastays.notification.common.service;


import com.fastays.files.api.FileStorage;
import com.fastays.files.api.utils.MockMultipartFile;
import com.fastays.files.model.UploadRequest;
import org.springframework.stereotype.Service;
import org.springframework.web.multipart.MultipartFile;

import java.io.ByteArrayInputStream;
import java.io.IOException;
import java.util.logging.Logger;

@Service
public class PdfStorageService {

    private static final Logger logger = Logger.getLogger(PdfStorageService.class.getName());

    private final FileStorage fileStorage;


    public PdfStorageService(FileStorage fileStorage) {
        this.fileStorage = fileStorage;
    }

    /**
     * Uploads a PDF file to S3 and returns the file URL.
     */
    public String uploadPdfToS3(byte[] pdfBytes, String fileName, String folderPath) {
        try {
            MultipartFile multipartFile = new MockMultipartFile(fileName, fileName, "application/pdf", new ByteArrayInputStream(pdfBytes));
            var fileResponse = fileStorage.upload(multipartFile, UploadRequest.builder()
                            .cabinet("event")
                            .uploadDir(folderPath)
                            .fileId(fileName)
                            .contentType(multipartFile.getContentType())
                    .build());
            return String.valueOf(fileResponse.getAdditionalMetadata());
        } catch (IOException e) {
            throw new RuntimeException(e);
        }
    }
}