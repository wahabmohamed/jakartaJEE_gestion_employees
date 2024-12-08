package com.example.gestiionemployee;

import DAO.ConexionDB;
import src.database.ConnectionDB;
import src.modules.Employee;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/EmployeeServlet")
public class GestionEmployeeServlet extends HttpServlet {
    private ConexionDB dao;

    @Override
    public void init() throws ServletException {
        dao = new ConexionDB(new ConnectionDB());
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");
        if (action == null) return;

        try {
            switch (action) {
                case "add":

                    int matricule= Integer.parseInt(request.getParameter("matricule"));

                    String nom = request.getParameter("nom");
                    String prenom = request.getParameter("prenom");
                    String adresse = request.getParameter("adresse");
                    dao.addEmployee(new Employee(matricule, nom, prenom, adresse));
                    break;

                case "update":
                    int updateId = Integer.parseInt(request.getParameter("matricule"));
                    nom = request.getParameter("nom");
                    prenom = request.getParameter("prenom");
                    adresse = request.getParameter("adresse");
                    dao.updateEmployee(new Employee(updateId, nom, prenom, adresse), updateId);
                    break;

                case "delete":
                    int deleteId = Integer.parseInt(request.getParameter("matricule"));
                    dao.removeEmployee(deleteId);
                    break;
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        response.sendRedirect("view/gestionEmployer.jsp");
    }
}