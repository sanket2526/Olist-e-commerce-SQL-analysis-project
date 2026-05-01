CREATE VIEW view_catwise_revenue AS
SELECT 
    p.product_category_name,
    ROUND(SUM(f.price),2) AS revenue
FROM fact_order_items f
JOIN products p ON f.product_id = p.product_id
GROUP BY p.product_category_name
ORDER BY revenue DESC;
