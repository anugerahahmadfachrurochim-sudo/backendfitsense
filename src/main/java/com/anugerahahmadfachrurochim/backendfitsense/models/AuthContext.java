package com.anugerahahmadfachrurochim.backendfitsense.models;

/**
 * The verified caller, attached to the request by the Firebase filter.
 */
public record AuthContext(String uid, String email, Boolean emailVerified) {

    public static final String ATTRIBUTE = AuthContext.class.getName();

    public String requireUid() {
        return uid == null || uid.isBlank() ? "anonymous" : uid;
    }
}
