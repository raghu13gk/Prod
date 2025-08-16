package com.fastays.files.impls;

import jakarta.annotation.PostConstruct;
import lombok.Getter;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import software.amazon.awssdk.auth.credentials.AwsBasicCredentials;
import software.amazon.awssdk.auth.credentials.StaticCredentialsProvider;
import software.amazon.awssdk.regions.Region;
import software.amazon.awssdk.services.s3.S3Client;
import software.amazon.awssdk.services.s3.presigner.S3Presigner;

@Service
public class S3Service {

	@Getter
	S3Client client;
	@Getter
	private S3Presigner presigner;

	@Autowired AwsS3Config s3Config;


	@PostConstruct
	public void initS3Client() {
		client = S3Client.builder()
				.credentialsProvider(StaticCredentialsProvider.create(
						AwsBasicCredentials.create(s3Config.getAccessKey(), s3Config.getSecretKey())
				))
				.region(Region.of(s3Config.getRegion())).build();
		presigner = S3Presigner.builder().region(Region.of(s3Config.getRegion())).build();

	}
}