CREATE VIEW view_mon_rev_trend AS
SELECT
	DATE_FORMAT(order_purchase_timestamp, '%Y-%m') AS month,
    ROUND(SUM(total_payment),2) AS revenue
FROM fact_orders_fixed
GROUP BY month 
ORDER BY month;

