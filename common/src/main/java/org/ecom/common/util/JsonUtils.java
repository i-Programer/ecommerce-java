package org.ecom.common.util;

import com.fasterxml.jackson.core.JsonProcessingException;
import com.fasterxml.jackson.core.type.TypeReference;
import com.fasterxml.jackson.databind.ObjectMapper;
import java.util.Collections;
import java.util.Map;

public final class JsonUtils {

    private JsonUtils() {
        // Prevent instantiation
    }

    public static Map<String, Object> toMap(ObjectMapper objectMapper, String jsonString) {
        if (jsonString == null || jsonString.isBlank()) {
            return Collections.emptyMap();
        }

        try {
            return objectMapper.readValue(jsonString, new TypeReference<>() {});
        } catch (JsonProcessingException e) {
            // Log warning here if needed
            return Collections.emptyMap();
        }
    }
}