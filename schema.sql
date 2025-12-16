-- LogMaster Database Schema
-- Execute this in XAMPP phpMyAdmin or MySQL console

CREATE DATABASE IF NOT EXISTS logmaster_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE logmaster_db;

-- Table: users
CREATE TABLE IF NOT EXISTS users (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

-- Table: products
CREATE TABLE IF NOT EXISTS products (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    category VARCHAR(100),
    price DECIMAL(10, 2) NOT NULL,
    stock INT DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

-- Table: orders
CREATE TABLE IF NOT EXISTS orders (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    user_id BIGINT NOT NULL,
    total_amount DECIMAL(10, 2) NOT NULL,
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(50) NOT NULL,
    shipping_address TEXT,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
) ENGINE=InnoDB;

-- Table: order_items
CREATE TABLE IF NOT EXISTS order_items (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    order_id BIGINT NOT NULL,
    product_id BIGINT NOT NULL,
    quantity INT NOT NULL,
    unit_price DECIMAL(10, 2) NOT NULL,
    FOREIGN KEY (order_id) REFERENCES orders(id) ON DELETE CASCADE,
    FOREIGN KEY (product_id) REFERENCES products(id) ON DELETE CASCADE
) ENGINE=InnoDB;

-- Table: application_logs
CREATE TABLE IF NOT EXISTS application_logs (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    ts TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    level VARCHAR(20) NOT NULL,
    event_type VARCHAR(100),
    service VARCHAR(100),
    message TEXT
) ENGINE=InnoDB;

-- Insert sample data for testing
INSERT INTO users (name, email) VALUES
    ('Alice Martin', 'alice@example.com'),
    ('Bob Smith', 'bob@example.com'),
    ('Charlie Brown', 'charlie@example.com');

INSERT INTO products (name, category, price, stock) VALUES
    ('Laptop Dell XPS', 'Electronics', 1200.00, 10),
    ('Mouse Logitech', 'Accessories', 25.00, 50),
    ('Keyboard Mechanical', 'Accessories', 89.00, 30),
    ('Monitor 4K', 'Electronics', 450.00, 15);

-- Insert sample logs
INSERT INTO application_logs (level, event_type, service, message) VALUES
    ('INFO', 'USER_LOGIN', 'AuthService', 'User alice@example.com logged in successfully'),
    ('INFO', 'ORDER_CREATED', 'OrderService', 'New order #1 created'),
    ('WARNING', 'LOW_STOCK', 'InventoryService', 'Product Laptop Dell XPS stock is low'),
    ('ERROR', 'PAYMENT_FAILED', 'PaymentService', 'Payment gateway timeout'),
    ('INFO', 'ORDER_DELIVERED', 'OrderService', 'Order #1 delivered to customer');

