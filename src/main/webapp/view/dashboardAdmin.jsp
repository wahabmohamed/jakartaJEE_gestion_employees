<%@ page import="DAO.ConexionDB, src.modules.Employee, src.modules.FicheSalaire" %>
<%@ page import="java.util.List" %>
<%@ page import="src.database.ConnectionDB" %>
<!DOCTYPE html>
<html lang="fr"> <!-- Language set to French -->
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Tableau de Bord</title> <!-- Title in French -->
    <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-gray-100 text-gray-800">

<div class="container mx-auto p-6">
    <!-- Header Section -->
    <h1 class="text-3xl font-bold mb-4">Tableau de Bord</h1>

    <%
        // Initialize the connection
        ConnectionDB connectionDB = new ConnectionDB();
        ConexionDB dao = new ConexionDB(connectionDB);

        // Get the list of employees
        List<Employee> employees = dao.getAllEmployees();

        // Get the list of salary slips
        List<FicheSalaire> salaires = dao.getAllSalaires();
    %>

    <!-- Navigation Buttons -->
    <div class="mb-6">
        <button
                onclick="window.location.href='gestionEmployer.jsp'"
                class="px-6 py-2 bg-blue-500 text-white rounded hover:bg-blue-600">
            Gerer les Employes
        </button>
        <button
                onclick="window.location.href='gestionSalaire.jsp'"
                class="px-6 py-2 bg-green-500 text-white rounded hover:bg-green-600 ml-4">
            Gerer les Fiches de Salaire
        </button>
    </div>


</div>

</body>
</html>
