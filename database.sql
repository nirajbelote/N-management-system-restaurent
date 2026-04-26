-- Database Creation
CREATE DATABASE IF NOT EXISTS neeraj_restaurant_manager;
USE neeraj_restaurant_manager;

-- Users Table
CREATE TABLE IF NOT EXISTS Users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    role ENUM('Admin', 'Staff') NOT NULL
);

-- Menu Table
CREATE TABLE IF NOT EXISTS Menu (
    menu_id INT AUTO_INCREMENT PRIMARY KEY,
    item_name VARCHAR(100) NOT NULL,
    price DECIMAL(10, 2) NOT NULL,
    category VARCHAR(50) NOT NULL
);

-- Tables Table
CREATE TABLE IF NOT EXISTS Tables (
    table_id INT AUTO_INCREMENT PRIMARY KEY,
    table_number INT UNIQUE NOT NULL,
    status ENUM('Available', 'Occupied') DEFAULT 'Available'
);

-- Orders Table
CREATE TABLE IF NOT EXISTS Orders (
    order_id INT AUTO_INCREMENT PRIMARY KEY,
    table_id INT NOT NULL,
    total_amount DECIMAL(10, 2) DEFAULT 0.00,
    status ENUM('Pending', 'Preparing', 'Served') DEFAULT 'Pending',
    date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (table_id) REFERENCES Tables(table_id) ON DELETE CASCADE
);

-- Order Items Table
CREATE TABLE IF NOT EXISTS Order_Items (
    id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT NOT NULL,
    menu_id INT NOT NULL,
    quantity INT NOT NULL,
    FOREIGN KEY (order_id) REFERENCES Orders(order_id) ON DELETE CASCADE,
    FOREIGN KEY (menu_id) REFERENCES Menu(menu_id) ON DELETE CASCADE
);

-- Insert Sample Data
INSERT INTO Users (name, email, password, role) VALUES 
('Neeraj Admin', 'admin@gmail.com', '$2b$10$grH7P/5FV.1cUuYnzj9hF.NU1IxXko8rjqMPUFUbdJLwHlSig1OzG', 'Admin'), 
('Staff One', 'staff@gmail.com', '$2b$10$grH7P/5FV.1cUuYnzj9hF.NU1IxXko8rjqMPUFUbdJLwHlSig1OzG', 'Staff'); 

INSERT INTO Menu (item_name, price, category) VALUES 
('Margherita Pizza', 12.99, 'Main Course'),
('Caesar Salad', 8.50, 'Starters'),
('Spaghetti Bolognese', 14.99, 'Main Course'),
('Chocolate Lava Cake', 6.99, 'Desserts'),
('Mojito', 5.50, 'Beverages');

INSERT INTO Tables (table_number, status) VALUES 
(1, 'Available'),
(2, 'Occupied'),
(3, 'Available'),
(4, 'Available'),
(5, 'Available');

INSERT INTO Orders (table_id, total_amount, status) VALUES 
(2, 21.49, 'Pending');

INSERT INTO Order_Items (order_id, menu_id, quantity) VALUES 
(1, 1, 1),
(1, 2, 1);

-- =========================================
-- REQUIRED SQL QUERIES FOR MINI PROJECT
-- =========================================

-- 1. SELECT query with JOIN (Orders + Menu + Order_Items)
-- This gets the bill details for a specific order
/*
SELECT o.order_id, t.table_number, m.item_name, m.price, oi.quantity, (m.price * oi.quantity) as subtotal, o.total_amount
FROM Orders o
JOIN Tables t ON o.table_id = t.table_id
JOIN Order_Items oi ON o.order_id = oi.order_id
JOIN Menu m ON oi.menu_id = m.menu_id
WHERE o.order_id = 1;
*/

-- 2. UPDATE order status
-- Updates the status of an order from Pending to Preparing
/*
UPDATE Orders 
SET status = 'Preparing' 
WHERE order_id = 1;
*/

-- 3. DELETE menu item
-- Deletes a specific item from the menu
/*
DELETE FROM Menu 
WHERE menu_id = 5;
*/
