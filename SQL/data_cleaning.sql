-- ==========================================
-- AWS Redshift Customer Orders Analytics
-- Data Cleaning & Deduplication
-- ==========================================

-- ==========================================
-- Replace Missing Email Values
-- ==========================================

UPDATE stg_customers
SET email = 'unknown@example.com'
WHERE email IS NULL OR email = '';

------------------------------------------------

-- Replace Missing State Values

UPDATE stg_customers
SET state = 'UNKNOWN'
WHERE state IS NULL OR state = '';

------------------------------------------------

-- Replace Missing Order Amount with 0

UPDATE stg_orders
SET order_amount = 0
WHERE order_amount IS NULL;

------------------------------------------------
-- Remove Duplicate Customers
------------------------------------------------

DROP TABLE IF EXISTS dim_customers_clean;

CREATE TABLE dim_customers_clean AS

SELECT *
FROM
(
    SELECT *,
           ROW_NUMBER() OVER
           (
               PARTITION BY customer_id
               ORDER BY registration_date DESC
           ) AS rn
    FROM stg_customers
) t

WHERE rn = 1;

------------------------------------------------
-- Remove Duplicate Orders
------------------------------------------------

DROP TABLE IF EXISTS fact_orders_clean;

CREATE TABLE fact_orders_clean AS

SELECT *
FROM
(
    SELECT *,
           ROW_NUMBER() OVER
           (
               PARTITION BY order_id
               ORDER BY order_date DESC
           ) AS rn
    FROM stg_orders
) t

WHERE rn = 1;

------------------------------------------------
-- Reload Clean Data into Orders Fact Table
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