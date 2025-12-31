<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="fr">
<head>
  <meta charset="UTF-8">
  <title>Détails commande | Demo2</title>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>

<div class="container">
  <header class="page-header">
    <h1>📄 Commande #${order.id}</h1>
    <nav>
      <a href="${pageContext.request.contextPath}/orders">← Liste des commandes</a>
    </nav>
  </header>

  <main class="details-card">
    <div class="detail"><strong>Client :</strong> ${order.user.name}</div>
    <div class="detail"><strong>Email :</strong> ${order.user.email}</div>
    <div class="detail"><strong>Date :</strong> ${order.orderDate}</div>
    <div class="detail"><strong>Total :</strong> ${order.totalAmount} €</div>
    <div class="detail"><strong>Statut :</strong> ${order.status}</div>
    <div class="detail"><strong>Adresse :</strong> ${order.shippingAddress}</div>
  </main>

  <footer class="page-footer">
    © 2025 Demo2
  </footer>
</div>

</body>
</html>
