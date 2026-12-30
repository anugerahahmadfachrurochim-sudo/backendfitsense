package com.anugerahahmadfachrurochim.backendfitsense.services;

import com.anugerahahmadfachrurochim.backendfitsense.http.ApiException;
import com.anugerahahmadfachrurochim.backendfitsense.localization.Messages;
import com.anugerahahmadfachrurochim.backendfitsense.models.AuthContext;
import com.anugerahahmadfachrurochim.backendfitsense.models.WearLinkModels.ExchangeResponse;
import com.anugerahahmadfachrurochim.backendfitsense.models.WearLinkModels.LinkedDevice;
import com.anugerahahmadfachrurochim.backendfitsense.models.WearLinkModels.PairingCodeRecord;
import com.anugerahahmadfachrurochim.backendfitsense.models.WearLinkModels.PairingCodeResponse;
import com.anugerahahmadfachrurochim.backendfitsense.models.WearLinkModels.TokenIdentity;
import com.anugerahahmadfachrurochim.backendfitsense.repositories.WearLinkRepository;
import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.security.SecureRandom;
import java.time.Duration;
import java.time.Instant;
import java.util.ArrayDeque;
import java.util.Base64;
import java.util.Deque;
import java.util.HexFormat;
import java.util.List;
import java.util.Map;
import java.util.Optional;
import java.util.UUID;
import java.util.concurrent.ConcurrentHashMap;
import org.springframework.http.HttpStatus;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

@Service
public class WearLinkService {

    public static final String TOKEN_PREFIX = "fs_wear_";
    private static final Duration CODE_TTL = Duration.ofMinutes(10);
    private static final Duration RATE_WINDOW = Duration.ofMinutes(10);
    private static final int MAX_FAILED_ATTEMPTS = 10;

    private final WearLinkRepository repository;
    private final Messages messages;
    private final SecureRandom random = new SecureRandom();
    private final Map<String, Deque<Instant>> failedAttemptsByIp = new ConcurrentHashMap<>();

    public WearLinkService(WearLinkRepository repository, Messages messages) {
        this.repository = repository;
        this.messages = messages;
    }

    public static boolean isWearToken(String token) {
        return token != null && token.startsWith(TOKEN_PREFIX) && token.length() > TOKEN_PREFIX.length() + 16;
    }

    @Transactional
    public PairingCodeResponse createPairingCode(AuthContext auth, String displayName) {
        String uid = auth.requireUid();
        repository.deleteUnusedCodesForUser(uid);
        String code = String.format("%06d", random.nextInt(1_000_000));
        Instant expiresAt = Instant.now().plus(CODE_TTL);
        repository.insertCode(
                sha256Hex(code),
                uid,
                auth.email(),
                sanitize(displayName, 80),
                expiresAt);
        return new PairingCodeResponse(code, expiresAt.toString());
    }

    @Transactional
    public ExchangeResponse exchangePairingCode(
            String rawCode, String deviceName, String clientIp, String locale) {
        String ipKey = clientIp == null || clientIp.isBlank() ? "unknown" : clientIp;
        checkRateLimit(ipKey, locale);

        String normalized = rawCode == null ? "" : rawCode.replaceAll("\\s+", "");
        if (!normalized.matches("\\d{6}")) {
            recordFailure(ipKey);
            throw ApiException.validation("code", messages.get("validation_pairing_code_format", locale));
        }

        Optional<PairingCodeRecord> consumed = repository.consumeCode(sha256Hex(normalized));
        if (consumed.isEmpty()) {
            recordFailure(ipKey);
            throw new ApiException(
                    HttpStatus.BAD_REQUEST,
                    "INVALID_PAIRING_CODE",
                    messages.get("invalid_pairing_code", locale));
        }

        PairingCodeRecord owner = consumed.get();
        String rawToken = generateDeviceToken();
        String deviceId = "wear_" + UUID.randomUUID().toString().replace("-", "");
        LinkedDevice device = repository.insertDevice(
                deviceId,
                owner.uid(),
                owner.email(),
                owner.displayName(),
                sanitize(deviceName, 64),
                sha256Hex(rawToken));
        failedAttemptsByIp.remove(ipKey);
        return new ExchangeResponse(
                device.id(),
                rawToken,
                owner.uid(),
                owner.email(),
                owner.displayName());
    }

    public Optional<TokenIdentity> authenticateDeviceToken(String rawToken) {
        if (!isWearToken(rawToken)) {
            return Optional.empty();
        }
        return repository.authenticateTokenHash(sha256Hex(rawToken));
    }

    public List<LinkedDevice> listDevices(String uid) {
        return repository.listActiveDevices(uid);
    }

    public LinkedDevice revokeDevice(String uid, String id, String locale) {
        return repository.revokeDevice(uid, id)
                .orElseThrow(() -> ApiException.notFound(messages.get("not_found_wear_device", locale)));
    }

    public void revokeByToken(String rawToken, String locale) {
        if (!isWearToken(rawToken)) {
            throw ApiException.badRequest(messages.get("wear_unlink_token_only", locale));
        }
        repository.revokeByTokenHash(sha256Hex(rawToken));
    }

    private void checkRateLimit(String ipKey, String locale) {
        Deque<Instant> attempts = failedAttemptsByIp.get(ipKey);
        if (attempts == null) return;
        Instant cutoff = Instant.now().minus(RATE_WINDOW);
        synchronized (attempts) {
            while (!attempts.isEmpty() && attempts.peekFirst().isBefore(cutoff)) {
                attempts.removeFirst();
            }
            if (attempts.size() >= MAX_FAILED_ATTEMPTS) {
                throw new ApiException(
                        HttpStatus.TOO_MANY_REQUESTS,
                        "TOO_MANY_ATTEMPTS",
                        messages.get("too_many_pairing_attempts", locale));
            }
        }
    }

    private void recordFailure(String ipKey) {
        Deque<Instant> attempts = failedAttemptsByIp.computeIfAbsent(ipKey, k -> new ArrayDeque<>());
        Instant now = Instant.now();
        Instant cutoff = now.minus(RATE_WINDOW);
        synchronized (attempts) {
            while (!attempts.isEmpty() && attempts.peekFirst().isBefore(cutoff)) {
                attempts.removeFirst();
            }
            attempts.addLast(now);
        }
    }

    private String generateDeviceToken() {
        byte[] bytes = new byte[32];
        random.nextBytes(bytes);
        return TOKEN_PREFIX + Base64.getUrlEncoder().withoutPadding().encodeToString(bytes);
    }

    private static String sanitize(String value, int maxLength) {
        if (value == null) return "";
        String trimmed = value.trim();
        return trimmed.length() > maxLength ? trimmed.substring(0, maxLength) : trimmed;
    }

    public static String sha256Hex(String value) {
        try {
            MessageDigest digest = MessageDigest.getInstance("SHA-256");
            return HexFormat.of().formatHex(digest.digest(value.getBytes(StandardCharsets.UTF_8)));
        } catch (NoSuchAlgorithmException exception) {
            throw new IllegalStateException("SHA-256 unavailable", exception);
        }
    }
}
