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
                onclick="window.location.href='view/gestionEmployer.jsp'"
                class="px-6 py-2 bg-blue-500 text-white rounded hover:bg-blue-600">
            Gerer les Employes
        </button>
        <button
                onclick="window.location.href='view/gestionSalaire.jsp'"
                class="px-6 py-2 bg-green-500 text-white rounded hover:bg-green-600 ml-4">
            Gerer les Fiches de Salaire
        </button>
    </div>

    <!-- Display Employees -->
    <div class="mb-8">
        <h2 class="text-2xl font-semibold mb-4">Liste des Employes</h2>
        <table class="table-auto w-full bg-white shadow-md rounded-lg">
            <thead>
            <tr class="bg-gray-200">
                <th class="px-4 py-2">Matricule</th>
                <th class="px-4 py-2">Nom</th>
                <th class="px-4 py-2">Prenom</th>
                <th class="px-4 py-2">Adresse</th>
            </tr>
            </thead>
            <tbody>
            <% for (Employee emp : employees) { %>
            <tr class="border-t">
                <td class="px-4 py-2"><%= emp.getMatrucule() %></td>
                <td class="px-4 py-2"><%= emp.getNom() %></td>
                <td class="px-4 py-2"><%= emp.getPrenom() %></td>
                <td class="px-4 py-2"><%= emp.getAddresse() %></td>
            </tr>
            <% } %>
            </tbody>
        </table>
    </div>

    <!-- Display Salary Slips -->
    <div>
        <h2 class="text-2xl font-semibold mb-4">Liste des Fiches de Salaire</h2>
        <table class="table-auto w-full bg-white shadow-md rounded-lg">
            <thead>
            <tr class="bg-gray-200">
                <th class="px-4 py-2">Numero de Fiche</th>
                <th class="px-4 py-2">Date</th>
                <th class="px-4 py-2">Heures</th>
                <th class="px-4 py-2">Taux Horaire</th>
                <th class="px-4 py-2">Montant Brut</th>
                <th class="px-4 py-2">Taxes</th>
                <th class="px-4 py-2">Montant Net</th>
                <th class="px-4 py-2">Employe</th>
            </tr>
            </thead>
            <tbody>
            <% for (FicheSalaire fiche : salaires) { %>
            <tr class="border-t">
                <td class="px-4 py-2"><%= fiche.getNumFiche() %></td>
                <td class="px-4 py-2"><%= fiche.getDateFiche() %></td>
                <td class="px-4 py-2"><%= fiche.getNbHeures() %></td>
                <td class="px-4 py-2"><%= fiche.getTauxHeure() %></td>
                <td class="px-4 py-2"><%= fiche.getMontantBrut() %></td>
                <td class="px-4 py-2"><%= fiche.getTaxes() %></td>
                <td class="px-4 py-2"><%= fiche.getMontantNet() %></td>
                <td class="px-4 py-2"><%= fiche.getFor_employee() %></td>
            </tr>
            <% } %>
            </tbody>
        </table>
    </div>
</div>

</body>
</html>
