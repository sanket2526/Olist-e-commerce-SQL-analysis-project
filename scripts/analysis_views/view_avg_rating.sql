CREATE VIEW view_avg_rating AS
SELECT
	ROUND(AVG(review_score), 1) AS avg_rating
FROM fact_orders_fixed;

