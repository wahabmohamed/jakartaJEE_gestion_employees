package com.example.gestiionemployee;

import DAO.ConexionDB;
import src.database.ConnectionDB;
import src.modules.FicheSalaire;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.sql.Date;
import java.util.List;

@WebServlet("/SalaireServlet")
public class GestionSalaireServlet extends HttpServlet {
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
                    int numFiche = Integer.parseInt(request.getParameter("numFiche"));
                    Date dateFiche = Date.valueOf(request.getParameter("dateFiche"));
                    int nbHeures = Integer.parseInt(request.getParameter("nbHeures"));
                    double tauxHeure = Double.parseDouble(request.getParameter("tauxHeure"));
                    int for_employee = Integer.parseInt(request.getParameter("for_employee"));

                    double montantBrut = nbHeures * tauxHeure;
                    double taxes = montantBrut * 0.2; // Example tax rate
                    double montantNet = montantBrut - taxes;

                    FicheSalaire ficheSalaire = new FicheSalaire(numFiche, dateFiche, nbHeures, tauxHeure, montantBrut, taxes, montantNet, for_employee);
                    dao.addSalaire(ficheSalaire);
                    break;

                case "update":
                    numFiche = Integer.parseInt(request.getParameter("numFiche"));
                    dateFiche = Date.valueOf(request.getParameter("dateFiche"));
                    nbHeures = Integer.parseInt(request.getParameter("nbHeures"));
                    tauxHeure = Double.parseDouble(request.getParameter("tauxHeure"));
                    for_employee = Integer.parseInt(request.getParameter("for_employee"));

                    montantBrut = nbHeures * tauxHeure;
                    taxes = montantBrut * 0.2;
                    montantNet = montantBrut - taxes;

                    ficheSalaire = new FicheSalaire(numFiche, dateFiche, nbHeures, tauxHeure, montantBrut, taxes, montantNet, for_employee);
                    dao.addSalaire(ficheSalaire); // Replace with an update method in DAO
                    break;

                case "delete":
                    numFiche = Integer.parseInt(request.getParameter("numFiche"));
                    dao.removeEmployee(numFiche); // Replace with a remove method for salary
                    break;
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        response.sendRedirect("view/gestionSalaire.jsp");
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");

        if ("list".equals(action)) {
            try {
                List<FicheSalaire> salaires = dao.getAllSalaires();
                System.out.println("salaires liste in servlet "+salaires);
                request.setAttribute("salaireList", salaires);
                request.getRequestDispatcher("view/gestionSalaire.jsp").forward(request, response);
            } catch (Exception e) {
                e.printStackTrace();
                response.sendRedirect("view/error.jsp");
            }
        }
    }
}
