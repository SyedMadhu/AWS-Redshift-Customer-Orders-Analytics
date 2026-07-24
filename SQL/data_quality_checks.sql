-- ==========================================
-- AWS Redshift Customer Orders Analytics
-- Data Quality Checks
-- ==========================================

-- ==========================================
-- Check Total Records in Staging Tables
-- ==========================================

SELECT COUNT(*) AS total_customers
FROM stg_customers;

SELECT COUNT(*) AS total_orders
FROM stg_orders;

------------------------------------------------
-- Check Duplicate Customers
------------------------------------------------

SELECT
    customer_id,
    COUNT(*) AS duplicate_count
FROM stg_customers
GROUP BY customer_id
HAVING COUNT(*) > 1;

------------------------------------------------
-- Check Duplicate Orders
------------------------------------------------

SELECT
    order_id,
    COUNT(*) AS duplicate_count
FROM stg_orders
GROUP BY order_id
HAVING COUNT(*) > 1;

------------------------------------------------
-- Check Missing Emails
------------------------------------------------

SELECT *
FROM stg_customers
WHERE email IS NULL
   OR email = '';

------------------------------------------------
-- Check Missing State
------------------------------------------------

SELECT *
FROM stg_customers
WHERE state IS NULL
   OR state = '';

------------------------------------------------
-- Check Missing Order Amount
------------------------------------------------

SELECT *
FROM stg_orders
WHERE order_amount IS NULL;

------------------------------------------------
-- Verify Loaded Data (Sample Records)
------------------------------------------------

SELECT *
FROM stg_customers
LIMIT 10;

SELECT *
FROM stg_orders
LIMIT 10;