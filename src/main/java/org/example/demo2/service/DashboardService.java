package org.example.demo2.service;

import org.example.demo2.dao.LogDAO;
import org.example.demo2.dao.OrderDAO;
import org.example.demo2.dto.DashboardStats;
import org.example.demo2.entity.OrderStatus;
import jakarta.ejb.EJB;
import jakarta.ejb.Stateless;

@Stateless
public class DashboardService {

    @EJB
    private OrderDAO orderDAO;

    @EJB
    private LogDAO logDAO;

    public DashboardStats getDashboardStats() {
        DashboardStats stats = new DashboardStats();

        // PostgreSQL/MySQL
        stats.setPendingOrders(orderDAO.countByStatus(OrderStatus.PENDING));
        stats.setConfirmedOrders(orderDAO.countByStatus(OrderStatus.CONFIRMED));
        stats.setProcessingOrders(orderDAO.countByStatus(OrderStatus.PROCESSING));
        stats.setShippedOrders(orderDAO.countByStatus(OrderStatus.SHIPPED));
        stats.setDeliveredOrders(orderDAO.countByStatus(OrderStatus.DELIVERED));
        stats.setCancelledOrders(orderDAO.countByStatus(OrderStatus.CANCELLED));

        // MongoDB
        stats.setErrorCount(logDAO.countErrorLogs());
        stats.setWarningCount(logDAO.countWarningLogs());
        stats.setTopActiveUsers(logDAO.getTopActiveUsers(5));
        stats.setEventStatistics(logDAO.getEventStatistics());
        stats.setErrorsByService(logDAO.getErrorsByServiceLast24h());
        stats.setRecentLogs(logDAO.getRecentLogs(10));

        return stats;
    }
}
