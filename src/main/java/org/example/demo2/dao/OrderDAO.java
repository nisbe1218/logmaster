package org.example.demo2.dao;

import org.example.demo2.entity.Order;
import org.example.demo2.entity.OrderStatus;
import jakarta.ejb.Stateless;
import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;
import java.util.List;

@Stateless
public class OrderDAO {

    @PersistenceContext(unitName = "LogMasterPU")
    private EntityManager em;

    public void create(Order order) {
        em.persist(order);
        System.out.println("✅ OrderDAO.create() - Commande persistée");
    }

    public Order findById(Long id) {
        Order order = em.find(Order.class, id);
        System.out.println("🔍 OrderDAO.findById(" + id + ") - Résultat: " + (order != null ? "TROUVÉ" : "NULL"));
        return order;
    }

    public List<Order> findAll() {
        System.out.println("🔍 OrderDAO.findAll() - Début de la requête");

        List<Order> orders = em.createQuery(
                        "SELECT o FROM Order o ORDER BY o.orderDate DESC",
                        Order.class)
                .getResultList();

        System.out.println("✅ OrderDAO.findAll() - " + orders.size() + " commande(s) récupérée(s)");

        // Détails des commandes
        for (Order order : orders) {
            System.out.println("  - Order #" + order.getId()
                    + " | User: " + (order.getUser() != null ? order.getUser().getName() : "NULL")
                    + " | Total: " + order.getTotalAmount() + "€");
        }

        return orders;
    }

    public Order update(Order order) {
        Order updated = em.merge(order);
        System.out.println("✅ OrderDAO.update() - Commande mise à jour");
        return updated;
    }

    public void delete(Order order) {
        if (!em.contains(order)) {
            order = em.merge(order);
        }
        em.remove(order);
        System.out.println("✅ OrderDAO.delete() - Commande supprimée");
    }

    public List<Order> findByUserId(Long userId) {
        List<Order> orders = em.createQuery(
                        "SELECT o FROM Order o WHERE o.user.id = :userId",
                        Order.class)
                .setParameter("userId", userId)
                .getResultList();

        System.out.println("🔍 OrderDAO.findByUserId(" + userId + ") - " + orders.size() + " commande(s)");
        return orders;
    }

    public List<Order> findByStatus(OrderStatus status) {
        List<Order> orders = em.createQuery(
                        "SELECT o FROM Order o WHERE o.status = :status",
                        Order.class)
                .setParameter("status", status)
                .getResultList();

        System.out.println("🔍 OrderDAO.findByStatus(" + status + ") - " + orders.size() + " commande(s)");
        return orders;
    }

    public long countByStatus(OrderStatus status) {
        long count = em.createQuery(
                        "SELECT COUNT(o) FROM Order o WHERE o.status = :status",
                        Long.class)
                .setParameter("status", status)
                .getSingleResult();

        System.out.println("🔍 OrderDAO.countByStatus(" + status + ") - " + count + " commande(s)");
        return count;
    }

    public List<Order> findRecent(int limit) {
        List<Order> orders = em.createQuery(
                        "SELECT o FROM Order o ORDER BY o.orderDate DESC",
                        Order.class)
                .setMaxResults(limit)
                .getResultList();

        System.out.println("🔍 OrderDAO.findRecent(" + limit + ") - " + orders.size() + " commande(s)");
        return orders;
    }
}