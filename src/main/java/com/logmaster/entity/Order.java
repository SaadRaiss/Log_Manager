package com.logmaster.entity;

import java.math.BigDecimal;
import java.sql.Timestamp;

public class Order {
    private Long id;
    private User user;
    private BigDecimal totalAmount;
    private Timestamp orderDate;
    private OrderStatus status;
    private String shippingAddress;

    public Long getId() { return id; }
    public User getUser() { return user; }
    public BigDecimal getTotalAmount() { return totalAmount; }
    public Timestamp getOrderDate() { return orderDate; }
    public OrderStatus getStatus() { return status; }
    public String getShippingAddress() { return shippingAddress; }

    public void setId(Long id) { this.id = id; }
    public void setUser(User user) { this.user = user; }
    public void setTotalAmount(BigDecimal totalAmount) { this.totalAmount = totalAmount; }
    public void setOrderDate(Timestamp orderDate) { this.orderDate = orderDate; }
    public void setStatus(OrderStatus status) { this.status = status; }
    public void setShippingAddress(String shippingAddress) { this.shippingAddress = shippingAddress; }
}
