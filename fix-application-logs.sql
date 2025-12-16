-- ========================================
-- LogMaster - Database Fix Script
-- ========================================
-- This script fixes the "Unknown column 'ts'" error
-- by ensuring application_logs table has correct schema

USE logmaster_db;

-- Drop and recreate application_logs table with correct schema
DROP TABLE IF EXISTS application_logs;

CREATE TABLE application_logs (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    ts TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    level VARCHAR(20) NOT NULL,
    event_type VARCHAR(100),
    service VARCHAR(100),
    message TEXT,
    INDEX idx_level (level),
    INDEX idx_ts (ts),
    INDEX idx_service (service)
) ENGINE=InnoDB;

-- Insert sample logs for testing
INSERT INTO application_logs (level, event_type, service, message) VALUES
    ('INFO', 'APP_START', 'system', 'Application LogMaster started successfully'),
    ('INFO', 'USER_LOGIN', 'auth-service', 'User alice@example.com logged in'),
    ('INFO', 'ORDER_CREATE', 'order-service', 'New order created successfully'),
    ('WARNING', 'LOW_STOCK', 'inventory-service', 'Product stock is running low'),
    ('WARNING', 'ORDER_CANCEL', 'order-service', 'Order cancelled by user'),
    ('ERROR', 'PAYMENT_FAILED', 'payment-service', 'Payment gateway timeout'),
    ('ERROR', 'DB_CONNECTION', 'system', 'Database connection pool exhausted'),
    ('INFO', 'ORDER_DELIVERED', 'order-service', 'Order delivered to customer'),
    ('INFO', 'USER_LOGOUT', 'auth-service', 'User logged out successfully'),
    ('INFO', 'CACHE_CLEAR', 'system', 'Application cache cleared');

SELECT '✅ Table application_logs created successfully' AS Status;
SELECT COUNT(*) AS 'Total Logs' FROM application_logs;

