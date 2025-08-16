package com.fastays.files.impls;

import com.fastays.files.api.FileStorage;
import com.fastays.files.model.DownloadResponse;
import com.fastays.files.model.FileResponse;
import com.fastays.files.model.UploadRequest;
import lombok.Builder;
import lombok.Getter;
import lombok.ToString;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Component;
import org.springframework.web.multipart.MultipartFile;
import software.amazon.awssdk.core.ResponseInputStream;
import software.amazon.awssdk.services.s3.S3Client;
import software.amazon.awssdk.services.s3.model.*;
import software.amazon.awssdk.services.s3.presigner.model.GetObjectPresignRequest;
import software.amazon.awssdk.services.s3.presigner.model.PutObjectPresignRequest;

import java.io.File;
import java.io.FileInputStream;
import java.io.InputStream;
import java.time.Duration;
import java.util.HashMap;
import java.util.Map;
import java.util.Optional;

import static software.amazon.awssdk.core.sync.RequestBody.fromInputStream;

@Component
@Slf4j
public class AwsS3Storage implements FileStorage {

    @Autowired AwsS3Config s3Config;
    @Autowired S3Service s3Service;

    @Override
    public FileResponse<Object> upload(File file, UploadRequest fileUploadRequest) {
        try {
            return upload(new FileInputStream(file), UploadRequest.decorate(fileUploadRequest, file), false);
        }
        catch (Exception e) {
            throw new RuntimeException("", e);
        }
    }

    @Override
    public FileResponse<Object> upload(MultipartFile multipartFile, UploadRequest fileUploadRequest) {
        fileUploadRequest = UploadRequest.decorate(fileUploadRequest, multipartFile);
        try {
            return upload(multipartFile.getInputStream(), fileUploadRequest, true);
        } catch (Exception e) {
            throw new RuntimeException("", e);
        }
    }

    private BucketAndKey getBucketAndKey(UploadRequest req){
        String cabinet = req.getCabinet();
        String uploadDir = Optional.ofNullable(req.getUploadDir()).orElse("").trim();
        String fileId = req.getFileId();

        String key = uploadDir.isEmpty()
                ? fileId
                : (uploadDir.endsWith("/") ? uploadDir + fileId : uploadDir + "/" + fileId);
        return BucketAndKey.builder().bucket(getBucket(req.getCabinet())).key(key).build();
    }

    private String getBucket(String cabinet) {
        return s3Config.getBuckets().getOrDefault(cabinet, s3Config.getDefaultBucket());
    }

    private BucketAndKey getBucketAndKey(String cabinet, String fileId){
        return BucketAndKey.builder().bucket(getBucket(cabinet)).key(fileId).build();
    }

    @Getter @Builder @ToString
    private static class BucketAndKey{
        private String bucket, key;
    }

    public FileResponse<Object> upload(InputStream fileInputStream, UploadRequest req) {
    	return upload(fileInputStream, req, false);
    }

    private FileResponse<Object> upload(InputStream fileInputStream, UploadRequest req, boolean toDelete) {
        try {
            S3Client client = s3Service.getClient();
            var bucketAndKey = getBucketAndKey(req);
            PutObjectRequest putObjectRequest =  getPutObjectRequest(req, bucketAndKey);
            PutObjectResponse putObjectResponse = client.putObject(putObjectRequest, fromInputStream(fileInputStream, req.getSizeInBytes()));
            debugLog("UPLOAD", bucketAndKey, putObjectResponse);
            String s3Url = String.format("https://%s.s3.%s.amazonaws.com/%s",
                    bucketAndKey.getBucket(),
                    s3Config.getRegion(),
                    bucketAndKey.getKey());
            return FileResponse.<Object>builder()
                    .metadata(putObjectRequest.metadata())
                    .contentType(req.getContentType())
                    .fileId(putObjectRequest.key())
                    .fileName(req.getFileName())
                    .checksum(putObjectResponse.checksumSHA256())
                    .sizeInBytes(req.getSizeInBytes())
                    .additionalMetadata(s3Url)
                    .build();
        } catch (Exception e) {
            throw new RuntimeException("Failed to upload file", e);
        }
    }

    private PutObjectRequest getPutObjectRequest(UploadRequest req, BucketAndKey bucketAndKey){
        Map<String, String> metadata = new HashMap<>();
        metadata.put("fileName", req.getFileName());
        metadata.put("sizeInBytes", String.valueOf(req.getSizeInBytes()));
        if (null != req.getMetadata()) {
            req.getMetadata().forEach((k, v) -> metadata.put(String.valueOf(k), v.toString()));
        }
        return PutObjectRequest.builder()
                .key(bucketAndKey.getKey())
                .bucket(bucketAndKey.getBucket())
                .metadata(metadata)
                .contentType(req.getContentType())
                .build();
    }

    @Override
    public FileResponse<String> getUploadUrl(UploadRequest uploadRequest) {
        uploadRequest = UploadRequest.decorate(uploadRequest);
        var putObjectRequest = getPutObjectRequest(uploadRequest, getBucketAndKey(uploadRequest));
        var presignedRequest = PutObjectPresignRequest.builder()
                .signatureDuration(Duration.ofMinutes(10))
                .putObjectRequest(putObjectRequest)
                .build();
        return FileResponse.<String>builder()
                .additionalMetadata(s3Service.getPresigner().presignPutObject(presignedRequest).url().toString())
                .fileId(putObjectRequest.key())
                .build();
    }


    @Override
    public DownloadResponse<InputStream, Object> download(String fileId, String cabinet) {
        BucketAndKey bucketAndKey = getBucketAndKey(cabinet, fileId);
        ResponseInputStream<GetObjectResponse> responseInputStream = s3Service.getClient().getObject(GetObjectRequest.builder()
                        .bucket(bucketAndKey.getBucket()).key(bucketAndKey.getKey()).
                build());
        GetObjectResponse getObjectResponse = responseInputStream.response();
        Map<String, String> metadata = getObjectResponse.metadata();
        return DownloadResponse.<InputStream, Object>builder()
                .file(responseInputStream)
                .fileResponse(FileResponse.<Object>builder()
                        .fileId(fileId)
                        //.additionalMetadata(new Object())
                        .metadata(metadata)
                        .fileName((metadata.containsKey("filename") && metadata.get("filename") != null)
                                ? metadata.get("filename") : null)
                        .contentType(getObjectResponse.contentType())
                        .sizeInBytes(getObjectResponse.contentLength())
                        .build())
                .build();
    }

    @Override
    public  DownloadResponse<File, String> downloadUrl(String fileId, String cabinet) {
        var bucketAndKey = getBucketAndKey(cabinet, fileId);
        var presignedRequest = GetObjectPresignRequest.builder()
                    .signatureDuration(Duration.ofMinutes(10))
                    .getObjectRequest(req -> req.bucket(bucketAndKey.getBucket()).key(bucketAndKey.getKey()))
                    .build();
        return DownloadResponse.<File, String>builder()
                .fileResponse(FileResponse.<String>builder()
                        .additionalMetadata(s3Service.getPresigner().presignGetObject(presignedRequest).url().toString())
                        .fileId(fileId)
                        .build())
                .build();
    }

    private <T> void debugLog(String action, BucketAndKey bucketAndKey, S3Response s3Response) {
        log.debug(String.format("Action = '%s', bucketAndKey = '%s', response = %s", action, bucketAndKey, s3Response));
    }

    @Override
    public DownloadResponse<InputStream, Object> downloadFileAsInputStream(String fileId, String cabinet) {
    	BucketAndKey bucketAndKey = getBucketAndKey(cabinet, fileId);
        ResponseInputStream<GetObjectResponse> responseInputStream = s3Service.getClient().getObject(GetObjectRequest.builder()
                        .bucket(bucketAndKey.getBucket()).key(bucketAndKey.getKey()).
                build());
        GetObjectResponse getObjectResponse = responseInputStream.response();
        Map<String, String> metadata = getObjectResponse.metadata();
        return DownloadResponse.<InputStream, Object>builder()
                .file(responseInputStream)
                .fileResponse(FileResponse.<Object>builder()
                        .fileId(fileId)
                        //.additionalMetadata(new Object())
                        .metadata(metadata)
                        .fileName((metadata.containsKey("filename") && metadata.get("filename") != null)
                                ? metadata.get("filename") : null)
                        .contentType(getObjectResponse.contentType())
                        .sizeInBytes(getObjectResponse.contentLength())
                        .build())
                .build();
    }

    @Override
    public FileResponse<Object> delete(String fileId, String cabinet) {
        try {
            var bucketAndKey = getBucketAndKey(cabinet, fileId);
            S3Client client = s3Service.getClient();
            DeleteObjectRequest deleteObjectRequest =  DeleteObjectRequest.builder().bucket(bucketAndKey.getBucket()).key(bucketAndKey.getKey()).build();
            DeleteObjectResponse deleteObjectResponse = client.deleteObject(deleteObjectRequest);
            debugLog("DELETE", bucketAndKey, deleteObjectResponse);
            return FileResponse.builder().build();
        } catch (Exception e) {
            throw new RuntimeException("Failed to upload file", e);
        }
    }
}
