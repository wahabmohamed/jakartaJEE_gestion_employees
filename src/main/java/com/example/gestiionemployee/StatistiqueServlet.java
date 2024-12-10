package com.example.gestiionemployee;

import DAO.ConexionDB;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import src.database.ConnectionDB;
import src.modules.Employee;
import src.modules.FicheSalaire;

import java.io.IOException;
import java.util.List;

@WebServlet("/dashboardAdmin")
public class StatistiqueServlet extends HttpServlet implements StatistiqueServletInterface{
    private ConexionDB dao;

    @Override
    public void init() throws ServletException {
        // Initialize database connection in servlet initialization
        ConnectionDB connectionDB = new ConnectionDB();
        this.dao = new ConexionDB(connectionDB);
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processStatistics(request, response);
    }

    @Override
    public void processStatistics(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            // Retrieve employees and salary slips
            List<Employee> employees = dao.getAllEmployees();
            List<FicheSalaire> salaires = dao.getAllSalaires();

            // Set attributes to be used in JSP
            request.setAttribute("employeeCount", employees.size());
            request.setAttribute("salaireCount", salaires.size());

            // Forward to the dashboard JSP
            request.getRequestDispatcher("view/dashboardAdmin.jsp").forward(request, response);
        } catch (Exception e) {
            // Log the error
            log("Error processing dashboard statistics", e);

            // Handle error - you might want to redirect to an error page
            response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR,
                    "Unable to load dashboard statistics");
        }
    }

}
