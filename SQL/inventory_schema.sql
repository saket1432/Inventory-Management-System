-- Inventory Management System Database Schema
-- Version 2.0 - Security Hardened
-- 
-- Instructions:
-- 1. Create a database named 'inventory'
-- 2. Run this script to create all required tables
-- 3. Configure your database credentials in lib/DBCredentials.xml

CREATE DATABASE IF NOT EXISTS inventory;
USE inventory;

-- Users table for authentication and role management
CREATE TABLE users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    phone VARCHAR(20),
    username VARCHAR(50) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    usertype ENUM('ADMINISTRATOR', 'EMPLOYEE') NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- User login logs for audit trail
CREATE TABLE userlogs (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) NOT NULL,
    in_time DATETIME,
    out_time DATETIME,
    login_date DATE DEFAULT CURRENT_DATE(),
    FOREIGN KEY (username) REFERENCES users(username) ON DELETE CASCADE
);

-- Suppliers table
CREATE TABLE suppliers (
    id INT AUTO_INCREMENT PRIMARY KEY,
    suppliercode VARCHAR(20) UNIQUE NOT NULL,
    fullname VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    mobile VARCHAR(20),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Customers table
CREATE TABLE customers (
    id INT AUTO_INCREMENT PRIMARY KEY,
    customercode VARCHAR(20) UNIQUE NOT NULL,
    fullname VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    phone VARCHAR(20),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Products table
CREATE TABLE products (
    id INT AUTO_INCREMENT PRIMARY KEY,
    productcode VARCHAR(20) UNIQUE NOT NULL,
    productname VARCHAR(100) NOT NULL,
    costprice DECIMAL(10,2) NOT NULL,
    sellprice DECIMAL(10,2) NOT NULL,
    brand VARCHAR(50),
    suppliercode VARCHAR(20),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (suppliercode) REFERENCES suppliers(suppliercode) ON DELETE SET NULL
);

-- Current stock inventory
CREATE TABLE currentstock (
    productcode VARCHAR(20) PRIMARY KEY,
    quantity INT NOT NULL DEFAULT 0,
    last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (productcode) REFERENCES products(productcode) ON DELETE CASCADE
);

-- Sales transactions
CREATE TABLE sales (
    id INT AUTO_INCREMENT PRIMARY KEY,
    customercode VARCHAR(20),
    productcode VARCHAR(20),
    quantity INT NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    total DECIMAL(10,2) NOT NULL,
    date DATETIME DEFAULT CURRENT_TIMESTAMP,
    username VARCHAR(50),
    FOREIGN KEY (customercode) REFERENCES customers(customercode) ON DELETE SET NULL,
    FOREIGN KEY (productcode) REFERENCES products(productcode) ON DELETE SET NULL,
    FOREIGN KEY (username) REFERENCES users(username) ON DELETE SET NULL
);

-- Purchase orders/transactions
CREATE TABLE purchases (
    id INT AUTO_INCREMENT PRIMARY KEY,
    suppliercode VARCHAR(20),
    productcode VARCHAR(20),
    quantity INT NOT NULL,
    costprice DECIMAL(10,2) NOT NULL,
    total DECIMAL(10,2) NOT NULL,
    date DATETIME DEFAULT CURRENT_TIMESTAMP,
    username VARCHAR(50),
    FOREIGN KEY (suppliercode) REFERENCES suppliers(suppliercode) ON DELETE SET NULL,
    FOREIGN KEY (productcode) REFERENCES products(productcode) ON DELETE SET NULL,
    FOREIGN KEY (username) REFERENCES users(username) ON DELETE SET NULL
);

-- Insert default admin user (password should be changed immediately)
INSERT INTO users (name, location, phone, username, password, usertype) VALUES
('System Administrator', 'Main Office', '000-000-0000', 'admin', 'admin', 'ADMINISTRATOR'),
('Default Employee', 'Store', '000-000-0001', 'employee', 'employee', 'EMPLOYEE');

-- Sample data for testing (optional)
-- INSERT INTO suppliers (suppliercode, fullname, location, mobile) VALUES
-- ('SUP001', 'ABC Supplies Ltd.', 'New York', '555-0001'),
-- ('SUP002', 'XYZ Trading Co.', 'Los Angeles', '555-0002');

-- INSERT INTO customers (customercode, fullname, location, phone) VALUES
-- ('CUST001', 'John Doe', 'Chicago', '555-1001'),
-- ('CUST002', 'Jane Smith', 'Houston', '555-1002');

-- INSERT INTO products (productcode, productname, costprice, sellprice, brand, suppliercode) VALUES
-- ('PROD001', 'Sample Product 1', 10.00, 15.00, 'Brand A', 'SUP001'),
-- ('PROD002', 'Sample Product 2', 20.00, 30.00, 'Brand B', 'SUP002');

-- INSERT INTO currentstock (productcode, quantity) VALUES
-- ('PROD001', 100),
-- ('PROD002', 50);

-- Create indexes for better performance
CREATE INDEX idx_users_username ON users(username);
CREATE INDEX idx_products_code ON products(productcode);
CREATE INDEX idx_customers_code ON customers(customercode);
CREATE INDEX idx_suppliers_code ON suppliers(suppliercode);
CREATE INDEX idx_sales_date ON sales(date);
CREATE INDEX idx_purchases_date ON purchases(date);
CREATE INDEX idx_userlogs_username ON userlogs(username);

-- Create views for common queries
CREATE VIEW product_inventory AS
SELECT 
    p.productcode,
    p.productname,
    p.brand,
    p.costprice,
    p.sellprice,
    cs.quantity,
    s.fullname as supplier_name
FROM products p
LEFT JOIN currentstock cs ON p.productcode = cs.productcode
LEFT JOIN suppliers s ON p.suppliercode = s.suppliercode;

CREATE VIEW sales_summary AS
SELECT 
    s.id,
    s.date,
    c.fullname as customer_name,
    p.productname,
    s.quantity,
    s.price,
    s.total,
    u.name as sold_by
FROM sales s
LEFT JOIN customers c ON s.customercode = c.customercode
LEFT JOIN products p ON s.productcode = p.productcode
LEFT JOIN users u ON s.username = u.username;

COMMIT;