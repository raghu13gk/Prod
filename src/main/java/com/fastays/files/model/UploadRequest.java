package com.fastays.files.model;

import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;
import org.springframework.web.multipart.MultipartFile;

import java.io.File;
import java.util.Map;
import java.util.UUID;

@Getter
@Setter @NoArgsConstructor
public class UploadRequest {
    private String cabinet, uploadDir, fileId, contentType, fileName;
    private long sizeInBytes = 0l;
    private Map<String, Object> metadata;

    public UploadRequest(String cabinet, String uploadDir, String fileId, String contentType, String fileName, long sizeInBytes, Map<String, Object> metadata) {
        this.cabinet = cabinet;
        this.uploadDir = uploadDir;
        this.fileId = fileId;
        this.contentType = contentType;
        this.fileName = fileName;
        this.sizeInBytes = sizeInBytes;
        this.metadata = metadata;
    }

    public static UploadRequest decorate(UploadRequest uploadRequest, File file){
        uploadRequest = decorate(uploadRequest);
        if(null == uploadRequest.getFileName()){
            uploadRequest.setFileName(file.getName());
        }
        if(0l == uploadRequest.getSizeInBytes()){
            uploadRequest.setSizeInBytes(file.length());
        }
        return uploadRequest;
    }

    public static UploadRequest decorate(UploadRequest uploadRequest, MultipartFile file){
        uploadRequest = decorate(uploadRequest);
        if(null == uploadRequest.getFileName()){
            uploadRequest.setFileName(file.getOriginalFilename());
        }

        if(0l == uploadRequest.getSizeInBytes()){
            uploadRequest.setSizeInBytes(file.getSize());
        }
        return uploadRequest;
    }

    public static UploadRequest decorate(UploadRequest uploadRequest){
        if(null == uploadRequest){
            uploadRequest = UploadRequest.builder().build();
        }
        if(null == uploadRequest.getFileId()){
            uploadRequest.setFileId(UUID.randomUUID().toString().replace("-", ""));
        }
        if(null == uploadRequest.getUploadDir()){
            uploadRequest.setUploadDir("");
        }else{
            uploadRequest.setUploadDir(uploadRequest.getUploadDir().trim());
        }
        return uploadRequest;
    }

    public static UploadRequestBuilder builder() {
        return new UploadRequestBuilder();
    }

    public static class UploadRequestBuilder {
        private String cabinet;
        private String uploadDir;
        private String fileId;
        private String contentType;
        private String fileName;
        private long sizeInBytes;
        private Map<String, Object> metadata;

        public UploadRequestBuilder() {
            //Default constructor
        }

        public UploadRequestBuilder cabinet(String cabinet) {
            this.cabinet = cabinet;
            return this;
        }

        public UploadRequestBuilder uploadDir(String uploadDir) {
            this.uploadDir = uploadDir;
            return this;
        }

        public UploadRequestBuilder fileId(String fileId) {
            this.fileId = fileId;
            return this;
        }

        public UploadRequestBuilder contentType(String contentType) {
            this.contentType = contentType;
            return this;
        }

        public UploadRequestBuilder fileName(String fileName) {
            this.fileName = fileName;
            return this;
        }

        public UploadRequestBuilder sizeInBytes(long sizeInBytes) {
            this.sizeInBytes = sizeInBytes;
            return this;
        }

        public UploadRequestBuilder metadata(Map<String, Object> metadata) {
            this.metadata = metadata;
            return this;
        }

        public UploadRequest build() {
            return new UploadRequest(cabinet, uploadDir, fileId, contentType, fileName, sizeInBytes, metadata);
        }

        public String toString() {
            return "UploadRequest.UploadRequestBuilder(cabinet=" + this.cabinet + ", uploadDir=" + this.uploadDir + ", fileId=" + this.fileId + ", contentType=" + this.contentType + ", fileName=" + this.fileName + ", sizeInBytes=" + this.sizeInBytes + ", metadata=" + this.metadata + ")";
        }
    }
}
