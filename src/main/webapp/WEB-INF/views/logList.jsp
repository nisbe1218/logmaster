<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
  <title>Logs - Demo2</title>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<div class="container">

  <header>
    <h1>Liste des logs</h1>
    <nav>
      <ul>
        <li><a href="${pageContext.request.contextPath}/dashboard">Dashboard</a></li>
        <li><a href="${pageContext.request.contextPath}/orders">Commandes</a></li>
        <li><a href="${pageContext.request.contextPath}/logs">Logs</a></li>
      </ul>
    </nav>
  </header>

  <main>
    <table class="data-table">
      <thead>
      <tr>
        <th>ID</th>
        <th>Type</th>
        <th>Date</th>
        <th>Description</th>
      </tr>
      </thead>
      <tbody>
      <c:forEach var="log" items="${logs}">
        <tr>
          <td>${log.id}</td>
          <td>${log.type}</td>
          <td>${log.date}</td>
          <td>${log.description}</td>
        </tr>
      </c:forEach>
      </tbody>
    </table>
  </main>

  <footer>
    <p>&copy; 2025 Demo2 - Tous droits réservés</p>
  </footer>
</div>
</body>
</html>
