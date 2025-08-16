package com.fastays.notification.common;

import com.fasterxml.jackson.annotation.JsonIgnoreProperties;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.util.Map;

@Data
@NoArgsConstructor
@AllArgsConstructor
@JsonIgnoreProperties(ignoreUnknown = true)

public class EventDTO {
    private String id;
    private String eventType;
    private String source;
    private Product product;
    private Map<String, Object> data;
    private String emailAddress;
    private String phoneNumber;
    private String firstName;

}
