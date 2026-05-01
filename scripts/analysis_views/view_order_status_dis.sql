CREATE VIEW view_order_status_dis AS
SELECT 
	order_status,
    COUNT(*) AS orders
FROM fact_orders_fixed
GROUP BY order_status;

