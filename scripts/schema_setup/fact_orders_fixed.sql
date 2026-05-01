CREATE TABLE fact_orders_fixed AS
SELECT 
	o.order_id,
    o.customer_id,
    o.order_purchase_timestamp,
    o.order_delivered_customer_date,
    o.order_estimated_delivery_date,
    o.order_status,
    
    p.total_payment,
    ra.review_score
FROM orders o 
LEFT JOIN (
	SELECT 
		order_id,
        SUM(payment_value) AS total_payment
	FROM order_payments
    GROUP BY order_id
) p ON o.order_id = p.order_id
LEFT JOIN review_agg_fixed2 ra 
ON o.order_id = ra.order_id;
