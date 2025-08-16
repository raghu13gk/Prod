package com.fastays.notification.common.controller;

import com.fastays.notification.common.CommonConsumer;
import com.fastays.notification.common.EventDTO;
import com.fasterxml.jackson.databind.ObjectMapper;
import lombok.RequiredArgsConstructor;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/book")
@RequiredArgsConstructor
public class TestController {

    private final CommonConsumer commonConsumer;
    private final ObjectMapper objectMapper;

    @PostMapping("/send-notification")
    public Object sendNotification(@RequestBody String jsonPayload) {
        try {
            EventDTO event = objectMapper.readValue(jsonPayload, EventDTO.class);
            commonConsumer.listen(jsonPayload);
            return event;
        } catch (Exception e) {
            return "Error processing notification: " + e.getMessage();
        }
    }
}