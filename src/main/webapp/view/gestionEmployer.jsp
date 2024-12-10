<%@ page import="DAO.ConexionDB, src.modules.Employee" %>
<%@ page import="java.util.List" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Gestion des Employés</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <script>
        function openModal(modalId) {
            document.getElementById(modalId).classList.remove('hidden');
            document.getElementById(modalId).classList.add('flex');
        }
        function closeModal(modalId) {
            document.getElementById(modalId).classList.add('hidden');
            document.getElementById(modalId).classList.remove('flex');
        }
    </script>
</head>
<body class="bg-gradient-to-br from-gray-100 to-gray-200 min-h-screen">
<div class="container mx-auto px-4 py-8">
    <div class="bg-white shadow-2xl rounded-xl overflow-hidden">
        <div class="bg-blue-600 text-white p-6 flex justify-between items-center">
            <h1 class="text-3xl font-bold">Gestion des Employés</h1>
            <button onclick="openModal('addModal')" class="bg-green-500 hover:bg-green-600 transition-colors duration-300 text-white px-4 py-2 rounded-lg flex items-center">
                <svg xmlns="http://www.w3.org/2000/svg" class="h-5 w-5 mr-2" viewBox="0 0 20 20" fill="currentColor">
                    <path fill-rule="evenodd" d="M10 5a1 1 0 011 1v3h3a1 1 0 110 2h-3v3a1 1 0 11-2 0v-3H6a1 1 0 110-2h3V6a1 1 0 011-1z" clip-rule="evenodd" />
                </svg>
                Ajouter Employé
            </button>
        </div>

        <%
            ConexionDB dao = new ConexionDB(new src.database.ConnectionDB());
            List<Employee> employees = dao.getAllEmployees();
        %>

        <!-- Employee Table -->
        <div class="overflow-x-auto">
            <table class="w-full">
                <thead class="bg-gray-100 border-b">
                <tr>
                    <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Matricule</th>
                    <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Nom</th>
                    <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Prénom</th>
                    <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Adresse</th>
                    <th class="px-6 py-3 text-center text-xs font-medium text-gray-500 uppercase tracking-wider">Actions</th>
                </tr>
                </thead>
                <tbody class="bg-white divide-y divide-gray-200">
                <% for (Employee emp : employees) { %>
                <tr class="hover:bg-gray-50 transition-colors duration-200">
                    <td class="px-6 py-4 whitespace-nowrap"><%= emp.getMatrucule() %></td>
                    <td class="px-6 py-4 whitespace-nowrap"><%= emp.getNom() %></td>
                    <td class="px-6 py-4 whitespace-nowrap"><%= emp.getPrenom() %></td>
                    <td class="px-6 py-4 whitespace-nowrap"><%= emp.getAddresse() %></td>
                    <td class="px-6 py-4 whitespace-nowrap text-center">
                        <div class="flex justify-center space-x-2">
                            <button onclick="openModal('updateModal<%= emp.getMatrucule() %>')"
                                    class="text-blue-600 hover:text-blue-800 hover:bg-blue-100 p-2 rounded-full transition-all duration-300">
                                Modifier
                            </button>
                            <button onclick="openModal('deleteModal<%= emp.getMatrucule() %>')"
                                    class="text-red-600 hover:text-red-800 hover:bg-red-100 p-2 rounded-full transition-all duration-300">
                                Supprimer
                            </button>
                        </div>
                    </td>
                </tr>

                <!-- Update Modal -->
                <div id="updateModal<%= emp.getMatrucule() %>"
                     class="fixed inset-0 z-50 bg-black bg-opacity-50 hidden items-center justify-center">
                    <div class="bg-white rounded-xl shadow-2xl w-96 p-6 transform transition-all duration-300 scale-95 hover:scale-100">
                        <h2 class="text-2xl font-bold mb-6 text-gray-800">Modifier Employé</h2>
                        <form action="<%= request.getContextPath() %>/EmployeeServlet" method="POST">
                            <input type="hidden" name="action" value="update">
                            <input type="hidden" name="matricule" value="<%= emp.getMatrucule() %>">

                            <div class="space-y-4">
                                <div>
                                    <label class="block text-sm font-medium text-gray-700 mb-2">Nom:</label>
                                    <input type="text" name="nom" value="<%= emp.getNom() %>"
                                           class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500">
                                </div>
                                <div>
                                    <label class="block text-sm font-medium text-gray-700 mb-2">Prénom:</label>
                                    <input type="text" name="prenom" value="<%= emp.getPrenom() %>"
                                           class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500">
                                </div>
                                <div>
                                    <label class="block text-sm font-medium text-gray-700 mb-2">Adresse:</label>
                                    <input type="text" name="adresse" value="<%= emp.getAddresse() %>"
                                           class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500">
                                </div>
                            </div>

                            <div class="mt-6 flex justify-end space-x-2">
                                <button type="button"
                                        onclick="closeModal('updateModal<%= emp.getMatrucule() %>')"
                                        class="px-4 py-2 border border-gray-300 rounded-md text-gray-700 hover:bg-gray-100 transition-colors">
                                    Annuler
                                </button>
                                <button type="submit"
                                        class="px-4 py-2 bg-blue-600 text-white rounded-md hover:bg-blue-700 transition-colors">
                                    Enregistrer
                                </button>
                            </div>
                        </form>
                    </div>
                </div>

                <!-- Delete Modal -->
                <div id="deleteModal<%= emp.getMatrucule() %>"
                     class="fixed inset-0 z-50 bg-black bg-opacity-50 hidden items-center justify-center">
                    <div class="bg-white rounded-xl shadow-2xl w-96 p-6 text-center transform transition-all duration-300 scale-95 hover:scale-100">
                        <svg xmlns="http://www.w3.org/2000/svg" class="h-16 w-16 mx-auto mb-4 text-red-600" fill="none" viewBox="0 0 24 24" stroke="currentColor">
                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 9v2m0 4h.01m-6.938 4h13.856c1.54 0 2.502-1.667 1.732-3L13.732 4c-.77-1.333-2.694-1.333-3.464 0L3.34 16c-.77 1.333.192 3 1.732 3z" />
                        </svg>
                        <h2 class="text-2xl font-bold mb-4 text-gray-800">Supprimer Employé</h2>
                        <p class="text-gray-600 mb-6">Êtes-vous sûr de vouloir supprimer cet employé ?</p>
                        <form action="<%= request.getContextPath() %>/EmployeeServlet" method="POST" class="flex justify-center space-x-4">
                            <input type="hidden" name="action" value="delete">
                            <input type="hidden" name="matricule" value="<%= emp.getMatrucule() %>">
                            <button type="button"
                                    onclick="closeModal('deleteModal<%= emp.getMatrucule() %>')"
                                    class="px-4 py-2 border border-gray-300 rounded-md text-gray-700 hover:bg-gray-100 transition-colors">
                                Annuler
                            </button>
                            <button type="submit"
                                    class="px-4 py-2 bg-red-600 text-white rounded-md hover:bg-red-700 transition-colors">
                                Confirmer
                            </button>
                        </form>
                    </div>
                </div>
                <% } %>
                </tbody>
            </table>
        </div>
    </div>

    <!-- Add Employee Modal -->
    <div id="addModal" class="fixed inset-0 z-50 bg-black bg-opacity-50 hidden items-center justify-center">
        <div class="bg-white rounded-xl shadow-2xl w-96 p-6 transform transition-all duration-300 scale-95 hover:scale-100">
            <h2 class="text-2xl font-bold mb-6 text-gray-800">Ajouter un Employé</h2>
            <form action="<%= request.getContextPath() %>/EmployeeServlet" method="POST">
                <input type="hidden" name="action" value="add">
                <div class="space-y-4">
                    <div>
                        <label class="block text-sm font-medium text-gray-700 mb-2">Matricule:</label>
                        <input type="number" name="matricule"
                               class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500"
                               required>
                    </div>
                    <div>
                        <label class="block text-sm font-medium text-gray-700 mb-2">Nom:</label>
                        <input type="text" name="nom"
                               class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500">
                    </div>
                    <div>
                        <label class="block text-sm font-medium text-gray-700 mb-2">Prénom:</label>
                        <input type="text" name="prenom"
                               class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500">
                    </div>
                    <div>
                        <label class="block text-sm font-medium text-gray-700 mb-2">Adresse:</label>
                        <input type="text" name="adresse"
                               class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500">
                    </div>
                </div>

                <div class="mt-6 flex justify-end space-x-2">
                    <button type="button"
                            onclick="closeModal('addModal')"
                            class="px-4 py-2 border border-gray-300 rounded-md text-gray-700 hover:bg-gray-100 transition-colors">
                        Annuler
                    </button>
                    <button type="submit"
                            class="px-4 py-2 bg-green-600 text-white rounded-md hover:bg-green-700 transition-colors">
                        Ajouter
                    </button>
                </div>
            </form>
        </div>
    </div>
</div>
</body>
</html>