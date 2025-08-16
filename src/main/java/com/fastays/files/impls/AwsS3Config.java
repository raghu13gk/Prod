package com.fastays.files.impls;

import lombok.Data;
import org.springframework.boot.context.properties.ConfigurationProperties;
import org.springframework.context.annotation.Configuration;

import java.util.Map;

@Data
@Configuration
@ConfigurationProperties(prefix = "aws.s3")
public class AwsS3Config {

    private Map<String, String> buckets; // Use-case name → bucket name
    private String defaultBucket;
    private String accessKey;
    private String secretKey;
    private String region;

}