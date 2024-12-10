package com.example.gestiionemployee;

import DAO.UserDAO;
import beans.UserBean;

import jakarta.servlet.ServletConfig;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import src.database.ConnectionDB;

import java.io.IOException;

@WebServlet("/loginServlet")
public class LoginServlet extends HttpServlet {
    private UserDAO userDAO;
    private ConnectionDB connectionDB;

    @Override
    public void init(ServletConfig config) throws ServletException {
        super.init(config);
        // Initialize the ConnectionDB and UserDAO
        connectionDB = new ConnectionDB();
        userDAO = new UserDAO(connectionDB);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // Set request encoding to handle special characters
        request.setCharacterEncoding("UTF-8");

        try {
            // Retrieve login parameters
            String username = request.getParameter("username");
            String password = request.getParameter("password");

            // Authenticate user
            UserBean user = userDAO.authenticateUser(username, password);

            if (user != null) {
                // Successful login - set user session
                HttpSession session = request.getSession();
                session.setAttribute("user", user);

                // Redirect based on the role
                if ("admin".equalsIgnoreCase(user.getRole())) {
                    response.sendRedirect(request.getContextPath() +"/dashboardAdmin");
                } else if ("user".equalsIgnoreCase(user.getRole())) {
                    //HttpSession session = request.getSession();
                    //session.setAttribute("matrucule", user.getMatrucule());
                    int matrucule = user.getMatricule();
                    response.sendRedirect(request.getContextPath() + "/dashboardEmployee?matrucule=" + matrucule);


                } else {
                    // Unknown role - redirect to a generic error page
                    response.sendRedirect("view/error.jsp?message=Unauthorized access");
                }
            } else {
                // Invalid login - redirect to login page with error message
                response.sendRedirect("index.jsp?error=Invalid username or password");
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("view/error.jsp?message=Login failed");
        }
    }

    @Override
    public void destroy() {
        // Close database connection if necessary

    }
}
