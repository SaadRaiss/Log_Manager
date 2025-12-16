package com.logmaster.service;

import com.logmaster.dao.LogDAO;
import com.logmaster.dao.OrderDAO;
import com.logmaster.dao.ProductDAO;
import com.logmaster.dao.UserDAO;
import com.logmaster.entity.*;

import java.math.BigDecimal;
import java.sql.Timestamp;
import java.time.Instant;
import java.util.List;

public class OrderService {

    private final OrderDAO orderDAO = new OrderDAO();
    private final UserDAO userDAO = new UserDAO();
    private final ProductDAO productDAO = new ProductDAO();
    private final LogDAO logDAO = new LogDAO();

    public List<Order> listAll() throws Exception {
        return orderDAO.findAll();
    }

    public Order findById(long id) throws Exception {
        return orderDAO.findById(id);
    }

    public void delete(long id) throws Exception {
        orderDAO.delete(id);
        logDAO.insert("WARNING", "ORDER_DELETE", "order-service", "Order deleted id=" + id);
    }

    public void updateStatus(long id, OrderStatus status) throws Exception {
        orderDAO.updateStatus(id, status);
        logDAO.insert("INFO", "ORDER_STATUS", "order-service", "Order id=" + id + " -> " + status);
    }

    public void cancel(long id, String reason) throws Exception {
        orderDAO.updateStatus(id, OrderStatus.CANCELLED);
        logDAO.insert("WARNING", "ORDER_CANCEL", "order-service", "Order id=" + id + " cancelled: " + reason);
    }

    public void createSimpleOrder(
            String userName,
            String userEmail,
            String address,
            String productName,
            String category,
            BigDecimal price,
            int qty
    ) throws Exception {

        // User
        User u = userDAO.findByEmail(userEmail);
        if (u == null) {
            u = new User();
            u.setName(userName);
            u.setEmail(userEmail);
            u.setPassword("demo"); // placeholder
            userDAO.create(u);
        }

        // Product (optional)
        Product p = productDAO.findByName(productName);
        if (p == null) {
            p = new Product();
            p.setName(productName);
            p.setCategory(category);
            p.setPrice(price);
            p.setStock(999); // demo stock
            productDAO.create(p);
        } else {
            // si tu veux: stock -= qty
            productDAO.decrementStock(p.getId(), qty);
        }

        BigDecimal total = price.multiply(BigDecimal.valueOf(qty));

        Order o = new Order();
        o.setUser(u);
        o.setTotalAmount(total);
        o.setOrderDate(Timestamp.from(Instant.now()));
        o.setStatus(OrderStatus.PENDING);
        o.setShippingAddress(address);

        orderDAO.create(o);

        // ✅ ici on log avec email (String), pas User
        logDAO.insert("INFO", "ORDER_CREATE", "order-service",
                "Order created id=" + o.getId() + ", user=" + u.getEmail() + ", total=" + total);
    }
}
