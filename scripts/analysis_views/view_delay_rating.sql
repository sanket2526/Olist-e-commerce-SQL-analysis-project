CREATE VIEW view_delay_rating AS
SELECT 
    CASE 
        WHEN order_delivered_customer_date > order_estimated_delivery_date THEN 'Late'
        ELSE 'On Time'
    END AS delivery_status,
    ROUND(AVG(review_score), 1) AS avg_rating
FROM fact_orders_fixed
GROUP BY delivery_status;

