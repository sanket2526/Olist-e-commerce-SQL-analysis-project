CREATE VIEW view_aov AS
SELECT 
	ROUND(SUM(total_payment)/COUNT(order_id),2) AS aov
FROM fact_orders_fixed;

