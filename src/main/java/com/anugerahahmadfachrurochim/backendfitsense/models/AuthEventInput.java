package com.anugerahahmadfachrurochim.backendfitsense.models;

/** Request body for POST /api/auth-events. */
public record AuthEventInput(String event, String email, String displayName) {}
