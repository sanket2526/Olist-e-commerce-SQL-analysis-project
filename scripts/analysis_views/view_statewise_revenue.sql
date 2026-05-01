CREATE VIEW view_statewise_revenue AS
SELECT 
    c.customer_state,
    ROUND(SUM(f.total_payment),2) AS revenue
FROM fact_orders_fixed f
JOIN customers c ON f.customer_id = c.customer_id
GROUP BY c.customer_state
ORDER BY revenue DESC;

SELECT * FROM view_statewise_revenue;
