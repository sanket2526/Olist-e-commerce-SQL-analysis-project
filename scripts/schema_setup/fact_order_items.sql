CREATE TABLE fact_order_items AS 
SELECT 
	oi.order_id,
    o.customer_id,
    oi.product_id,
    oi.seller_id,
    
    oi.price,
    oi.freight_value,
    
    o.order_purchase_timestamp
FROM order_items oi
JOIN orders o 
ON oi.order_id = o.order_id;
