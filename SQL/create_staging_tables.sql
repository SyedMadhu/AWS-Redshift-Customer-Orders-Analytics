-- ==========================================
-- Create Staging Tables
-- ==========================================

CREATE TABLE stg_customers (
    customer_id INT,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(100),
    phone VARCHAR(20),
    gender VARCHAR(10),
    city VARCHAR(100),
    state VARCHAR(50),
    country VARCHAR(50),
    registration_date VARCHAR(30),
    customer_status VARCHAR(20)
);

------------------------------------------------

CREATE TABLE stg_orders (
    order_id INT,
    customer_id INT,
    order_date DATE,
    product_id INT,
    product_category VARCHAR(50),
    quantity INT,
    unit_price DECIMAL(10,2),
    discount DECIMAL(10,2),
    tax DECIMAL(10,2),
    shipping_cost DECIMAL(10,2),
    order_amount DECIMAL(10,2),
    payment_method VARCHAR(20),
    order_status VARCHAR(20),
    sales_region VARCHAR(20)
);

------------------------------------------------

CREATE TABLE customers_dim (
    customer_id INT PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(100),
    phone VARCHAR(20),
    gender CHAR(1),
    city VARCHAR(100),
    state VARCHAR(100),
    country VARCHAR(100),
    registration_date DATE,
    customer_status VARCHAR(20)
);

------------------------------------------------

CREATE TABLE orders_fact (
    order_id INT,
    customer_id INT,
    order_date DATE,
    product_id INT,
    product_category VARCHAR(50),
    quantity INT,
    unit_price DECIMAL(10,2),
    discount DECIMAL(10,2),
    tax DECIMAL(10,2),
    shipping_cost DECIMAL(10,2),
    order_amount DECIMAL(10,2),
    payment_method VARCHAR(20),
    order_status VARCHAR(20),
    sales_region VARCHAR(20)
);