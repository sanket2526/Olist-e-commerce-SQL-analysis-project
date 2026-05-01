CREATE TABLE dim_customers AS
SELECT 
	DISTINCT customer_id,
    customer_state
FROM customers;

CREATE TABLE dim_products AS
SELECT 
	product_id,
    product_category_name
FROM products;

CREATE TABLE dim_sellers AS
SELECT 
	seller_id
FROM sellers;
