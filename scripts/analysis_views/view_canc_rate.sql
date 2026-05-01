CREATE VIEW view_canc_rate AS
SELECT 
	ROUND(100 * SUM(order_status = 'canceled')/COUNT(*), 2) AS cancellation_rate
FROM fact_orders_fixed;

SELECT
	*
FROM view_canc_rate;
