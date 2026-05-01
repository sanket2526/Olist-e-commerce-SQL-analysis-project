CREATE VIEW view_peak_months AS
SELECT 
    MONTH(order_purchase_timestamp) AS month,
    COUNT(*) AS orders
FROM fact_orders_fixed
GROUP BY month
ORDER BY orders DESC;
