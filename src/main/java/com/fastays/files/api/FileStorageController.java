package com.fastays.files.api;

import com.fastays.files.model.DownloadResponse;
import com.fastays.files.model.FileResponse;
import com.fastays.files.model.UploadRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.validation.Valid;
import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.Positive;
import lazydevs.mapper.utils.SerDe;
import lombok.Getter;
import lombok.Setter;
import lombok.SneakyThrows;
import lombok.ToString;
import lombok.extern.slf4j.Slf4j;
import org.apache.tomcat.util.http.fileupload.IOUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.autoconfigure.condition.ConditionalOnProperty;
import org.springframework.http.HttpHeaders;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.multipart.MultipartFile;

import java.io.File;
import java.io.FileInputStream;
import java.io.InputStream;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;

import static org.springframework.http.HttpStatus.OK;
import static org.springframework.http.MediaType.MULTIPART_FORM_DATA_VALUE;

/**
 * @author Abhijeet Rai
 */
@Slf4j
@RestController
@RequestMapping("/file")
@ConditionalOnProperty(name = "files.enabled", havingValue = "true", matchIfMissing = true)
public class FileStorageController {
    @Setter
    //@Autowired(required = false) private MultiTenantFileStorage multiTenantFileStorage;
    @Autowired(required = false) private FileStorage multiTenantFileStorage;

    @PostMapping(consumes = MULTIPART_FORM_DATA_VALUE)
    public ResponseEntity<FileResponse> upload(@RequestPart(value = "file") MultipartFile file,
                                               @RequestPart(value = "uploadRequest") @NotNull String uploadRequestAsJson){
        var uploadRequest = SerDe.JSON.deserialize(uploadRequestAsJson, UploadRequest.class);
        return ResponseEntity.status(HttpStatus.CREATED).body(multiTenantFileStorage.upload(file, uploadRequest));
    }

    public FileResponse upload(InputStream inputStream, @NotNull UploadRequest uploadRequest){
        return multiTenantFileStorage.upload(inputStream, uploadRequest);
    }
    public FileResponse upload(MultipartFile multipartFile, @NotNull UploadRequest uploadRequest){
        FileResponse<Object> uploadResponse = multiTenantFileStorage.upload(multipartFile, uploadRequest);
        return uploadResponse;
    }

    @GetMapping("/downloadUrl")
    public Map<String, String> downloadUrl(@RequestParam("fileId") String fileId,
                                           @RequestParam(value = "cabinet", required = false) String cabinet){
        FileResponse<String> fileResponse = multiTenantFileStorage.downloadUrl(fileId, cabinet).getFileResponse();
        return Map.of("url", fileResponse.getAdditionalMetadata(), "fileId", fileResponse.getFileId());
    }

	@PostMapping("/downloadUrls")
	public List<Map<String, String>> downloadUrlBulk(@RequestBody List<String> fileIds,
                                                     @RequestParam(value = "cabinet", required = false) String cabinet) {
        List<Map<String, String>> downloadURLS = new ArrayList<>();
		var downloadResponses = downloadUrls(fileIds, cabinet);
		downloadResponses.forEach(downloadResponse -> {
			var fileResponse = downloadResponse.getFileResponse();
			downloadURLS.add(Map.of("url", fileResponse.getAdditionalMetadata(), "fileId", fileResponse.getFileId()));
		});
		return downloadURLS;
	}

	@PostMapping("/uploadUrls")
	public List<Map<String, String>> uploadUrlBulk(@RequestBody List<UploadSignedUrlRequest> uploadRequests) {
        List<Map<String, String>> uploadURLS = new ArrayList<>();
		var fileResponses = getUploadUrls(uploadRequests.stream().map(req-> req.getUploadRequest()).toList());
		fileResponses.forEach(fileResponse -> {
			uploadURLS.add(Map.of("url", fileResponse.getAdditionalMetadata(), "fileId", fileResponse.getFileId()));
		});
		return uploadURLS;
	}

    @PostMapping("/uploadUrl")
    public Map<String, String> uploadUrl(@RequestBody @Valid UploadSignedUrlRequest uploadRequest) {
        FileResponse<String> fileResponse = multiTenantFileStorage.getUploadUrl(uploadRequest.getUploadRequest());
        return Map.of("url", fileResponse.getAdditionalMetadata());
    }

    @Getter @Setter @ToString
    public static class UploadSignedUrlRequest{
        private String uploadDir;
        @NotNull private String fileId;
        @NotNull private String contentType;
        @NotNull private String fileName;
        @NotNull @Positive private long sizeInBytes = 0l;

       private UploadRequest getUploadRequest(){
            return UploadRequest.builder()
                    .contentType(contentType)
                    .uploadDir(uploadDir)
                    .fileName(fileName)
                    .fileId(fileId)
                    .sizeInBytes(sizeInBytes)
                    .build();
        }
    }

    @SneakyThrows
    @GetMapping
    public void download(@RequestParam(value = "fileId") String fileId,
                         @RequestParam(value = "cabinet", required = false) String cabinet,
                         HttpServletResponse response) {
        DownloadResponse downloadResponse = multiTenantFileStorage.download(fileId,cabinet);
        Object fileObj = downloadResponse.getFile();
        response.setHeader(HttpHeaders.CONTENT_DISPOSITION, "attachment; filename=\"" + downloadResponse.getFileResponse().getFileName() + "\"");
        response.setHeader(HttpHeaders.CONTENT_TYPE, downloadResponse.getFileResponse().getContentType());
        InputStream inputStream = null;
        try {
            if (fileObj instanceof InputStream) {
                inputStream = (InputStream) fileObj;
            } else if (fileObj instanceof File) {
                inputStream = new FileInputStream((File) fileObj);
            }
            IOUtils.copy(inputStream, response.getOutputStream());
        } finally {
            if (inputStream != null) {
                inputStream.close();
            }
        }
    }

    @DeleteMapping
    public ResponseEntity<FileResponse> delete(@RequestParam(value = "fileId") String fileId,
                                               @RequestParam(value = "cabinet", required = false) String cabinet) {
        return ResponseEntity.status(OK).body(multiTenantFileStorage.delete(fileId,cabinet));
    }


    private List<DownloadResponse<File, String>> downloadUrls(List<String> fileIds, String cabinet) {
        return fileIds.parallelStream().map(fileId -> multiTenantFileStorage.downloadUrl(fileId, cabinet)).toList();
    }

    private List<FileResponse<String>> getUploadUrls(List<UploadRequest> uploadRequests) {
        return uploadRequests.parallelStream().map(uploadRequest-> multiTenantFileStorage.getUploadUrl(uploadRequest)).toList();
    }
}
