<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="src.modules.FicheSalaire" %>
<%@ page import="DAO.ConexionDB" %>

<%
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
    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
</head>
<body class="bg-gradient-to-br from-gray-100 to-gray-200 min-h-screen flex items-center justify-center py-12 px-4 sm:px-6 lg:px-8">
<div class="w-full max-w-6xl space-y-8 bg-white shadow-2xl rounded-xl overflow-hidden">
    <div class="bg-blue-600 text-white p-6">
        <h1 class="text-3xl font-extrabold text-center tracking-tight">Gestion des Fiches de Salaire</h1>
    </div>

    <div class="px-8 py-6">
        <!-- Formulaire pour ajouter ou modifier une fiche -->
        <form action="<%= request.getContextPath() %>/SalaireServlet" method="post"
              class="grid grid-cols-1 md:grid-cols-2 gap-6 bg-gray-50 p-6 rounded-lg shadow-inner">
            <input type="hidden" name="action" value="add">

            <!-- Improved Input Fields -->
            <div class="relative group">
                <label for="numFiche" class="block text-sm font-medium text-gray-700 mb-1">Numero de Fiche</label>
                <div class="relative">
                    <input type="number" id="numFiche" name="numFiche"
                           class="w-full px-3 py-2 border border-gray-300 rounded-md
                                      focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-blue-500
                                      transition duration-300
                                      group-hover:border-gray-400"
                           required placeholder="Entrez le numéro de fiche">
                    <div class="absolute inset-y-0 right-0 pr-3 flex items-center pointer-events-none">
                        <svg class="h-5 w-5 text-gray-400" fill="currentColor" viewBox="0 0 20 20">
                            <path fill-rule="evenodd" d="M10 18a8 8 0 100-16 8 8 0 000 16zm1-11a1 1 0 10-2 0v2H7a1 1 0 100 2h2v2a1 1 0 102 0v-2h2a1 1 0 100-2h-2V7z" clip-rule="evenodd" />
                        </svg>
                    </div>
                </div>
            </div>

            <div class="relative group">
                <label for="dateFiche" class="block text-sm font-medium text-gray-700 mb-1">Date</label>
                <input type="date" id="dateFiche" name="dateFiche"
                       class="w-full px-3 py-2 border border-gray-300 rounded-md
                                  focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-blue-500
                                  transition duration-300
                                  group-hover:border-gray-400"
                       required>
            </div>

            <div class="relative group">
                <label for="nbHeures" class="block text-sm font-medium text-gray-700 mb-1">Nombre d'Heures</label>
                <input type="number" id="nbHeures" name="nbHeures"
                       class="w-full px-3 py-2 border border-gray-300 rounded-md
                                  focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-blue-500
                                  transition duration-300
                                  group-hover:border-gray-400"
                       required placeholder="Heures travaillées">
            </div>

            <div class="relative group">
                <label for="tauxHeure" class="block text-sm font-medium text-gray-700 mb-1">Taux Horaire</label>
                <input type="number" step="0.01" id="tauxHeure" name="tauxHeure"
                       class="w-full px-3 py-2 border border-gray-300 rounded-md
                                  focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-blue-500
                                  transition duration-300
                                  group-hover:border-gray-400"
                       required placeholder="Taux par heure">
            </div>

            <div class="relative group md:col-span-2">
                <label for="for_employee" class="block text-sm font-medium text-gray-700 mb-1">ID Employé</label>
                <input type="number" id="for_employee" name="for_employee"
                       class="w-full px-3 py-2 border border-gray-300 rounded-md
                                  focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-blue-500
                                  transition duration-300
                                  group-hover:border-gray-400"
                       required placeholder="ID de l'employé">
            </div>

            <div class="md:col-span-2 flex justify-center">
                <button type="submit"
                        class="w-full md:w-auto px-6 py-3 bg-blue-600 text-white font-semibold
                                   rounded-lg hover:bg-blue-700 focus:outline-none
                                   focus:ring-2 focus:ring-blue-500 focus:ring-offset-2
                                   transition duration-200 transform hover:scale-105 active:scale-95">
                    Ajouter une Fiche de Salaire
                </button>
            </div>
        </form>

        <!-- Liste des fiches de salaire -->
        <div class="mt-10">
            <h2 class="text-2xl font-bold text-gray-800 mb-6 text-center">Liste des Fiches de Salaire</h2>
            <div class="overflow-x-auto">
                <table class="min-w-full divide-y divide-gray-200 shadow-sm rounded-lg overflow-hidden">
                    <thead class="bg-gray-50">
                    <tr>
                        <th class="px-4 py-3 text-left text-xs font-semibold text-gray-600 uppercase tracking-wider">Numero</th>
                        <th class="px-4 py-3 text-left text-xs font-semibold text-gray-600 uppercase tracking-wider">Date</th>
                        <th class="px-4 py-3 text-left text-xs font-semibold text-gray-600 uppercase tracking-wider">Heures</th>
                        <th class="px-4 py-3 text-left text-xs font-semibold text-gray-600 uppercase tracking-wider">Taux</th>
                        <th class="px-4 py-3 text-left text-xs font-semibold text-gray-600 uppercase tracking-wider">Montant Brut</th>
                        <th class="px-4 py-3 text-left text-xs font-semibold text-gray-600 uppercase tracking-wider">Taxes</th>
                        <th class="px-4 py-3 text-left text-xs font-semibold text-gray-600 uppercase tracking-wider">Montant Net</th>
                        <th class="px-4 py-3 text-left text-xs font-semibold text-gray-600 uppercase tracking-wider">Employe ID</th>
                        <th class="px-4 py-3 text-left text-xs font-semibold text-gray-600 uppercase tracking-wider">Actions</th>
                    </tr>
                    </thead>
                    <tbody class="bg-white divide-y divide-gray-200">
                    <% for (FicheSalaire salaire : salaireList) { %>
                    <tr class="hover:bg-gray-50 transition duration-150 ease-in-out">
                        <td class="px-4 py-3 whitespace-nowrap text-sm text-gray-700"><%= salaire.getNumFiche() %></td>
                        <td class="px-4 py-3 whitespace-nowrap text-sm text-gray-700"><%= salaire.getDateFiche() %></td>
                        <td class="px-4 py-3 whitespace-nowrap text-sm text-gray-700"><%= salaire.getNbHeures() %></td>
                        <td class="px-4 py-3 whitespace-nowrap text-sm text-gray-700"><%= salaire.getTauxHeure() %></td>
                        <td class="px-4 py-3 whitespace-nowrap text-sm text-gray-700"><%= salaire.getMontantBrut() %></td>
                        <td class="px-4 py-3 whitespace-nowrap text-sm text-gray-700"><%= salaire.getTaxes() %></td>
                        <td class="px-4 py-3 whitespace-nowrap text-sm text-gray-700"><%= salaire.getMontantNet() %></td>
                        <td class="px-4 py-3 whitespace-nowrap text-sm text-gray-700"><%= salaire.getFor_employee() %></td>
                        <td class="px-4 py-3 whitespace-nowrap">
                            <form action="<%= request.getContextPath() %>/SalaireServlet" method="post"
                                  onsubmit="return confirmDelete(event)">
                                <input type="hidden" name="action" value="delete">
                                <input type="hidden" name="numFiche" value="<%= salaire.getNumFiche() %>">
                                <button type="submit"
                                        class="text-red-500 hover:text-red-700
                                                       bg-red-50 hover:bg-red-100
                                                       px-2 py-1 rounded-md
                                                       transition duration-200
                                                       text-sm font-medium">
                                    Supprimer
                                </button>
                            </form>
                        </td>
                    </tr>
                    <% } %>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
</div>

<script>
    function confirmDelete(event) {
        event.preventDefault();
        Swal.fire({
            title: 'Êtes-vous sûr?',
            text: 'Voulez-vous vraiment supprimer cette fiche de salaire?',
            icon: 'warning',
            showCancelButton: true,
            confirmButtonColor: '#3085d6',
            cancelButtonColor: '#d33',
            confirmButtonText: 'Oui, supprimer!',
            cancelButtonText: 'Annuler'
        }).then((result) => {
            if (result.isConfirmed) {
                event.target.submit();
            }
        });
    }
</script>
</body>
</html>