CREATE TEMPORARY TABLE review_agg_fixed2 AS
SELECT 
	order_id,
    ROUND(AVG(review_score),1) AS review_score
FROM order_reviews
GROUP BY order_id;


