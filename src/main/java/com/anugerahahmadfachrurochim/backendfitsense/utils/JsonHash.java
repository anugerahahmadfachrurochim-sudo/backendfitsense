package com.anugerahahmadfachrurochim.backendfitsense.utils;

import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.util.ArrayList;
import java.util.HexFormat;
import java.util.List;
import java.util.TreeMap;

import tools.jackson.databind.JsonNode;
import tools.jackson.databind.ObjectMapper;
import tools.jackson.databind.node.ArrayNode;
import tools.jackson.databind.node.ObjectNode;

/**
 * Stable SHA-256 of canonical JSON: object keys sorted, arrays kept in order.
 */
public final class JsonHash {

    private JsonHash() {
    }

    public static String of(ObjectMapper mapper, Object value) {
        JsonNode canonical = canonicalize(mapper, mapper.valueToTree(value));
        String text = mapper.writeValueAsString(canonical);
        try {
            MessageDigest digest = MessageDigest.getInstance("SHA-256");
            return HexFormat.of().formatHex(digest.digest(text.getBytes(StandardCharsets.UTF_8)));
        } catch (NoSuchAlgorithmException exception) {
            throw new IllegalStateException(exception);
        }
    }

    private static JsonNode canonicalize(ObjectMapper mapper, JsonNode node) {
        if (node.isObject()) {
            TreeMap<String, JsonNode> sorted = new TreeMap<>();
            node.properties().forEach(entry -> sorted.put(entry.getKey(), entry.getValue()));
            ObjectNode result = mapper.createObjectNode();
            sorted.forEach((key, value) -> result.set(key, canonicalize(mapper, value)));
            return result;
        }
        if (node.isArray()) {
            ArrayNode result = mapper.createArrayNode();
            List<JsonNode> items = new ArrayList<>();
            node.forEach(items::add);
            for (JsonNode item : items) {
                result.add(canonicalize(mapper, item));
            }
            return result;
        }
        return node;
    }
}
