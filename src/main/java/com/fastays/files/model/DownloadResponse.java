package com.fastays.files.model;

import lombok.Builder;
import lombok.Getter;
import lombok.Setter;
import lombok.ToString;

@Getter
@Setter
@Builder
@ToString(exclude = "file")
public class DownloadResponse<F, T> {
    private F file;
    FileResponse<T> fileResponse;
}
