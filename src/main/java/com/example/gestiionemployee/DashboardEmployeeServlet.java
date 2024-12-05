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
import src.modules.Employee;
import src.modules.FicheSalaire;

import java.io.IOException;
import java.util.List;

@WebServlet("/dashboardEmployee")
public class DashboardEmployeeServlet extends HttpServlet {
    private UserDAO userDAO;

    @Override
    public void init(ServletConfig config) throws ServletException {
        super.init(config);
        ConnectionDB connectionDB = new ConnectionDB();
        userDAO = new UserDAO(connectionDB);
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException, IOException {
//        HttpSession session = request.getSession(false);
//        System.out.println("Session: " + session);
//        System.out.println("User: " + (session != null ? session.getAttribute("user") : "Session is null"));
        String matruculeParam = request.getParameter("matrucule");

        if (matruculeParam != null) {
            //UserBean user = (UserBean) session.getAttribute("user");
            int matrucule = Integer.parseInt(matruculeParam); // Parse matrucule to int
            //int matrucule = user.getMatrucule();



            Employee employee = userDAO.getEmployeeDetails(matrucule);
            System.out.println("Employee from DashboardEmployeeServlet: " + employee);





            if (employee != null) {
                // Fetch salary slips
                List<FicheSalaire> fichesSalaire = userDAO.getFichesSalaireByEmployee(matrucule);
                // Pass the employee data to the JSP
                request.setAttribute("employee", employee);
                request.setAttribute("fichesSalaire", fichesSalaire);
                // Forward the request to the dashboard JSP
                request.getRequestDispatcher("view/dashboardEmployee.jsp").forward(request, response);
            } else {
                response.sendRedirect("view/error.jsp?message=Employee not found");
            }
        } else {
            response.sendRedirect("index.jsp");
        }
    }
}
