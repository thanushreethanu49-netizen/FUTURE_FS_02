-- MySQL Database Schema for Mini CRM
-- Database Name: mini_crm

CREATE DATABASE IF NOT EXISTS mini_crm;
USE mini_crm;

-- Admin table
CREATE TABLE admin (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL
);

-- Products table
CREATE TABLE products (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    description TEXT,
    price DECIMAL(10,2),
    image VARCHAR(255)
);

-- Leads table
CREATE TABLE leads (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    phone VARCHAR(20),
    email VARCHAR(100),
    product_id INT,
    message TEXT,
    status ENUM('new', 'contacted', 'interested', 'not_interested', 'converted') DEFAULT 'new',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (product_id) REFERENCES products(id) ON DELETE SET NULL
);

-- Clients table
CREATE TABLE clients (
    id INT AUTO_INCREMENT PRIMARY KEY,
    lead_id INT,
    product_id INT,
    payment_status ENUM('pending', 'paid', 'failed') DEFAULT 'pending',
    confirmation_date DATE,
    FOREIGN KEY (lead_id) REFERENCES leads(id) ON DELETE CASCADE,
    FOREIGN KEY (product_id) REFERENCES products(id) ON DELETE SET NULL
);

-- Sample data inserts

-- Insert admin user (Note: In production, hash the password)
INSERT INTO admin (username, password) VALUES ('admin', 'password');

-- Insert sample products
INSERT INTO products (name, description, price, image) VALUES
('Web Development Service', 'Custom website development', 1500.00, 'web_dev.jpg'),
('Mobile App Development', 'iOS and Android app development', 3000.00, 'mobile_app.jpg'),
('SEO Optimization', 'Search engine optimization services', 800.00, 'seo.jpg'),
('Digital Marketing', 'Comprehensive digital marketing package', 1200.00, 'marketing.jpg');

-- Insert sample leads
INSERT INTO leads (name, phone, email, product_id, message, status) VALUES
('John Doe', '123-456-7890', 'john@example.com', 1, 'Interested in website development', 'new'),
('Jane Smith', '987-654-3210', 'jane@example.com', 2, 'Need a mobile app for my business', 'contacted'),
('Bob Johnson', '555-123-4567', 'bob@example.com', 3, 'Want to improve search rankings', 'qualified'),
('Alice Brown', '444-987-6543', 'alice@example.com', 4, 'Looking for marketing services', 'new');

-- Insert sample clients
INSERT INTO clients (lead_id, product_id, payment_status, confirmation_date) VALUES
(2, 2, 'paid', '2026-02-15'),
(3, 3, 'pending', NULL),
(4, 4, 'paid', '2026-02-10');