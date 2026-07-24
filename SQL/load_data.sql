-- ==========================================
-- Load Data from Amazon S3 into Staging Tables
-- ==========================================

COPY stg_customers
FROM 's3://madhu-redshift-demo-2026/customers_1000.csv'
IAM_ROLE 'arn:aws:iam::630589799952:role/service-role/AmazonRedshift-CommandsAccessRole-20260724T001740'
CSV
IGNOREHEADER 1;

COPY stg_orders
FROM 's3://madhu-redshift-demo-2026/orders_5000.csv'
IAM_ROLE 'arn:aws:iam::630589799952:role/service-role/AmazonRedshift-CommandsAccessRole-20260724T001740'
CSV
IGNOREHEADER 1;