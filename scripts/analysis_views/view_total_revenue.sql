CREATE VIEW view_total_revenue AS
SELECT
	ROUND(SUM(total_payment),2) AS total_revenue
FROM fact_orders_fixed;
