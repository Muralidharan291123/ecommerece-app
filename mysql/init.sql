-- init.sql: create additional databases and grant privileges
CREATE DATABASE IF NOT EXISTS userdb;
CREATE DATABASE IF NOT EXISTS productdb;
CREATE DATABASE IF NOT EXISTS orderdb;

-- Create/ensure user exists and grant privileges
CREATE USER IF NOT EXISTS 'ecom'@'%' IDENTIFIED BY 'ecompass';
GRANT ALL PRIVILEGES ON userdb.* TO 'ecom'@'%';
GRANT ALL PRIVILEGES ON productdb.* TO 'ecom'@'%';
GRANT ALL PRIVILEGES ON orderdb.* TO 'ecom'@'%';
FLUSH PRIVILEGES;
