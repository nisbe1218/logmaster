package org.example.demo2.controller;

import jakarta.ejb.EJB;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import org.example.demo2.dao.OrderDAO;
import org.example.demo2.dao.UserDAO;
import org.example.demo2.entity.Order;
import org.example.demo2.entity.OrderStatus;
import org.example.demo2.entity.User;

import java.io.IOException;
import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.util.List;

@WebServlet("/orders")
public class OrderServlet extends HttpServlet {

    @EJB
    private OrderDAO orderDAO;

    @EJB
    private UserDAO userDAO;

    // =========================
    // GET : LISTE / FORM / DETAILS
    // =========================
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");
        String idParam = request.getParameter("id");

        // ➜ FORMULAIRE NOUVELLE COMMANDE
        if ("new".equalsIgnoreCase(action)) {
            request.getRequestDispatcher("/WEB-INF/views/orderForm.jsp")
                    .forward(request, response);
            return;
        }

        // ➜ DÉTAILS COMMANDE
        if (idParam != null) {
            Long id = Long.parseLong(idParam);
            Order order = orderDAO.findById(id);

            request.setAttribute("order", order);
            request.getRequestDispatcher("/WEB-INF/views/orderDetails.jsp")
                    .forward(request, response);
            return;
        }

        // ➜ LISTE DES COMMANDES
        try {
            List<Order> orders = orderDAO.findAll();

            // 🐛 DÉBOGAGE
            System.out.println("=== DEBUG OrderServlet ===");
            System.out.println("Nombre de commandes trouvées: " + orders.size());

            if (orders.isEmpty()) {
                System.out.println("⚠️ AUCUNE COMMANDE TROUVÉE !");
            } else {
                for (Order order : orders) {
                    System.out.println("Commande ID: " + order.getId()
                            + " | Client: " + (order.getUser() != null ? order.getUser().getName() : "NULL")
                            + " | Total: " + order.getTotalAmount()
                            + " | Status: " + order.getStatus());
                }
            }

            request.setAttribute("orders", orders);
            request.getRequestDispatcher("/WEB-INF/views/orderList.jsp")
                    .forward(request, response);

        } catch (Exception e) {
            System.err.println("❌ ERREUR lors de la récupération des commandes:");
            e.printStackTrace();
            request.setAttribute("error", "Erreur lors de la récupération des commandes: " + e.getMessage());
            request.setAttribute("orders", List.of()); // Liste vide
            request.getRequestDispatcher("/WEB-INF/views/orderList.jsp")
                    .forward(request, response);
        }
    }

    // =========================
    // POST : CRÉATION COMMANDE
    // =========================
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {
            String clientName = request.getParameter("clientName");
            String clientEmail = request.getParameter("clientEmail");
            String clientPassword = request.getParameter("clientPassword");
            String totalAmountStr = request.getParameter("totalAmount");
            String shippingAddress = request.getParameter("shippingAddress");
            String statusStr = request.getParameter("status");

            // 🔒 VALIDATION
            if (clientName == null || clientEmail == null || clientPassword == null
                    || totalAmountStr == null || shippingAddress == null || statusStr == null
                    || clientName.isBlank() || clientEmail.isBlank()
                    || totalAmountStr.isBlank() || shippingAddress.isBlank()) {

                request.setAttribute("error", "Tous les champs sont obligatoires.");
                request.getRequestDispatcher("/WEB-INF/views/orderForm.jsp")
                        .forward(request, response);
                return;
            }

            BigDecimal totalAmount = new BigDecimal(totalAmountStr);
            OrderStatus status = OrderStatus.valueOf(statusStr);

            // ✅ USER EXISTANT OU NOUVEAU
            User user = userDAO.findByEmail(clientEmail);

            if (user == null) {
                user = new User();
                user.setName(clientName);
                user.setFirstName(clientName); // NOT NULL en DB
                user.setEmail(clientEmail);
                user.setPassword(clientPassword);
                userDAO.create(user);
                System.out.println("✅ Nouvel utilisateur créé: " + clientEmail);
            } else {
                System.out.println("✅ Utilisateur existant trouvé: " + clientEmail);
            }

            // ✅ CRÉATION COMMANDE
            Order order = new Order();
            order.setUser(user);
            order.setTotalAmount(totalAmount);
            order.setOrderDate(LocalDateTime.now());
            order.setStatus(status);
            order.setShippingAddress(shippingAddress);

            orderDAO.create(order);
            System.out.println("✅ Commande créée avec succès - ID: " + order.getId());

            // 🔁 REDIRECTION LISTE
            response.sendRedirect(request.getContextPath() + "/orders");

        } catch (Exception e) {
            System.err.println("❌ ERREUR lors de la création de la commande:");
            e.printStackTrace();
            request.setAttribute("error", "Erreur lors de l'enregistrement de la commande: " + e.getMessage());
            request.getRequestDispatcher("/WEB-INF/views/orderForm.jsp")
                    .forward(request, response);
        }
    }
}