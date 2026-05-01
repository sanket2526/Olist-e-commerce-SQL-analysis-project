CREATE VIEW view_del_time_bucket AS
SELECT
	CASE
		WHEN DATEDIFF(order_delivered_customer_date, order_purchase_timestamp) <= 3 THEN 'Fast'
        WHEN DATEDIFF(order_delivered_customer_date, order_purchase_timestamp) <= 7 THEN 'Medium'
        ELSE 'Slow'
	END AS delivery_speed,
    COUNT(*) AS orders
FROM fact_orders_fixed
GROUP BY delivery_speed;

