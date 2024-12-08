package com.example.gestiionemployee;

import DAO.UserDAO;
import beans.UserBean;
import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import src.database.ConnectionDB;

import java.io.IOException;
import java.net.URLEncoder;
import java.nio.charset.StandardCharsets;
import java.util.List;

@WebServlet("/GestionUserServlet")
public class GestionUserServlet extends HttpServlet {
    private UserDAO userDAO;

    @Override
    public void init() {
        ConnectionDB connectionDB = new ConnectionDB();
        userDAO = new UserDAO(connectionDB);
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        List<UserBean> users = userDAO.getAllUsers();
        request.setAttribute("users", users);
        RequestDispatcher dispatcher = request.getRequestDispatcher("view/gestionUser.jsp");
        dispatcher.forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws IOException {
        String action = request.getParameter("action");

        try {
            switch (action) {
                case "add":
                    addUser(request, response);
                    break;
                case "update":
                    updateUser(request, response);
                    break;
                case "delete":
                    deleteUser(request, response);
                    break;
                default:
                    response.sendRedirect("GestionUserServlet");
            }
        } catch (Exception e) {
            // General error handling
            String encodedMessage = URLEncoder.encode("Une erreur inattendue s'est produite", StandardCharsets.UTF_8);
            response.sendRedirect("GestionUserServlet?status=error&message=" + encodedMessage);
        }
    }

    private void addUser(HttpServletRequest request, HttpServletResponse response) throws IOException {
        UserBean user = new UserBean();
        user.setUsername(request.getParameter("username"));
        user.setEmail(request.getParameter("email"));
        user.setAge(Integer.parseInt(request.getParameter("age")));
        user.setAddress(request.getParameter("address"));
        user.setPassword("1234");
        user.setRole("user");
        user.setMatricule(Integer.parseInt(request.getParameter("matricule")));

        boolean added = userDAO.addUser(user);

        if (added) {
            String encodedMessage = URLEncoder.encode("Utilisateur ajouté avec succès", StandardCharsets.UTF_8);
            response.sendRedirect("GestionUserServlet?status=success&message=" + encodedMessage);
        } else {
            String encodedMessage = URLEncoder.encode("Erreur lors de l'ajout de l'utilisateur", StandardCharsets.UTF_8);
            response.sendRedirect("GestionUserServlet?status=error&message=" + encodedMessage);
        }
    }

    private void updateUser(HttpServletRequest request, HttpServletResponse response) throws IOException {
        UserBean user = new UserBean();
        user.setUserID(Integer.parseInt(request.getParameter("userID")));
        user.setUsername(request.getParameter("username"));
        user.setEmail(request.getParameter("email"));
        user.setAge(Integer.parseInt(request.getParameter("age")));
        user.setAddress(request.getParameter("address"));
        user.setMatricule(Integer.parseInt(request.getParameter("matricule")));

        boolean updated = userDAO.updateUser(user);

        if (updated) {
            String encodedMessage = URLEncoder.encode("Utilisateur mis à jour avec succès", StandardCharsets.UTF_8);
            response.sendRedirect("GestionUserServlet?status=success&message=" + encodedMessage);
        } else {
            String encodedMessage = URLEncoder.encode("Erreur lors de la mise à jour de l'utilisateur", StandardCharsets.UTF_8);
            response.sendRedirect("GestionUserServlet?status=error&message=" + encodedMessage);
        }
    }

    private void deleteUser(HttpServletRequest request, HttpServletResponse response) throws IOException {
        int userID = Integer.parseInt(request.getParameter("userID"));

        boolean deleted = userDAO.deleteUser(userID);

        if (deleted) {
            String encodedMessage = URLEncoder.encode("Utilisateur supprimé avec succès", StandardCharsets.UTF_8);
            response.sendRedirect("GestionUserServlet?status=success&message=" + encodedMessage);
        } else {
            String encodedMessage = URLEncoder.encode("Erreur lors de la suppression de l'utilisateur", StandardCharsets.UTF_8);
            response.sendRedirect("GestionUserServlet?status=error&message=" + encodedMessage);
        }
    }
}