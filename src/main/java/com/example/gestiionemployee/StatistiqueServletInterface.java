package com.example.gestiionemployee;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

public interface StatistiqueServletInterface {
    /**
     * Handles the retrieval and processing of dashboard statistics
     *
     * @param request HTTP request object
     * @param response HTTP response object
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an input/output error occurs
     */
    void processStatistics(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException;
}
