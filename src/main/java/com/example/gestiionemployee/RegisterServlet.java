package com.example.gestiionemployee;

import DAO.UserDAO;
import beans.UserBean;

import jakarta.servlet.ServletConfig;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import src.database.ConnectionDB;

import java.io.IOException;

@WebServlet("/registerServlet")
public class RegisterServlet extends HttpServlet {
    private UserDAO userDAO;
    private ConnectionDB connectionDB;

    @Override
    public void init(ServletConfig config) throws ServletException {
        super.init(config);
        // Initialize the ConnectionDB and UserDAO
        connectionDB = new ConnectionDB(); // Ensure proper initialization
        userDAO = new UserDAO(connectionDB);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // Set request encoding to handle special characters
        request.setCharacterEncoding("UTF-8");

        try {
            // Extract parameters from the form
            String username = request.getParameter("username");
            String email = request.getParameter("email");
            int age = Integer.parseInt(request.getParameter("age"));
            String password = request.getParameter("password");
            String address = request.getParameter("address");

            // Create a UserBean object and populate it
            UserBean user = new UserBean();
            user.setUsername(username);
            user.setEmail(email);
            user.setAge(age);
            user.setPassword(password);
            user.setAddress(address);

            // Attempt to add the user to the database
            boolean isAdded = userDAO.addUser(user);

            // Redirect to success or failure page
            if (isAdded) {
                // Redirect to a success page (e.g., a welcome page or login page)
                response.sendRedirect("view/success.jsp");
            } else {
                // Redirect to an error page
                response.sendRedirect("view/error.jsp");
            }
        } catch (NumberFormatException e) {
            // Handle invalid age input
            response.sendRedirect("view/error.jsp?message=Invalid age format");
        } catch (Exception e) {
            // Handle any other unexpected errors
            e.printStackTrace();
            response.sendRedirect("view/error.jsp?message=Registration failed");
        }
    }

    @Override
    public void destroy() {
        // Close database connection if needed

    }
}