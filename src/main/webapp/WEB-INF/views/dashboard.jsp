<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
  <title>Dashboard - Demo2</title>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<div class="container">
  <header>
    <h1>DEMO2 · Monitoring</h1>
    <nav>
      <ul>
        <li><a href="${pageContext.request.contextPath}/dashboard">Dashboard</a></li>
        <a class="btn btn-primary" href="${pageContext.request.contextPath}/orders">Accéder aux commandes</a>
        <li><a href="${pageContext.request.contextPath}/logs">Logs</a></li>
      </ul>
    </nav>
  </header>
  <main>
    <div class="main-grid">
      <section class="hero-card">
        <div class="badge-pill">Vue globale commandes</div>
        <h2 class="hero-title">Pilotage temps réel</h2>
        <p class="hero-subtitle">Suivez l'état de vos commandes et la santé de la plateforme en un coup d'œil.</p>

        <div class="hero-actions">
          <a class="btn btn-primary" href="${pageContext.request.contextPath}/orders">Accéder aux commandes</a>
          <a class="btn btn-ghost" href="${pageContext.request.contextPath}/logs">Voir les logs</a>
        </div>

        <div class="stats-grid">
          <div class="stat-card">
            <div class="stat-label">Commandes totales</div>
            <div class="stat-value">${stats.totalOrders}</div>
            <div class="stat-extra">Livrées : ${stats.deliveredOrders}</div>
          </div>
          <div class="stat-card">
            <div class="stat-label">Taux de succès</div>
            <div class="stat-value">
              <c:out value="${stats.successRate}" />%
            </div>
            <div class="stat-extra">Annulations : <c:out value="${stats.cancellationRate}" />%</div>
          </div>
          <div class="stat-card">
            <div class="stat-label">En cours</div>
            <div class="stat-value">${stats.processingOrders}</div>
            <div class="stat-extra">En attente : ${stats.pendingOrders}</div>
          </div>
        </div>
      </section>

      <aside class="side-panel">
        <h3>Alertes & activité</h3>
        <ul>
          <li>Erreurs critiques : ${stats.errorCount}</li>
          <li>Avertissements : ${stats.warningCount}</li>
          <li>Total livrées : ${stats.deliveredOrders}</li>
        </ul>
        <p class="muted" style="margin-top:10px;">Les informations sont agrégées depuis la base commandes et MongoDB pour vous donner une vision consolidée.</p>
      </aside>
    </div>
  </main>
  <footer>
    <p>&copy; 2025 Demo2 · Monitoring Platform</p>
  </footer>
</div>
</body>
</html>
