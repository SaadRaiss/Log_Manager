package com.logmaster.service;

import com.logmaster.dao.LogDAO;
import com.logmaster.dao.OrderDAO;
import com.logmaster.dto.DashboardStats;
import com.logmaster.entity.OrderStatus;

public class DashboardService {

    private final OrderDAO orderDAO = new OrderDAO();
    private final LogDAO logDAO = new LogDAO();

    public DashboardStats getDashboardStats() throws Exception {
        DashboardStats stats = new DashboardStats();

        stats.setPendingOrders(orderDAO.countByStatus(OrderStatus.PENDING));
        stats.setConfirmedOrders(orderDAO.countByStatus(OrderStatus.CONFIRMED));
        stats.setProcessingOrders(orderDAO.countByStatus(OrderStatus.PROCESSING));
        stats.setShippedOrders(orderDAO.countByStatus(OrderStatus.SHIPPED));
        stats.setDeliveredOrders(orderDAO.countByStatus(OrderStatus.DELIVERED));
        stats.setCancelledOrders(orderDAO.countByStatus(OrderStatus.CANCELLED));

        stats.setErrorCount(logDAO.countErrorLogs());
        stats.setWarningCount(logDAO.countWarningLogs());
        stats.setRecentLogs(logDAO.getRecentLogs(10));

        return stats;
    }
}
