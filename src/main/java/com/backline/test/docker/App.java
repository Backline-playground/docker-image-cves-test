package com.backline.test.docker;

import com.fasterxml.jackson.databind.ObjectMapper;
import java.util.Map;

public class App {

    private static final ObjectMapper MAPPER = new ObjectMapper();

    public static void main(String[] args) throws Exception {
        String json = MAPPER.writeValueAsString(Map.of(
            "service", "docker-test",
            "status", "running",
            "version", "1.0.0"
        ));
        System.out.println(json);
    }
}
