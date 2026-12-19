package com.anugerahahmadfachrurochim.backendfitsense.middleware;

import com.anugerahahmadfachrurochim.backendfitsense.utils.LocaleSupport;
import jakarta.servlet.FilterChain;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

import org.springframework.core.annotation.Order;
import org.springframework.stereotype.Component;
import org.springframework.web.filter.OncePerRequestFilter;

/**
 * Resolves the active language once per request and stores it as an attribute.
 */
@Component
@Order(10)
public class LocaleMiddleware extends OncePerRequestFilter {

    @Override
    protected void doFilterInternal(
            HttpServletRequest request, HttpServletResponse response, FilterChain chain)
            throws ServletException, IOException {
        if (request.getAttribute(LocaleSupport.ATTRIBUTE) == null) {
            request.setAttribute(LocaleSupport.ATTRIBUTE, LocaleSupport.fromRequest(request));
        }
        chain.doFilter(request, response);
    }
}
