package com.fastays;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.cloud.client.discovery.EnableDiscoveryClient;
import org.springframework.context.annotation.Bean;
import org.springframework.kafka.annotation.EnableKafka;
import org.springframework.web.method.HandlerMethod;

import io.swagger.v3.oas.models.Operation;
import io.swagger.v3.oas.models.parameters.Parameter;
import io.swagger.v3.oas.models.media.StringSchema;
import org.springdoc.core.customizers.OperationCustomizer;


@EnableDiscoveryClient
@SpringBootApplication
@EnableKafka
public class NotificationApplication {

	public static void main(String[] args) {
		SpringApplication.run(NotificationApplication.class, args);
	}

	@Bean
	public OperationCustomizer customGlobalHeaders() {
		return (Operation operation, HandlerMethod handlerMethod) -> {
			// Add common headers
			operation.addParametersItem(createHeaderParameter("x-request-id", "Unique request identifier"));
			operation.addParametersItem(createHeaderParameter("x-user-id", "ID of the authenticated user"));
			operation.addParametersItem(createHeaderParameter("x-role", "User role"));
			return operation;
		};
	}

	private Parameter createHeaderParameter(String name, String description) {
		return new Parameter()
				.in("header")
				.name(name)
				.description(description)
				.schema(new StringSchema());
	}

}
