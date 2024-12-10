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
<body class="bg-gradient-to-br from-gray-100 to-gray-200 min-h-screen flex items-center justify-center p-4">
<div class="container max-w-4xl mx-auto">
    <div class="bg-white shadow-2xl rounded-2xl overflow-hidden">
        <div class="bg-blue-600 text-white p-6">
            <h1 class="text-3xl font-bold text-center">Employee Dashboard</h1>
        </div>

        <div class="p-6">
            <div class="grid md:grid-cols-2 gap-6 mb-8">
                <div class="space-y-4">
                    <div class="bg-blue-50 p-4 rounded-lg">
                        <h2 class="text-xl font-semibold mb-3 text-blue-800">Personal Information</h2>
                        <p class="text-gray-700"><strong>Matricule:</strong> ${employee.matrucule}</p>
                        <p class="text-gray-700"><strong>Nom:</strong> ${employee.nom}</p>
                        <p class="text-gray-700"><strong>Prénom:</strong> ${employee.prenom}</p>
                        <p class="text-gray-700"><strong>Adresse:</strong> ${employee.addresse}</p>
                    </div>
                </div>
                <div class="flex items-center justify-center">
                    <div class="bg-blue-100 p-6 rounded-full w-48 h-48 flex items-center justify-center">
                        <span class="text-4xl font-bold text-blue-800">${employee.nom.charAt(0)}${employee.prenom.charAt(0)}</span>
                    </div>
                </div>
            </div>

            <h2 class="text-2xl font-semibold mb-6 text-center text-blue-800">Fiches Salaire</h2>
            <div class="overflow-x-auto rounded-lg shadow-md">
                <table class="w-full bg-white">
                    <thead class="bg-blue-500 text-white">
                    <tr>
                        <th class="px-4 py-3 text-left">Num Fiche</th>
                        <th class="px-4 py-3 text-left">Date</th>
                        <th class="px-4 py-3 text-left">Nb Heures</th>
                        <th class="px-4 py-3 text-left">Taux Heure</th>
                        <th class="px-4 py-3 text-left">Montant Brut</th>
                        <th class="px-4 py-3 text-left">Taxes</th>
                        <th class="px-4 py-3 text-left">Montant Net</th>
                    </tr>
                    </thead>
                    <tbody>
                    <c:forEach var="fiche" items="${fichesSalaire}" varStatus="status">
                        <tr class="border-b ${status.index % 2 == 0 ? 'bg-gray-50' : 'bg-white'} hover:bg-blue-100 transition">
                            <td class="px-4 py-3">${fiche.numFiche}</td>
                            <td class="px-4 py-3">${fiche.dateFiche}</td>
                            <td class="px-4 py-3">${fiche.nbHeures}</td>
                            <td class="px-4 py-3">${fiche.tauxHeure}</td>
                            <td class="px-4 py-3">${fiche.montantBrut}</td>
                            <td class="px-4 py-3">${fiche.taxes}</td>
                            <td class="px-4 py-3">${fiche.montantNet}</td>
                        </tr>
                    </c:forEach>
                    </tbody>
                </table>
            </div>

            <div class="mt-8 text-center">
                <a href="./index.jsp" class="inline-block bg-red-500 text-white px-6 py-3 rounded-lg hover:bg-red-600 transition duration-300 ease-in-out transform hover:-translate-y-1 hover:scale-110">
                    Logout
                </a>
            </div>
        </div>
    </div>
</div>
</body>
</html>