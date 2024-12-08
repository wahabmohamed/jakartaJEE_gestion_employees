<%@ page import="DAO.ConexionDB, src.modules.Employee, src.modules.FicheSalaire" %>
<%@ page import="java.util.List" %>
<%@ page import="src.database.ConnectionDB" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Tableau de Bord RH</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <script>
        tailwind.config = {
            theme: {
                extend: {
                    colors: {
                        'brand-blue': '#3B82F6',
                        'brand-green': '#10B981',
                        'brand-purple': '#8B5CF6'
                    }
                }
            }
        }
    </script>
</head>
<body class="bg-gray-50 text-gray-800 min-h-screen">
<%
    // Initialize the connection
    ConnectionDB connectionDB = new ConnectionDB();
    ConexionDB dao = new ConexionDB(connectionDB);

    // Get the list of employees
    List<Employee> employees = dao.getAllEmployees();

    // Get the list of salary slips
    List<FicheSalaire> salaires = dao.getAllSalaires();
%>

<div class="container mx-auto px-4 py-8">
    <header class="mb-10">
        <h1 class="text-4xl font-extrabold text-gray-900 mb-4">
            Tableau de Bord RH
        </h1>
        <p class="text-xl text-gray-600">
            Bienvenue dans votre panneau de gestion des ressources humaines
        </p>
    </header>

    <div class="grid md:grid-cols-3 gap-6">
        <div class="bg-white shadow-md rounded-xl overflow-hidden hover:shadow-xl transition-all duration-300 transform hover:-translate-y-2">
            <div class="p-6">
                <div class="flex items-center mb-4">
                    <div class="bg-blue-50 text-brand-blue p-3 rounded-full mr-4">
                        <svg xmlns="http://www.w3.org/2000/svg" class="h-6 w-6" fill="none" viewBox="0 0 24 24" stroke="currentColor">
                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 4.354a4 4 0 110 5.292M15 21H3v-1a6 6 0 0112 0v1zm0 0h6v-1a6 6 0 00-9-5.197M13 7a4 4 0 11-8 0 4 4 0 018 0z" />
                        </svg>
                    </div>
                    <h2 class="text-xl font-bold text-gray-800">Gestion des Employés</h2>
                </div>
                <p class="text-gray-600 mb-4">
                    Nombre total d'employés: <span class="font-bold text-brand-blue"><%= employees.size() %></span>
                </p>
                <a href="gestionEmployer.jsp" class="block w-full text-center bg-brand-blue text-white py-2 rounded-lg hover:bg-blue-700 transition-colors">
                    Gérer les Employés
                </a>
            </div>
        </div>

        <div class="bg-white shadow-md rounded-xl overflow-hidden hover:shadow-xl transition-all duration-300 transform hover:-translate-y-2">
            <div class="p-6">
                <div class="flex items-center mb-4">
                    <div class="bg-green-50 text-brand-green p-3 rounded-full mr-4">
                        <svg xmlns="http://www.w3.org/2000/svg" class="h-6 w-6" fill="none" viewBox="0 0 24 24" stroke="currentColor">
                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 14l6-6m-5.5.5h.01m4.99 5h.01M19 21V5a2 2 0 00-2-2H7a2 2 0 00-2 2v16l3.5-2 3.5 2 3.5-2 3.5 2zM10 8.5a.5.5 0 11-1 0 .5.5 0 011 0zm4 5a.5.5 0 11-1 0 .5.5 0 011 0z" />
                        </svg>
                    </div>
                    <h2 class="text-xl font-bold text-gray-800">Fiches de Salaire</h2>
                </div>
                <p class="text-gray-600 mb-4">
                    Total fiches de salaire: <span class="font-bold text-brand-green"><%= salaires.size() %></span>
                </p>
                <a href="gestionSalaire.jsp" class="block w-full text-center bg-brand-green text-white py-2 rounded-lg hover:bg-green-700 transition-colors">
                    Gérer les Salaires
                </a>
            </div>
        </div>

        <div class="bg-white shadow-md rounded-xl overflow-hidden hover:shadow-xl transition-all duration-300 transform hover:-translate-y-2">
            <div class="p-6">
                <div class="flex items-center mb-4">
                    <div class="bg-purple-50 text-brand-purple p-3 rounded-full mr-4">
                        <svg xmlns="http://www.w3.org/2000/svg" class="h-6 w-6" fill="none" viewBox="0 0 24 24" stroke="currentColor">
                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M10.325 4.317c.426-1.756 2.924-1.756 3.35 0a1.724 1.724 0 002.573 1.066c1.543-.94 3.31.826 2.37 2.37a1.724 1.724 0 001.065 2.572c1.756.426 1.756 2.924 0 3.35a1.724 1.724 0 00-1.066 2.573c.94 1.543-.826 3.31-2.37 2.37a1.724 1.724 0 00-2.572 1.065c-.426 1.756-2.924 1.756-3.35 0a1.724 1.724 0 00-2.573-1.066c-1.543.94-3.31-.826-2.37-2.37a1.724 1.724 0 00-1.065-2.572c-1.756-.426-1.756-2.924 0-3.35a1.724 1.724 0 001.066-2.573c-.94-1.543.826-3.31 2.37-2.37.996.608 2.296.07 2.572-1.065z" />
                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 12a3 3 0 11-6 0 3 3 0 016 0z" />
                        </svg>
                    </div>
                    <h2 class="text-xl font-bold text-gray-800">Gestion des Comptes</h2>
                </div>
                <p class="text-gray-600 mb-4">
                    Comptes utilisateurs actifs
                </p>
                <a href="<%= request.getContextPath() %>/GestionUserServlet" class="block w-full text-center bg-brand-purple text-white py-2 rounded-lg hover:bg-purple-700 transition-colors">
                    Gérer les Utilisateurs
                </a>
            </div>
        </div>
    </div>

    <div class="mt-8 grid md:grid-cols-3 gap-6">
        <div class="bg-white p-6 rounded-xl shadow-md">
            <h4 class="text-lg font-semibold text-gray-800 mb-4">Statistiques</h4>
            <div class="space-y-2">
                <div class="flex justify-between">
                    <span class="text-gray-600">Employés</span>
                    <span class="font-bold text-brand-blue"><%= employees.size() %></span>
                </div>
                <div class="flex justify-between">
                    <span class="text-gray-600">Fiches de salaire</span>
                    <span class="font-bold text-brand-green"><%= salaires.size() %></span>
                </div>
            </div>
        </div>
    </div>
</div>
</body>
</html>