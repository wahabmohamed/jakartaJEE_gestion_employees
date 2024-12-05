<%@ page import="DAO.ConexionDB, src.modules.Employee" %>
<%@ page import="java.util.List" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Gestion des Employes</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <script>
        function openModal(modalId) {
            document.getElementById(modalId).classList.remove("hidden");
        }
        function closeModal(modalId) {
            document.getElementById(modalId).classList.add("hidden");
        }
    </script>
</head>
<body class="bg-gray-100 text-gray-800">
<div class="container mx-auto p-6">
    <h1 class="text-3xl font-bold mb-6">Gestion des Employes</h1>

    <%
        ConexionDB dao = new ConexionDB(new src.database.ConnectionDB());
        List<Employee> employees = dao.getAllEmployees();
    %>

    <!-- Employee Table -->
    <table class="table-auto w-full bg-white shadow-md rounded-lg mb-6">
        <thead>
        <tr class="bg-gray-200">
            <th class="px-4 py-2">Matricule</th>
            <th class="px-4 py-2">Nom</th>
            <th class="px-4 py-2">Prenom</th>
            <th class="px-4 py-2">Adresse</th>
            <th class="px-4 py-2">Actions</th>
        </tr>
        </thead>
        <tbody>
        <% for (Employee emp : employees) { %>
        <tr class="border-t">
            <td class="px-4 py-2"><%= emp.getMatrucule() %></td>
            <td class="px-4 py-2"><%= emp.getNom() %></td>
            <td class="px-4 py-2"><%= emp.getPrenom() %></td>
            <td class="px-4 py-2"><%= emp.getAddresse() %></td>
            <td class="px-4 py-2">
                <button onclick="openModal('updateModal<%= emp.getMatrucule() %>')" class="text-blue-600">Modifier</button>
                <button onclick="openModal('deleteModal<%= emp.getMatrucule() %>')" class="text-red-600">Supprimer</button>
            </td>
        </tr>

        <!-- Update Modal -->
        <div id="updateModal<%= emp.getMatrucule() %>" class="fixed inset-0 bg-black bg-opacity-50 hidden flex justify-center items-center">
            <div class="bg-white p-6 rounded shadow-lg w-96">
                <h2 class="text-xl font-bold mb-4">Modifier Employe</h2>
                <form action="<%= request.getContextPath() %>/EmployeeServlet" method="POST">
                    <input type="hidden" name="action" value="update">
                    <input type="hidden" name="matricule" value="<%= emp.getMatrucule() %>">
                    <label class="block mb-2">Nom:</label>
                    <input type="text" name="nom" value="<%= emp.getNom() %>" class="w-full mb-4 px-2 py-1 border rounded">
                    <label class="block mb-2">Prenom:</label>
                    <input type="text" name="prenom" value="<%= emp.getPrenom() %>" class="w-full mb-4 px-2 py-1 border rounded">
                    <label class="block mb-2">Adresse:</label>
                    <input type="text" name="adresse" value="<%= emp.getAddresse() %>" class="w-full mb-4 px-2 py-1 border rounded">
                    <button type="submit" class="bg-blue-600 text-white px-4 py-2 rounded">Enregistrer</button>
                    <button type="button" onclick="closeModal('updateModal<%= emp.getMatrucule() %>')" class="ml-2 px-4 py-2 border rounded">Annuler</button>
                </form>
            </div>
        </div>

        <!-- Delete Modal -->
        <div id="deleteModal<%= emp.getMatrucule() %>" class="fixed inset-0 bg-black bg-opacity-50 hidden flex justify-center items-center">
            <div class="bg-white p-6 rounded shadow-lg w-96">
                <h2 class="text-xl font-bold mb-4">Supprimer Employe</h2>
                <p>Êtes-vous sur de vouloir supprimer cet employe ?</p>
                <form action="<%= request.getContextPath() %>/EmployeeServlet" method="POST" class="mt-4">
                    <input type="hidden" name="action" value="delete">
                    <input type="hidden" name="matricule" value="<%= emp.getMatrucule() %>">
                    <button type="submit" class="bg-red-600 text-white px-4 py-2 rounded">Oui</button>
                    <button type="button" onclick="closeModal('deleteModal<%= emp.getMatrucule() %>')" class="ml-2 px-4 py-2 border rounded">Non</button>
                </form>
            </div>
        </div>
        <% } %>
        </tbody>
    </table>

    <!-- Add Employee Button -->
    <button onclick="openModal('addModal')" class="bg-green-600 text-white px-4 py-2 rounded">Ajouter Employe</button>

    <!-- Add Employee Modal -->
    <div id="addModal" class="fixed inset-0 bg-black bg-opacity-50 hidden flex justify-center items-center">
        <div class="bg-white p-6 rounded shadow-lg w-96">
            <h2 class="text-xl font-bold mb-4">Ajouter un Employe</h2>
            <form action="<%= request.getContextPath() %>/EmployeeServlet" method="POST">
                <input type="hidden" name="action" value="add">
                <label class="block mb-2">Matricule:</label>
                <input type="number" name="matricule" class="w-full mb-4 px-2 py-1 border rounded" required>
                <label class="block mb-2">Nom:</label>
                <input type="text" name="nom" class="w-full mb-4 px-2 py-1 border rounded">
                <label class="block mb-2">Prenom:</label>
                <input type="text" name="prenom" class="w-full mb-4 px-2 py-1 border rounded">
                <label class="block mb-2">Adresse:</label>
                <input type="text" name="adresse" class="w-full mb-4 px-2 py-1 border rounded">
                <button type="submit" class="bg-green-600 text-white px-4 py-2 rounded">Ajouter</button>
                <button type="button" onclick="closeModal('addModal')" class="ml-2 px-4 py-2 border rounded">Annuler</button>
            </form>
        </div>
    </div>
</div>
</body>
</html>
