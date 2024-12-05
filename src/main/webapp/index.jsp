<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>
<head>
  <title>Login Page</title>
  <!-- Tailwind CSS CDN -->
  <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-gray-100">
<div class="max-w-md mx-auto mt-16 bg-white p-8 rounded-lg shadow-lg">
  <h1 class="text-2xl font-bold text-center text-gray-800">Login</h1>
  <form action="loginServlet" method="post" class="mt-6">
    <!-- Username Input -->
    <div class="mb-4">
      <label for="username" class="block text-gray-700 font-semibold mb-2">Username:</label>
      <input
              type="text"
              id="username"
              name="username"
              required
              class="w-full p-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-400"
      >
    </div>
    <!-- Password Input -->
    <div class="mb-4">
      <label for="password" class="block text-gray-700 font-semibold mb-2">Password:</label>
      <input
              type="password"
              id="password"
              name="password"
              required
              class="w-full p-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-400"
      >
    </div>
    <!-- Submit Button -->
    <button
            type="submit"
            class="w-full bg-blue-500 text-white font-semibold py-2 rounded-md hover:bg-blue-600 transition"
    >
      Login
    </button>
  </form>
  <div class="text-red-500 text-center mt-2">
    <%= request.getParameter("error") != null ? request.getParameter("error") : "" %>
  </div>

  <!-- Registration Link -->
  <div class="text-center mt-4">
    <p class="text-gray-600">Don't have an account?</p>
    <a href="view/registerPage.jsp" class="text-blue-500 hover:underline">Register Here</a>
  </div>
</div>
</body>
</html>
