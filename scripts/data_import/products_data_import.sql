SET FOREIGN_KEY_CHECKS = 0;

CREATE TABLE products_staging (
	product_id VARCHAR(50),
    product_category_name VARCHAR(100),
    product_name_lenght VARCHAR(50),
    product_description_lenght VARCHAR(50),
    product_photos_qty VARCHAR(50),
    product_weight_g VARCHAR(50),
    product_length_cm VARCHAR(50),
    product_height_cm VARCHAR(50),
    product_width_cm VARCHAR(50)
);

LOAD DATA LOCAL INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/olist_products_dataset.csv'
INTO TABLE products_staging
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

INSERT INTO products (
    product_id,
    product_category_name,
    product_name_lenght,
    product_description_lenght,
    product_photos_qty,
    product_weight_g,
    product_length_cm,
    product_height_cm,
    product_width_cm
)
SELECT
    product_id,
    product_category_name,
    NULLIF(product_name_lenght, ''),
    NULLIF(product_description_lenght, ''),
    NULLIF(product_photos_qty, ''),
    NULLIF(product_weight_g, ''),
    NULLIF(product_length_cm, ''),
    NULLIF(product_height_cm, ''),
    NULLIF(product_width_cm, '')
FROM products_staging;

SET FOREIGN_KEY_CHECKS = 1;


