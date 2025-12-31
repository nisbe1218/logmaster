<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Erreur - Demo2</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<div class="container">

    <header>
        <h1>Erreur</h1>
        <nav>
            <ul>
                <li><a href="${pageContext.request.contextPath}/dashboard">Dashboard</a></li>
                <li><a href="${pageContext.request.contextPath}/orders">Commandes</a></li>
                <li><a href="${pageContext.request.contextPath}/logs">Logs</a></li>
            </ul>
        </nav>
    </header>

    <main>
        <div class="error-message">${error}</div>
    </main>

    <footer>
        <p>&copy; 2025 Demo2 - Tous droits réservés</p>
    </footer>
</div>
</body>
</html>
