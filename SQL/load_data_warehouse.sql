-- ==========================================
-- AWS Redshift Customer Orders Analytics
-- Load Data Warehouse
-- ==========================================

------------------------------------------------
-- Load Clean Customer Data into customers_dim
------------------------------------------------

INSERT INTO customers_dim
(
    customer_id,
    first_name,
    last_name,
    email,
    phone,
    gender,
    city,
    state,
    country,
    registration_date,
    customer_status
)

SELECT
    customer_id,
    first_name,
    last_name,
    email,
    phone,
    gender,
    city,
    state,
    country,
    TO_DATE(registration_date,'YYYY-MM-DD'),
    customer_status
FROM dim_customers_clean;

------------------------------------------------
-- Verify Customer Dimension Load
------------------------------------------------

SELECT COUNT(*) AS total_customers
FROM customers_dim;

------------------------------------------------
-- Load Clean Order Data into orders_fact
------------------------------------------------

TRUNCATE TABLE orders_fact;

INSERT INTO orders_fact
(
    order_id,
    customer_id,
    order_date,
    product_id,
    product_category,
    quantity,
    unit_price,
    discount,
    tax,
    shipping_cost,
    order_amount,
    payment_method,
    order_status,
    sales_region
)

SELECT
    order_id,
    customer_id,
    order_date,
    product_id,
    product_category,
    quantity,
    unit_price,
    discount,
    tax,
    shipping_cost,
    order_amount,
    payment_method,
    order_status,
    sales_region
FROM fact_orders_clean;

------------------------------------------------
-- Verify Orders Fact Load
------------------------------------------------

SELECT COUNT(*) AS total_orders
FROM orders_fact;