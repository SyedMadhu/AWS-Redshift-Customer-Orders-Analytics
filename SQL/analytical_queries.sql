-- ==========================================
-- AWS Redshift Customer Orders Analytics
-- Analytical Queries
-- ==========================================

------------------------------------------------
-- 1. Top 10 Customers by Revenue
------------------------------------------------

SELECT
    c.customer_id,
    c.first_name,
    c.last_name,
    SUM(o.order_amount) AS revenue
FROM customers_dim c
JOIN orders_fact o
ON c.customer_id = o.customer_id
GROUP BY
    c.customer_id,
    c.first_name,
    c.last_name
ORDER BY revenue DESC
LIMIT 10;

------------------------------------------------
-- 2. Revenue by State
------------------------------------------------

SELECT
    c.state,
    SUM(o.order_amount) AS total_revenue
FROM customers_dim c
JOIN orders_fact o
ON c.customer_id = o.customer_id
GROUP BY c.state
ORDER BY total_revenue DESC;

------------------------------------------------
-- 3. Total Orders and Revenue by Customer
------------------------------------------------

SELECT
    c.customer_id,
    c.first_name,
    c.last_name,
    COUNT(o.order_id) AS total_orders,
    SUM(o.order_amount) AS total_revenue
FROM customers_dim c
JOIN orders_fact o
ON c.customer_id = o.customer_id
GROUP BY
    c.customer_id,
    c.first_name,
    c.last_name
ORDER BY total_revenue DESC;

------------------------------------------------
-- 4. Average Order Value by Customer
------------------------------------------------

SELECT
    c.customer_id,
    c.first_name,
    c.last_name,
    AVG(o.order_amount) AS average_order_value
FROM customers_dim c
JOIN orders_fact o
ON c.customer_id = o.customer_id
GROUP BY
    c.customer_id,
    c.first_name,
    c.last_name
ORDER BY average_order_value DESC;

------------------------------------------------
-- 5. Revenue by Product Category
------------------------------------------------

SELECT
    product_category,
    SUM(order_amount) AS total_revenue
FROM orders_fact
GROUP BY product_category
ORDER BY total_revenue DESC
LIMIT 10;

------------------------------------------------
-- 6. Monthly Sales Trend
------------------------------------------------

SELECT
    DATE_TRUNC('month', order_date) AS month,
    SUM(order_amount) AS total_sales
FROM orders_fact
GROUP BY DATE_TRUNC('month', order_date)
ORDER BY month;

------------------------------------------------
-- 7. Top 5 Customers by Number of Orders
------------------------------------------------

SELECT
    c.customer_id,
    c.first_name,
    c.last_name,
    COUNT(o.order_id) AS total_orders
FROM customers_dim c
JOIN orders_fact o
ON c.customer_id = o.customer_id
GROUP BY
    c.customer_id,
    c.first_name,
    c.last_name
ORDER BY total_orders DESC
LIMIT 5;