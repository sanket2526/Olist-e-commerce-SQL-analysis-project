CREATE VIEW view_total_customers AS
SELECT 
	COUNT(DISTINCT customer_id)
FROM fact_orders_fixed;