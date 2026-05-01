CREATE VIEW view_daywise_orders AS
SELECT 
    DAYNAME(order_purchase_timestamp) AS day,
    COUNT(*) AS orders
FROM fact_orders_fixed
GROUP BY day;
