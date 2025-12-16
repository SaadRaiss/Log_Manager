-- Fix LogMaster Database Schema
-- Run this to fix the column name issue

USE logmaster_db;

-- Drop and recreate application_logs table with correct schema
DROP TABLE IF EXISTS application_logs;

CREATE TABLE application_logs (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    ts TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    level VARCHAR(20) NOT NULL,
    event_type VARCHAR(100),
    service VARCHAR(100),
    message TEXT
) ENGINE=InnoDB;

-- Insert sample logs
INSERT INTO application_logs (level, event_type, service, message) VALUES
    ('INFO', 'USER_LOGIN', 'AuthService', 'User alice@example.com logged in successfully'),
    ('INFO', 'ORDER_CREATED', 'OrderService', 'New order #1 created'),
    ('WARNING', 'LOW_STOCK', 'InventoryService', 'Product Laptop Dell XPS stock is low'),
    ('ERROR', 'PAYMENT_FAILED', 'PaymentService', 'Payment gateway timeout'),
    ('INFO', 'ORDER_DELIVERED', 'OrderService', 'Order #1 delivered to customer');

