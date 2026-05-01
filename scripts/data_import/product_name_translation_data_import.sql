SET FOREIGN_KEY_CHECKS = 0;

DROP TABLE IF EXISTS product_category_translation_staging;

CREATE TABLE product_category_translation_staging (
    product_category_name VARCHAR(100),
    product_category_name_english VARCHAR(100)
);

LOAD DATA LOCAL INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/product_category_name_translation.csv'
INTO TABLE product_category_translation_staging
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

INSERT INTO product_category_translation (
    product_category_name,
    product_category_name_english
)
SELECT
    NULLIF(product_category_name,''),
    NULLIF(product_category_name_english,'')
FROM product_category_translation_staging;

DROP TABLE product_category_translation_staging;

SET FOREIGN_KEY_CHECKS = 1;

