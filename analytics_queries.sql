-- ==========================================
-- Business & Analytical SQL Queries
-- ==========================================

-- 1. Total Revenue by Product Category
SELECT 
    p.category,
    SUM(o.quantity) AS total_units_sold,
    SUM(o.quantity * p.unit_price) AS total_revenue
FROM orders o
INNER JOIN products p ON o.product_id = p.product_id
GROUP BY p.category
ORDER BY total_revenue DESC;

-- 2. Top Spending Customers (Customer Lifetime Value)
SELECT 
    c.customer_id,
    c.full_name,
    c.city,
    COUNT(o.order_id) AS total_orders,
    SUM(o.quantity * p.unit_price) AS total_spent
FROM customers c
INNER JOIN orders o ON c.customer_id = o.customer_id
INNER JOIN products p ON o.product_id = p.product_id
GROUP BY c.customer_id, c.full_name, c.city
ORDER BY total_spent DESC;

-- 3. City-Wise Sales Performance
SELECT 
    c.city,
    COUNT(DISTINCT c.customer_id) AS active_customers,
    SUM(o.quantity * p.unit_price) AS city_revenue
FROM customers c
INNER JOIN orders o ON c.customer_id = o.customer_id
INNER JOIN products p ON o.product_id = p.product_id
GROUP BY c.city
ORDER BY city_revenue DESC;

-- 4. High-Demand Products (HAVING Filter: More than 2 units sold)
SELECT 
    p.product_name,
    p.category,
    SUM(o.quantity) AS units_sold
FROM products p
INNER JOIN orders o ON p.product_id = o.product_id
GROUP BY p.product_name, p.category
HAVING SUM(o.quantity) > 2
ORDER BY units_sold DESC;

-- 5. Products Never Ordered (LEFT JOIN + NULL Check)
SELECT 
    p.product_id,
    p.product_name,
    p.category
FROM products p
LEFT JOIN orders o ON p.product_id = o.product_id
WHERE o.order_id IS NULL;

-- 6. Above-Average Value Orders (Subquery)
SELECT 
    o.order_id,
    c.full_name,
    p.product_name,
    (o.quantity * p.unit_price) AS order_total
FROM orders o
INNER JOIN customers c ON o.customer_id = c.customer_id
INNER JOIN products p ON o.product_id = p.product_id
WHERE (o.quantity * p.unit_price) > (
    SELECT AVG(o2.quantity * p2.unit_price)
    FROM orders o2
    INNER JOIN products p2 ON o2.product_id = p2.product_id
)
ORDER BY order_total DESC;
