CREATE VIEW view_customer_type AS
SELECT
	CASE
		WHEN order_count = 1 THEN 'One-time'
        ELSE 'Repeat'
	END AS customer_type,
    COUNT(*) AS customers
FROM (
	SELECT 
		customer_id,
        COUNT(order_id) AS order_count
	FROM fact_orders_fixed
    GROUP BY customer_id
) t
GROUP BY customer_type;
