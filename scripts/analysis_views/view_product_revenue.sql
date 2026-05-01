CREATE VIEW view_product_revenue AS
SELECT 
	product_id,
    ROUND(SUM(price), 2) AS revenue
FROM fact_order_items
GROUP BY product_id
ORDER BY revenue DESC
LIMIT 10;

