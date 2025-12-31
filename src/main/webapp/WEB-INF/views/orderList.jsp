<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Commandes | Demo2</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">

    <style>
        .page-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 30px;
        }

        .btn-primary {
            background: #2563eb;
            color: white;
            padding: 10px 18px;
            border-radius: 6px;
            text-decoration: none;
            font-weight: 600;
        }

        .btn-primary:hover {
            background: #1d4ed8;
        }

        .table-container {
            background: white;
            border-radius: 10px;
            box-shadow: 0 6px 18px rgba(0,0,0,0.08);
            overflow: hidden;
        }

        table {
            width: 100%;
            border-collapse: collapse;
        }

        th {
            background: #0f172a;
            color: white;
            padding: 14px;
            text-align: left;
            font-size: 13px;
            text-transform: uppercase;
        }

        td {
            padding: 14px;
            border-bottom: 1px solid #e5e7eb;
            font-size: 14px;
        }

        tr:hover {
            background: #f8fafc;
        }

        .status {
            padding: 6px 12px;
            border-radius: 20px;
            font-weight: 600;
            font-size: 12px;
            display: inline-block;
        }

        .PENDING { background: #fde68a; color: #92400e; }
        .CONFIRMED { background: #bfdbfe; color: #1e3a8a; }
        .SHIPPED { background: #ddd6fe; color: #5b21b6; }
        .DELIVERED { background: #bbf7d0; color: #166534; }
        .CANCELLED { background: #fecaca; color: #7f1d1d; }

        .empty {
            text-align: center;
            padding: 40px;
            color: #6b7280;
        }
    </style>
</head>

<body>
<div class="container">

    <header>
        <h1>DEMO2 · Commandes</h1>
        <nav>
            <ul>
                <li><a href="${pageContext.request.contextPath}/dashboard">Dashboard</a></li>
                <li><a class="active" href="${pageContext.request.contextPath}/orders">Commandes</a></li>
                <li><a href="${pageContext.request.contextPath}/logs">Logs</a></li>
            </ul>
        </nav>
    </header>

    <main>

        <!-- HEADER -->
        <div class="page-header">
            <h1>📦 Liste des commandes</h1>
            <a href="${pageContext.request.contextPath}/orders?action=new"
               class="btn-primary">
                ➕ Nouvelle commande
            </a>
        </div>

        <!-- TABLE -->
        <div class="table-container">

            <c:choose>
                <c:when test="${empty orders}">
                    <div class="empty">
                        <h2>Aucune commande</h2>
                        <p>Commencez par créer votre première commande.</p>
                    </div>
                </c:when>

                <c:otherwise>
                    <table>
                        <thead>
                        <tr>
                            <th>ID</th>
                            <th>Client</th>
                            <th>Date</th>
                            <th>Total</th>
                            <th>Statut</th>
                        </tr>
                        </thead>
                        <tbody>
                        <c:forEach var="order" items="${orders}">
                            <tr>
                                <td>#${order.id}</td>
                                <td>${order.user.name}</td>
                                <td>${order.orderDate}</td>
                                <td><strong>${order.totalAmount} €</strong></td>
                                <td>
                                    <span class="status ${order.status}">
                                        <c:choose>
                                            <c:when test="${order.status == 'PENDING'}">En attente</c:when>
                                            <c:when test="${order.status == 'CONFIRMED'}">Confirmée</c:when>
                                            <c:when test="${order.status == 'SHIPPED'}">Expédiée</c:when>
                                            <c:when test="${order.status == 'DELIVERED'}">Livrée</c:when>
                                            <c:when test="${order.status == 'CANCELLED'}">Annulée</c:when>
                                            <c:otherwise>${order.status}</c:otherwise>
                                        </c:choose>
                                    </span>
                                </td>
                            </tr>
                        </c:forEach>
                        </tbody>
                    </table>
                </c:otherwise>
            </c:choose>

        </div>
    </main>

    <footer>
        <p>&copy; 2025 Demo2 · Monitoring Platform</p>
    </footer>
</div>
</body>
</html>
