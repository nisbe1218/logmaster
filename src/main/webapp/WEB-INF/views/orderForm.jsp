<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Nouvelle commande | Demo2</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">

    <style>
        .form-card {
            max-width: 620px;
            margin: auto;
            background: white;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0 8px 20px rgba(0,0,0,0.08);
        }

        label {
            font-weight: 600;
            margin-top: 15px;
            display: block;
        }

        input, textarea, select {
            width: 100%;
            padding: 10px;
            margin-top: 6px;
            border-radius: 6px;
            border: 1px solid #d1d5db;
            font-size: 14px;
        }

        input:focus, textarea:focus, select:focus {
            outline: none;
            border-color: #2563eb;
        }

        .row {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 20px;
        }

        .actions {
            margin-top: 25px;
            display: flex;
            justify-content: space-between;
        }

        .alert-error {
            background: #fee2e2;
            color: #7f1d1d;
            padding: 12px;
            border-radius: 6px;
            margin-bottom: 15px;
        }
    </style>
</head>

<body>
<div class="container">

    <header class="page-header">
        <h1>➕ Nouvelle commande</h1>
        <nav>
            <a href="${pageContext.request.contextPath}/orders">← Retour</a>
        </nav>
    </header>

    <main class="form-card">

        <!-- ERREUR -->
        <c:if test="${not empty error}">
            <div class="alert-error">${error}</div>
        </c:if>

        <form method="post" action="${pageContext.request.contextPath}/orders">

            <!-- CLIENT -->
            <label>Nom du client</label>
            <input type="text"
                   name="clientName"
                   value="${param.clientName}"
                   autofocus
                   required>

            <label>Email</label>
            <input type="email"
                   name="clientEmail"
                   value="${param.clientEmail}"
                   required>

            <label>Mot de passe</label>
            <input type="password"
                   name="clientPassword"
                   required
                   minlength="4">

            <!-- COMMANDE -->
            <div class="row">
                <div>
                    <label>Montant total (€)</label>
                    <input type="number"
                           name="totalAmount"
                           step="0.01"
                           min="0"
                           value="${param.totalAmount}"
                           required>
                </div>

                <div>
                    <label>Statut</label>
                    <select name="status" required>
                        <option value="PENDING" ${param.status == 'PENDING' ? 'selected' : ''}>En attente</option>
                        <option value="CONFIRMED" ${param.status == 'CONFIRMED' ? 'selected' : ''}>Confirmée</option>
                        <option value="SHIPPED" ${param.status == 'SHIPPED' ? 'selected' : ''}>Expédiée</option>
                        <option value="DELIVERED" ${param.status == 'DELIVERED' ? 'selected' : ''}>Livrée</option>
                        <option value="CANCELLED" ${param.status == 'CANCELLED' ? 'selected' : ''}>Annulée</option>
                    </select>
                </div>
            </div>

            <label>Adresse de livraison</label>
            <textarea name="shippingAddress"
                      rows="3"
                      required>${param.shippingAddress}</textarea>

            <!-- ACTIONS -->
            <div class="actions">
                <button class="btn btn-primary">Créer la commande</button>
                <a class="btn btn-secondary"
                   href="${pageContext.request.contextPath}/orders">Annuler</a>
            </div>

        </form>
    </main>

    <footer class="page-footer">
        © 2025 Demo2
    </footer>
</div>
</body>
</html>
