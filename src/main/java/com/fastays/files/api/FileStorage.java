package com.fastays.files.api;

import com.fastays.files.api.utils.MockMultipartFile;
import com.fastays.files.model.DownloadResponse;
import com.fastays.files.model.FileResponse;
import com.fastays.files.model.UploadRequest;
import lazydevs.mapper.utils.reflection.InitDTO;
import lazydevs.mapper.utils.reflection.ReflectionUtils;
import org.springframework.web.multipart.MultipartFile;

import java.io.File;
import java.io.InputStream;
import java.nio.file.Files;

public interface FileStorage {

    static FileStorage getInstance(InitDTO initDTO){
        return ReflectionUtils.getInterfaceReference(initDTO, FileStorage.class);
    }

    <O> FileResponse<O> upload(File file, UploadRequest uploadRequest);

    <O> FileResponse<O> upload(InputStream file, UploadRequest uploadRequest);

    FileResponse<String> getUploadUrl(UploadRequest uploadRequest);
    <O> FileResponse<O> upload(MultipartFile file, UploadRequest uploadRequest);



    <T> DownloadResponse<File, T> download(String fileId, String cabinet);

    DownloadResponse<File, String> downloadUrl(String fileId, String cabinet);

    <T> DownloadResponse<InputStream, T> downloadFileAsInputStream(String fileId, String cabinet);



    <T> FileResponse<T> delete(String fileId, String cabinet);

    default MultipartFile convertToMultipartFile(File file) {
        try {
            return new MockMultipartFile(file.getName(), file.getName(), null, Files.readAllBytes(file.toPath()));
        }catch (Exception e){
            throw new RuntimeException(e);
        }
    }


}
