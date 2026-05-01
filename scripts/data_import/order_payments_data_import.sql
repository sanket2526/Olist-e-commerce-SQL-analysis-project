SET FOREIGN_KEY_CHECKS = 0;

DROP TABLE IF EXISTS order_payments_staging;

CREATE TABLE order_payments_staging (
    order_id VARCHAR(50),
    payment_sequential VARCHAR(50),
    payment_type VARCHAR(30),
    payment_installments VARCHAR(50),
    payment_value VARCHAR(50)
);

LOAD DATA LOCAL INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/olist_order_payments_dataset.csv'
INTO TABLE order_payments_staging
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

INSERT INTO order_payments (
    order_id,
    payment_sequential,
    payment_type,
    payment_installments,
    payment_value
)
SELECT
    order_id,
    NULLIF(payment_sequential,''),
    NULLIF(payment_type,''),
    NULLIF(payment_installments,''),
    NULLIF(payment_value,'')
FROM order_payments_staging;

DROP TABLE order_payments_staging;

SET FOREIGN_KEY_CHECKS = 1;

