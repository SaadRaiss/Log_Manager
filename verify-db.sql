-- Script to verify database structure
USE logmaster_db;

-- Show table structure
DESCRIBE application_logs;

-- Show sample data
SELECT * FROM application_logs LIMIT 5;

