SET FOREIGN_KEY_CHECKS = 0;

DROP TABLE IF EXISTS order_reviews_staging;

CREATE TABLE order_reviews_staging (
    review_id VARCHAR(50),
    order_id VARCHAR(50),
    review_score VARCHAR(50),
    review_comment_title VARCHAR(255),
    review_comment_message TEXT,
    review_creation_date VARCHAR(50),
    review_answer_timestamp VARCHAR(50)
);

LOAD DATA LOCAL INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/olist_order_reviews_dataset.csv'
INTO TABLE order_reviews_staging
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

INSERT INTO order_reviews (
    review_id,
    order_id,
    review_score,
    review_comment_title,
    review_comment_message,
    review_creation_date,
    review_answer_timestamp
)
SELECT
    review_id,
    order_id,
    NULLIF(review_score,''),
    NULLIF(review_comment_title,''),
    NULLIF(review_comment_message,''),
    STR_TO_DATE(NULLIF(review_creation_date,''), '%Y-%m-%d %H:%i:%s'),
    STR_TO_DATE(NULLIF(review_answer_timestamp,''), '%Y-%m-%d %H:%i:%s')
FROM order_reviews_staging
WHERE review_creation_date LIKE '____-__-__ __:__:__';

DROP TABLE order_reviews_staging;

SET FOREIGN_KEY_CHECKS = 1;
