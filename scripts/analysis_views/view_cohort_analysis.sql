CREATE VIEW view_cohort_analysis AS
SELECT 
    customer_id,
    MIN(DATE_FORMAT(order_purchase_timestamp,'%Y-%m')) AS cohort_month
FROM fact_orders_fixed
GROUP BY customer_id;

