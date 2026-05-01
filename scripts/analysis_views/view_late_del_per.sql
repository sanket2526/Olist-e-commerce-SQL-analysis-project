CREATE VIEW view_late_del_per AS
SELECT 
	ROUND(100 * SUM(order_delivered_customer_date > order_estimated_delivery_date)/COUNT(*), 2) AS late_del_per
FROM fact_orders_fixed;

