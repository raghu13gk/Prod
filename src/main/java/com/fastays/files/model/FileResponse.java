package com.fastays.files.model;


import lombok.Builder;
import lombok.Getter;
import lombok.Setter;
import lombok.ToString;

import java.util.Map;

@Getter
@Setter
@ToString
@Builder
public class FileResponse<T> {
    protected final String fileId, version, fileName, checksum;
    protected final String contentType;
    protected final long sizeInBytes;
    protected final T additionalMetadata;
    protected final Map<String, String> metadata;

}
