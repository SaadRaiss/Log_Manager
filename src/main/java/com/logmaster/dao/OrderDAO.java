package com.logmaster.dao;

import com.logmaster.entity.Order;
import com.logmaster.entity.OrderStatus;
import com.logmaster.entity.User;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class OrderDAO {

    public Order create(Order o) throws SQLException {
        String sql = "INSERT INTO orders(user_id,total_amount,order_date,status,shipping_address) VALUES(?,?,?,?,?)";
        try (Connection c = DB.getConnection();
             PreparedStatement ps = c.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {

            ps.setLong(1, o.getUser().getId());
            ps.setBigDecimal(2, o.getTotalAmount());
            ps.setTimestamp(3, o.getOrderDate());
            ps.setString(4, o.getStatus().name());
            ps.setString(5, o.getShippingAddress());

            ps.executeUpdate();

            try (ResultSet keys = ps.getGeneratedKeys()) {
                if (keys.next()) o.setId(keys.getLong(1));
            }
            return o;
        }
    }

    public Order findById(Long id) throws SQLException {
        String sql = "SELECT o.id, o.total_amount, o.order_date, o.status, o.shipping_address, " +
                     "u.id AS uid, u.name AS uname, u.email AS uemail " +
                     "FROM orders o " +
                     "JOIN users u ON u.id = o.user_id " +
                     "WHERE o.id = ?";
        try (Connection c = DB.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setLong(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (!rs.next()) return null;
                return map(rs);
            }
        }
    }

    public List<Order> findAll() throws SQLException {
        String sql = "SELECT o.id, o.total_amount, o.order_date, o.status, o.shipping_address, " +
                     "u.id AS uid, u.name AS uname, u.email AS uemail " +
                     "FROM orders o " +
                     "JOIN users u ON u.id = o.user_id " +
                     "ORDER BY o.order_date DESC";
        try (Connection c = DB.getConnection();
             PreparedStatement ps = c.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            List<Order> out = new ArrayList<>();
            while (rs.next()) out.add(map(rs));
            return out;
        }
    }

    public void updateStatus(long id, OrderStatus status) throws SQLException {
        String sql = "UPDATE orders SET status=? WHERE id=?";
        try (Connection c = DB.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setString(1, status.name());
            ps.setLong(2, id);
            ps.executeUpdate();
        }
    }

    public void delete(long id) throws SQLException {
        String sql = "DELETE FROM orders WHERE id=?";
        try (Connection c = DB.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setLong(1, id);
            ps.executeUpdate();
        }
    }

    public long countByStatus(OrderStatus status) throws SQLException {
        String sql = "SELECT COUNT(*) FROM orders WHERE status=?";
        try (Connection c = DB.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setString(1, status.name());
            try (ResultSet rs = ps.executeQuery()) {
                rs.next();
                return rs.getLong(1);
            }
        }
    }

    private Order map(ResultSet rs) throws SQLException {
        User u = new User();
        u.setId(rs.getLong("uid"));
        u.setName(rs.getString("uname"));
        u.setEmail(rs.getString("uemail"));

        Order o = new Order();
        o.setId(rs.getLong("id"));
        o.setUser(u);
        o.setTotalAmount(rs.getBigDecimal("total_amount"));
        o.setOrderDate(rs.getTimestamp("order_date"));
        o.setStatus(OrderStatus.valueOf(rs.getString("status")));
        o.setShippingAddress(rs.getString("shipping_address"));
        return o;
    }
}
