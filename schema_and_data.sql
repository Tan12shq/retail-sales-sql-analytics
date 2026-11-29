-- ==========================================
-- Retail Sales & Customer Analytics Database
-- Author: Tanishq Ghadge
-- Compatible with: SQLite, PostgreSQL, MySQL
-- ==========================================

-- 1. Customers Table
CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    city VARCHAR(50) NOT NULL,
    signup_date DATE NOT NULL
);

-- 2. Products Table
CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    category VARCHAR(50) NOT NULL,
    unit_price DECIMAL(10, 2) NOT NULL
);

-- 3. Orders Table (Normalized with Foreign Keys)
CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL CHECK (quantity > 0),
    order_date DATE NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

-- Insert Sample Customers
INSERT INTO customers (customer_id, full_name, city, signup_date) VALUES
(1, 'Aarav Sharma', 'Mumbai', '2026-01-12'),
(2, 'Priya Nair', 'Pune', '2026-02-05'),
(3, 'Rohan Verma', 'Mumbai', '2026-03-18'),
(4, 'Sneha Kulkarni', 'Bengaluru', '2026-04-02'),
(5, 'Kabir Joshi', 'Delhi', '2026-05-20');

-- Insert Sample Products
INSERT INTO products (product_id, product_name, category, unit_price) VALUES
(101, 'Wireless Gaming Mouse', 'Peripherals', 2499.00),
(102, 'Mechanical Keyboard', 'Peripherals', 4299.00),
(103, 'USB-C Laptop Hub', 'Accessories', 1899.00),
(104, '27-Inch IPS Monitor', 'Displays', 16500.00),
(105, 'Laptop Cooling Pad', 'Accessories', 1199.00);

-- Insert Sample Orders
INSERT INTO orders (order_id, customer_id, product_id, quantity, order_date) VALUES
(1001, 1, 101, 2, '2026-06-01'),
(1002, 2, 104, 1, '2026-06-03'),
(1003, 1, 102, 1, '2026-06-10'),
(1004, 3, 105, 3, '2026-06-15'),
(1005, 4, 103, 2, '2026-07-02'),
(1006, 5, 104, 1, '2026-07-08'),
(1007, 1, 105, 1, '2026-07-19'),
(1008, 3, 101, 1, '2026-08-04');
