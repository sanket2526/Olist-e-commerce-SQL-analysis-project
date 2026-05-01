CREATE VIEW view_clv AS
SELECT
	customer_id,
    ROUND(SUM(total_payment),2) AS clv
FROM fact_orders_fixed
GROUP BY customer_id
ORDER BY clv DESC
LIMIT 10;

