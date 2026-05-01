CREATE VIEW view_avg_del_time AS
SELECT
	ROUND(AVG(DATEDIFF(order_delivered_customer_date, order_purchase_timestamp)), 2) AS avg_delivery_time
FROM fact_orders_fixed;

