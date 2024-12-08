<%@ page import="java.util.List" %>
<%@ page import="beans.UserBean" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Gestion des Utilisateurs</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <script src="https://cdnjs.cloudflare.com/ajax/libs/flowbite/1.6.0/flowbite.min.js"></script>
</head>
<body class="bg-gray-100 text-gray-800">
<div class="container mx-auto p-6">
    <%-- Success and Error Message Containers --%>
    <div id="successMessage" class="hidden bg-green-100 border border-green-400 text-green-700 px-4 py-3 rounded relative mb-4" role="alert">
        <span class="block sm:inline" id="successMessageText"></span>
    </div>
    <div id="errorMessage" class="hidden bg-red-100 border border-red-400 text-red-700 px-4 py-3 rounded relative mb-4" role="alert">
        <span class="block sm:inline" id="errorMessageText"></span>
    </div>

    <h1 class="text-3xl font-bold mb-4">Gestion des Comptes Utilisateurs</h1>

    <!-- Add User Button -->
    <button
            onclick="openAddUserModal()"
            class="px-6 py-2 bg-blue-500 text-white rounded hover:bg-blue-600 mb-4">
        Ajouter un Utilisateur
    </button>

    <!-- Users Table (previous implementation) -->
    <table class="min-w-full bg-white border border-gray-300">
        <thead>
        <tr class="bg-gray-200 text-gray-600 uppercase text-sm leading-normal">
            <th class="py-3 px-6 text-left">Nom d'utilisateur</th>
            <th class="py-3 px-6 text-left">Email</th>
            <th class="py-3 px-6 text-left">Age</th>
            <th class="py-3 px-6 text-left">Role</th>
            <th class="py-3 px-6 text-left">address</th>
            <th class="py-3 px-6 text-left">Matricule</th>

            <th class="py-3 px-6 text-center">Actions</th>
        </tr>
        </thead>
        <tbody id="usersTable">
        <%-- Dynamic Rows from Servlet --%>
        <%
            List<UserBean> users = (List<UserBean>) request.getAttribute("users");
            if (users != null) {
                for (UserBean user : users) {
        %>
        <tr class="border-b border-gray-300">
            <td class="py-3 px-6 text-left"><%= user.getUsername() %></td>
            <td class="py-3 px-6 text-left"><%= user.getEmail() %></td>
            <td class="py-3 px-6 text-left"><%= user.getAge() %></td>
            <td class="py-3 px-6 text-left"><%= user.getRole() %></td>
            <td class="py-3 px-6 text-left"><%= user.getAddress() %></td>
            <td class="py-3 px-6 text-left"><%= user.getMatricule() %></td>
            <td class="py-3 px-6 text-center">
                <button
                        onclick="openUpdateModal(<%= user.getUserID() %>, '<%= user.getUsername() %>', '<%= user.getEmail() %>', <%= user.getAge() %>, '<%= user.getAddress() %>', <%= user.getMatricule() %>)"
                        class="px-4 py-2 bg-yellow-500 text-white rounded hover:bg-yellow-600">
                    Modifier
                </button>
                <button
                        onclick="openDeleteModal(<%= user.getUserID() %>, '<%= user.getUsername() %>')"
                        class="px-4 py-2 bg-red-500 text-white rounded hover:bg-red-600 ml-2">
                    Supprimer
                </button>
            </td>
        </tr>
        <%  }
        }
        %>
        </tbody>
    </table>
</div>

<!-- Enhanced Add User Modal -->
<div id="addUserModal" class="hidden fixed inset-0 z-50 bg-black bg-opacity-50 flex items-center justify-center overflow-y-auto">
    <div class="relative p-4 w-full max-w-md max-h-full">
        <div class="relative bg-white rounded-lg shadow dark:bg-gray-700">
            <div class="flex items-center justify-between p-4 md:p-5 border-b rounded-t dark:border-gray-600">
                <h3 class="text-xl font-semibold text-gray-900 dark:text-white">
                    Ajouter un Utilisateur
                </h3>
                <button onclick="closeAddUserModal()" type="button" class="text-gray-400 bg-transparent hover:bg-gray-200 hover:text-gray-900 rounded-lg text-sm w-8 h-8 ms-auto inline-flex justify-center items-center dark:hover:bg-gray-600 dark:hover:text-white">
                    <svg class="w-3 h-3" aria-hidden="true" xmlns="http://www.w3.org/2000/svg" fill="none" viewBox="0 0 14 14">
                        <path stroke="currentColor" stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="m1 1 6 6m0 0 6 6M7 7l6-6M7 7l-6 6"/>
                    </svg>
                    <span class="sr-only">Fermer</span>
                </button>
            </div>
            <form id="addUserForm" action="<%= request.getContextPath() %>/GestionUserServlet" method="post" class="p-4 md:p-5">
                <input type="hidden" name="action" value="add">
                <div class="grid gap-4 mb-4 grid-cols-2">
                    <div class="col-span-2">
                        <label for="username" class="block mb-2 text-sm font-medium text-gray-900 dark:text-white">Nom d'utilisateur</label>
                        <input type="text" name="username" id="username" class="bg-gray-50 border border-gray-300 text-gray-900 text-sm rounded-lg focus:ring-primary-600 focus:border-primary-600 block w-full p-2.5 dark:bg-gray-600 dark:border-gray-500 dark:placeholder-gray-400 dark:text-white dark:focus:ring-primary-500 dark:focus:border-primary-500" placeholder="Nom d'utilisateur" required>
                    </div>
                    <div class="col-span-2 sm:col-span-1">
                        <label for="email" class="block mb-2 text-sm font-medium text-gray-900 dark:text-white">Email</label>
                        <input type="email" name="email" id="email" class="bg-gray-50 border border-gray-300 text-gray-900 text-sm rounded-lg focus:ring-primary-600 focus:border-primary-600 block w-full p-2.5 dark:bg-gray-600 dark:border-gray-500 dark:placeholder-gray-400 dark:text-white dark:focus:ring-primary-500 dark:focus:border-primary-500" placeholder="Email" required>
                    </div>
                    <div class="col-span-2 sm:col-span-1">
                        <label for="age" class="block mb-2 text-sm font-medium text-gray-900 dark:text-white">Age</label>
                        <input type="number" name="age" id="age" class="bg-gray-50 border border-gray-300 text-gray-900 text-sm rounded-lg focus:ring-primary-600 focus:border-primary-600 block w-full p-2.5 dark:bg-gray-600 dark:border-gray-500 dark:placeholder-gray-400 dark:text-white dark:focus:ring-primary-500 dark:focus:border-primary-500" placeholder="Age" required>
                    </div>
                    <div class="col-span-2">
                        <label for="address" class="block mb-2 text-sm font-medium text-gray-900 dark:text-white">Adresse</label>
                        <input type="text" name="address" id="address" class="bg-gray-50 border border-gray-300 text-gray-900 text-sm rounded-lg focus:ring-primary-600 focus:border-primary-600 block w-full p-2.5 dark:bg-gray-600 dark:border-gray-500 dark:placeholder-gray-400 dark:text-white dark:focus:ring-primary-500 dark:focus:border-primary-500" placeholder="Adresse" required>
                    </div>
                    <div class="col-span-2 sm:col-span-1">
                        <label for="matricule" class="block mb-2 text-sm font-medium text-gray-900 dark:text-white">Matricule</label>
                        <input type="number" name="matricule" id="matricule" class="bg-gray-50 border border-gray-300 text-gray-900 text-sm rounded-lg focus:ring-primary-600 focus:border-primary-600 block w-full p-2.5 dark:bg-gray-600 dark:border-gray-500 dark:placeholder-gray-400 dark:text-white dark:focus:ring-primary-500 dark:focus:border-primary-500" placeholder="Matricule" required>
                    </div>
                </div>
                <button type="submit" class="text-white inline-flex items-center bg-blue-700 hover:bg-blue-800 focus:ring-4 focus:outline-none focus:ring-blue-300 font-medium rounded-lg text-sm px-5 py-2.5 text-center dark:bg-blue-600 dark:hover:bg-blue-700 dark:focus:ring-blue-800">
                    <svg class="me-1 -ms-1 w-5 h-5" fill="currentColor" viewBox="0 0 20 20" xmlns="http://www.w3.org/2000/svg"><path fill-rule="evenodd" d="M10 5a1 1 0 011 1v3h3a1 1 0 110 2h-3v3a1 1 0 11-2 0v-3H6a1 1 0 110-2h3V6a1 1 0 011-1z" clip-rule="evenodd"></path></svg>
                    Ajouter Utilisateur
                </button>
            </form>
        </div>
    </div>
</div>
<!-- Update User Modal -->
<div id="updateUserModal" class="hidden fixed inset-0 z-50 bg-black bg-opacity-50 flex items-center justify-center overflow-y-auto">
    <div class="relative p-4 w-full max-w-md max-h-full">
        <div class="relative bg-white rounded-lg shadow dark:bg-gray-700">
            <div class="flex items-center justify-between p-4 md:p-5 border-b rounded-t dark:border-gray-600">
                <h3 class="text-xl font-semibold text-gray-900 dark:text-white">
                    Modifier un Utilisateur
                </h3>
                <button onclick="closeUpdateModal()" type="button" class="text-gray-400 bg-transparent hover:bg-gray-200 hover:text-gray-900 rounded-lg text-sm w-8 h-8 ms-auto inline-flex justify-center items-center dark:hover:bg-gray-600 dark:hover:text-white">
                    <svg class="w-3 h-3" aria-hidden="true" xmlns="http://www.w3.org/2000/svg" fill="none" viewBox="0 0 14 14">
                        <path stroke="currentColor" stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="m1 1 6 6m0 0 6 6M7 7l6-6M7 7l-6 6"/>
                    </svg>
                    <span class="sr-only">Fermer</span>
                </button>
            </div>
            <form id="updateUserForm" action="<%= request.getContextPath() %>/GestionUserServlet" method="post" class="p-4 md:p-5">
                <input type="hidden" name="action" value="update">
                <input type="hidden" name="userID" id="updateUserID">
                <div class="grid gap-4 mb-4 grid-cols-2">
                    <div class="col-span-2">
                        <label for="updateUsername" class="block mb-2 text-sm font-medium text-gray-900 dark:text-white">Nom d'utilisateur</label>
                        <input type="text" name="username" id="updateUsername" class="bg-gray-50 border border-gray-300 text-gray-900 text-sm rounded-lg focus:ring-primary-600 focus:border-primary-600 block w-full p-2.5 dark:bg-gray-600 dark:border-gray-500 dark:placeholder-gray-400 dark:text-white dark:focus:ring-primary-500 dark:focus:border-primary-500" required>
                    </div>
                    <div class="col-span-2 sm:col-span-1">
                        <label for="updateEmail" class="block mb-2 text-sm font-medium text-gray-900 dark:text-white">Email</label>
                        <input type="email" name="email" id="updateEmail" class="bg-gray-50 border border-gray-300 text-gray-900 text-sm rounded-lg focus:ring-primary-600 focus:border-primary-600 block w-full p-2.5 dark:bg-gray-600 dark:border-gray-500 dark:placeholder-gray-400 dark:text-white dark:focus:ring-primary-500 dark:focus:border-primary-500" required>
                    </div>
                    <div class="col-span-2 sm:col-span-1">
                        <label for="updateAge" class="block mb-2 text-sm font-medium text-gray-900 dark:text-white">Age</label>
                        <input type="number" name="age" id="updateAge" class="bg-gray-50 border border-gray-300 text-gray-900 text-sm rounded-lg focus:ring-primary-600 focus:border-primary-600 block w-full p-2.5 dark:bg-gray-600 dark:border-gray-500 dark:placeholder-gray-400 dark:text-white dark:focus:ring-primary-500 dark:focus:border-primary-500" required>
                    </div>
                    <div class="col-span-2">
                        <label for="updateAddress" class="block mb-2 text-sm font-medium text-gray-900 dark:text-white">Adresse</label>
                        <input type="text" name="address" id="updateAddress" class="bg-gray-50 border border-gray-300 text-gray-900 text-sm rounded-lg focus:ring-primary-600 focus:border-primary-600 block w-full p-2.5 dark:bg-gray-600 dark:border-gray-500 dark:placeholder-gray-400 dark:text-white dark:focus:ring-primary-500 dark:focus:border-primary-500" required>
                    </div>
                    <div class="col-span-2 sm:col-span-1">
                        <label for="updateMatricule" class="block mb-2 text-sm font-medium text-gray-900 dark:text-white">Matricule</label>
                        <input type="number" name="matricule" id="updateMatricule" class="bg-gray-50 border border-gray-300 text-gray-900 text-sm rounded-lg focus:ring-primary-600 focus:border-primary-600 block w-full p-2.5 dark:bg-gray-600 dark:border-gray-500 dark:placeholder-gray-400 dark:text-white dark:focus:ring-primary-500 dark:focus:border-primary-500" required>
                    </div>
                </div>
                <button type="submit" class="text-white inline-flex items-center bg-blue-700 hover:bg-blue-800 focus:ring-4 focus:outline-none focus:ring-blue-300 font-medium rounded-lg text-sm px-5 py-2.5 text-center dark:bg-blue-600 dark:hover:bg-blue-700 dark:focus:ring-blue-800">
                    Mettre à jour
                </button>
            </form>
        </div>
    </div>
</div>

<!-- Delete Confirmation Modal -->
<div id="deleteConfirmModal" class="hidden fixed inset-0 z-50 bg-black bg-opacity-50 flex items-center justify-center overflow-y-auto">
    <div class="relative p-4 w-full max-w-md max-h-full">
        <div class="relative bg-white rounded-lg shadow dark:bg-gray-700">
            <div class="p-4 md:p-5 text-center">
                <svg class="mx-auto mb-4 text-gray-400 w-12 h-12 dark:text-gray-200" aria-hidden="true" xmlns="http://www.w3.org/2000/svg" fill="none" viewBox="0 0 20 20">
                    <path stroke="currentColor" stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M10 11V6m0 8h.01M19 10a9 9 0 1 1-18 0 9 9 0 0 1 18 0Z"/>
                </svg>
                <h3 class="mb-5 text-lg font-normal text-gray-500 dark:text-gray-400">
                    Êtes-vous sûr de vouloir supprimer l'utilisateur <span id="deleteUserName"></span> ?
                </h3>
                <form id="deleteUserForm" action="<%= request.getContextPath() %>/GestionUserServlet" method="post" class="inline">
                    <input type="hidden" name="action" value="delete">
                    <input type="hidden" name="userID" id="deleteUserID">
                    <button type="submit" class="text-white bg-red-600 hover:bg-red-800 focus:ring-4 focus:outline-none focus:ring-red-300 dark:focus:ring-red-800 font-medium rounded-lg text-sm inline-flex items-center px-5 py-2.5 text-center mr-2">
                        Oui, je suis sûr
                    </button>
                    <button onclick="closeDeleteModal()" type="button" class="text-gray-500 bg-white hover:bg-gray-100 focus:ring-4 focus:outline-none focus:ring-gray-200 rounded-lg border border-gray-200 text-sm font-medium px-5 py-2.5 hover:text-gray-900 focus:z-10 dark:bg-gray-700 dark:text-gray-300 dark:border-gray-500 dark:hover:text-white dark:hover:bg-gray-600 dark:focus:ring-gray-600">
                        Non, annuler
                    </button>
                </form>
            </div>
        </div>
    </div>
</div>

<script>

    // Function to open update modal
    function openUpdateModal(userID, username, email, age, address, matricule) {
        document.getElementById('updateUserID').value = userID;
        document.getElementById('updateUsername').value = username;
        document.getElementById('updateEmail').value = email;
        document.getElementById('updateAge').value = age;
        document.getElementById('updateAddress').value = address;
        document.getElementById('updateMatricule').value = matricule;
        document.getElementById('updateUserModal').classList.remove('hidden');
    }

    // Function to close update modal
    function closeUpdateModal() {
        document.getElementById('updateUserModal').classList.add('hidden');
    }

    // Function to open delete confirmation modal
    function openDeleteModal(userID, username) {
        document.getElementById('deleteUserID').value = userID;
        document.getElementById('deleteUserName').textContent = username;
        document.getElementById('deleteConfirmModal').classList.remove('hidden');
    }

    // Function to close delete confirmation modal
    function closeDeleteModal() {
        document.getElementById('deleteConfirmModal').classList.add('hidden');
    }

    // Function to open add user modal
    function openAddUserModal() {
        document.getElementById('addUserModal').classList.remove('hidden');
    }

    // Function to close add user modal
    function closeAddUserModal() {
        document.getElementById('addUserModal').classList.add('hidden');
    }

    // Check for success or error messages from URL parameters
    document.addEventListener('DOMContentLoaded', function() {
        const urlParams = new URLSearchParams(window.location.search);
        const status = urlParams.get('status');
        const message = urlParams.get('message');

        if (status === 'success') {
            showSuccessMessage(decodeURIComponent(message || 'Utilisateur ajouté avec succès'));
        } else if (status === 'error') {
            showErrorMessage(decodeURIComponent(message || 'Erreur lors de l\'ajout de l\'utilisateur'));
        }
    });

    // Function to show success message
    function showSuccessMessage(message) {
        const successMessageEl = document.getElementById('successMessage');
        const successMessageText = document.getElementById('successMessageText');
        successMessageText.textContent = message;
        successMessageEl.classList.remove('hidden');

        // Auto-hide after 5 seconds
        setTimeout(() => {
            successMessageEl.classList.add('hidden');
        }, 5000);
    }

    // Function to show error message
    function showErrorMessage(message) {
        const errorMessageEl = document.getElementById('errorMessage');
        const errorMessageText = document.getElementById('errorMessageText');
        errorMessageText.textContent = message;
        errorMessageEl.classList.remove('hidden');

        // Auto-hide after 5 seconds
        setTimeout(() => {
            errorMessageEl.classList.add('hidden');
        }, 5000);
    }
</script>
</body>
</html>