@echo off
echo =====================================
echo LogMaster Database Fix Script
echo =====================================
echo.
echo This will fix the database schema errors.
echo.
echo Prerequisites:
echo 1. XAMPP MySQL is running
echo 2. Database 'logmaster_db' exists
echo.
pause

echo.
echo Connecting to MySQL and fixing schema...
echo.

cd /d C:\xampp\mysql\bin

mysql -u root -e "USE logmaster_db; DROP TABLE IF EXISTS application_logs; CREATE TABLE application_logs (id BIGINT AUTO_INCREMENT PRIMARY KEY, ts TIMESTAMP DEFAULT CURRENT_TIMESTAMP, level VARCHAR(20) NOT NULL, event_type VARCHAR(100), service VARCHAR(100), message TEXT) ENGINE=InnoDB; INSERT INTO application_logs (level, event_type, service, message) VALUES ('INFO', 'USER_LOGIN', 'AuthService', 'User alice@example.com logged in successfully'), ('INFO', 'ORDER_CREATED', 'OrderService', 'New order #1 created'), ('WARNING', 'LOW_STOCK', 'InventoryService', 'Product Laptop Dell XPS stock is low'), ('ERROR', 'PAYMENT_FAILED', 'PaymentService', 'Payment gateway timeout'), ('INFO', 'ORDER_DELIVERED', 'OrderService', 'Order #1 delivered to customer');"

if %ERRORLEVEL% == 0 (
    echo.
    echo =====================================
    echo SUCCESS! Database fixed.
    echo =====================================
    echo.
    echo Next steps:
    echo 1. Redeploy your application in IntelliJ
    echo 2. Refresh your browser with Ctrl+F5
    echo 3. Test the Dashboard and Logs pages
    echo.
) else (
    echo.
    echo =====================================
    echo ERROR! Failed to fix database.
    echo =====================================
    echo.
    echo Possible issues:
    echo 1. XAMPP MySQL is not running
    echo 2. Database 'logmaster_db' does not exist
    echo 3. MySQL path is incorrect
    echo.
    echo Try running schema.sql manually in phpMyAdmin
    echo.
)

pause

