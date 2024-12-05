<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Employee Dashboard</title>
    <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-gray-100">
<div class="container mx-auto py-8">
    <div class="max-w-2xl mx-auto bg-white p-6 rounded-lg shadow-lg">
        <h1 class="text-2xl font-bold mb-4 text-center">Employee Dashboard</h1>

        <div class="mb-4">
            <p class="text-gray-700"><strong>Matricule:</strong> ${employee.matrucule}</p>
        </div>
        <div class="mb-4">
            <p class="text-gray-700"><strong>Nom:</strong> ${employee.nom}</p>
        </div>
        <div class="mb-4">
            <p class="text-gray-700"><strong>Prénom:</strong> ${employee.prenom}</p>
        </div>
        <div class="mb-4">
            <p class="text-gray-700"><strong>Adresse:</strong> ${employee.addresse}</p>
        </div>

        <h2 class="text-xl font-semibold mb-4 text-center">Fiches Salaire</h2>
        <div class="overflow-x-auto">
            <table class="min-w-full table-auto border-collapse bg-white shadow-md rounded-lg overflow-hidden">
                <thead>
                <tr class="bg-gray-200">
                    <th class="px-6 py-3 text-left text-sm font-semibold text-gray-700">Num Fiche</th>
                    <th class="px-6 py-3 text-left text-sm font-semibold text-gray-700">Date</th>
                    <th class="px-6 py-3 text-left text-sm font-semibold text-gray-700">Nb Heures</th>
                    <th class="px-6 py-3 text-left text-sm font-semibold text-gray-700">Taux Heure</th>
                    <th class="px-6 py-3 text-left text-sm font-semibold text-gray-700">Montant Brut</th>
                    <th class="px-6 py-3 text-left text-sm font-semibold text-gray-700">Taxes</th>
                    <th class="px-6 py-3 text-left text-sm font-semibold text-gray-700">Montant Net</th>
                </tr>
                </thead>
                <tbody>
                <c:forEach var="fiche" items="${fichesSalaire}">
                    <tr class="border-b hover:bg-gray-100">
                        <td class="px-6 py-3 text-sm text-gray-700">${fiche.numFiche}</td>
                        <td class="px-6 py-3 text-sm text-gray-700">${fiche.dateFiche}</td>
                        <td class="px-6 py-3 text-sm text-gray-700">${fiche.nbHeures}</td>
                        <td class="px-6 py-3 text-sm text-gray-700">${fiche.tauxHeure}</td>
                        <td class="px-6 py-3 text-sm text-gray-700">${fiche.montantBrut}</td>
                        <td class="px-6 py-3 text-sm text-gray-700">${fiche.taxes}</td>
                        <td class="px-6 py-3 text-sm text-gray-700">${fiche.montantNet}</td>
                    </tr>
                </c:forEach>
                </tbody>
            </table>
        </div>

        <a href="/index.jsp" class="block text-center text-white bg-blue-500 hover:bg-blue-600 px-4 py-2 rounded-md mt-4">Logout</a>
    </div>
</div>
</body>
</html>
