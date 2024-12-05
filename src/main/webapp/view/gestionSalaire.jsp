<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="src.modules.FicheSalaire" %>
<%@ page import="DAO.ConexionDB" %>

<%
//    List<FicheSalaire> salaireList = (List<FicheSalaire>) request.getAttribute("salaireList");
//    System.out.println("salaire list in jsp:"+salaireList);
//    if (salaireList == null) {
//        salaireList = java.util.Collections.emptyList();
//    }

    ConexionDB dao = new ConexionDB(new src.database.ConnectionDB());
    List<FicheSalaire> salaireList = dao.getAllSalaires();
%>

<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Gestion des Fiches de Salaire</title>
    <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-gray-100 font-sans">
<div class="max-w-4xl mx-auto p-6 bg-white rounded-lg shadow-md mt-10">
    <h1 class="text-2xl font-bold text-gray-800 mb-6 text-center">Gestion des Fiches de Salaire</h1>

    <!-- Formulaire pour ajouter ou modifier une fiche -->
    <form action="<%= request.getContextPath() %>/SalaireServlet" method="post" class="space-y-4">
        <input type="hidden" name="action" value="add">
        <div>
            <label for="numFiche" class="block text-gray-700 font-medium">Numero de Fiche :</label>
            <input type="number" id="numFiche" name="numFiche" class="w-full border-gray-300 rounded-md shadow-sm" required>
        </div>
        <div>
            <label for="dateFiche" class="block text-gray-700 font-medium">Date :</label>
            <input type="date" id="dateFiche" name="dateFiche" class="w-full border-gray-300 rounded-md shadow-sm" required>
        </div>
        <div>
            <label for="nbHeures" class="block text-gray-700 font-medium">Nombre d'Heures :</label>
            <input type="number" id="nbHeures" name="nbHeures" class="w-full border-gray-300 rounded-md shadow-sm" required>
        </div>
        <div>
            <label for="tauxHeure" class="block text-gray-700 font-medium">Taux Horaire :</label>
            <input type="number" step="0.01" id="tauxHeure" name="tauxHeure" class="w-full border-gray-300 rounded-md shadow-sm" required>
        </div>
        <div>
            <label for="for_employee" class="block text-gray-700 font-medium">ID Employe :</label>
            <input type="number" id="for_employee" name="for_employee" class="w-full border-gray-300 rounded-md shadow-sm" required>
        </div>
        <button type="submit" class="px-4 py-2 bg-blue-500 text-white rounded-md shadow hover:bg-blue-600">Ajouter</button>
    </form>

    <!-- Liste des fiches de salaire -->
    <div class="mt-10">
        <h2 class="text-xl font-bold text-gray-800 mb-4">Liste des Fiches de Salaire</h2>
        <table class="table-auto w-full border-collapse border border-gray-300">
            <thead>
            <tr class="bg-gray-200">
                <th class="border border-gray-300 px-4 py-2">Numero</th>
                <th class="border border-gray-300 px-4 py-2">Date</th>
                <th class="border border-gray-300 px-4 py-2">Heures</th>
                <th class="border border-gray-300 px-4 py-2">Taux</th>
                <th class="border border-gray-300 px-4 py-2">Montant Brut</th>
                <th class="border border-gray-300 px-4 py-2">Taxes</th>
                <th class="border border-gray-300 px-4 py-2">Montant Net</th>
                <th class="border border-gray-300 px-4 py-2">Employe ID</th>
                <th class="border border-gray-300 px-4 py-2">Actions</th>
            </tr>
            </thead>
            <tbody>
            <% for (FicheSalaire salaire : salaireList) { %>
            <tr>
                <td class="border border-gray-300 px-4 py-2"><%= salaire.getNumFiche() %></td>
                <td class="border border-gray-300 px-4 py-2"><%= salaire.getDateFiche() %></td>
                <td class="border border-gray-300 px-4 py-2"><%= salaire.getNbHeures() %></td>
                <td class="border border-gray-300 px-4 py-2"><%= salaire.getTauxHeure() %></td>
                <td class="border border-gray-300 px-4 py-2"><%= salaire.getMontantBrut() %></td>
                <td class="border border-gray-300 px-4 py-2"><%= salaire.getTaxes() %></td>
                <td class="border border-gray-300 px-4 py-2"><%= salaire.getMontantNet() %></td>
                <td class="border border-gray-300 px-4 py-2"><%= salaire.getFor_employee() %></td>
                <td class="border border-gray-300 px-4 py-2">
                    <form action="<%= request.getContextPath() %>/SalaireServlet" method="post" style="display: inline;">
                        <input type="hidden" name="action" value="delete">
                        <input type="hidden" name="numFiche" value="<%= salaire.getNumFiche() %>">
                        <button type="submit" class="text-red-600 hover:underline">Supprimer</button>
                    </form>
                </td>
            </tr>
            <% } %>
            </tbody>
        </table>
    </div>
</div>
</body>
</html>