CREATE TABLE fact_orders AS
SELECT 
	o.order_id,
    o.customer_id,
    o.order_purchase_timestamp,
    o.order_delivered_customer_date,
    o.order_estimated_delivery_date,
    o.order_status,
    
    op.total_payment,  								-- aggregated payment
    
    r.review_score    								-- review
FROM orders o 
LEFT JOIN (											-- aggregation of payments
	SELECT
		order_id,
        SUM(payment_value) AS total_payment
	FROM order_payments 
    GROUP BY order_id
) op ON o.order_id = op.order_id
LEFT JOIN order_reviews r 							-- reviews
ON o.order_id = r.order_id;

    