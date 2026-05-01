SET FOREIGN_KEY_CHECKS = 0;

DROP TABLE IF EXISTS geolocation_staging;

CREATE TABLE geolocation_staging (
    geolocation_zip_code_prefix VARCHAR(50),
    geolocation_lat VARCHAR(50),
    geolocation_lng VARCHAR(50),
    geolocation_city VARCHAR(100),
    geolocation_state VARCHAR(10)
);

LOAD DATA LOCAL INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/olist_geolocation_dataset.csv'
INTO TABLE geolocation_staging
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

INSERT INTO geolocation (
    geolocation_zip_code_prefix,
    geolocation_lat,
    geolocation_lng,
    geolocation_city,
    geolocation_state
)
SELECT
    NULLIF(geolocation_zip_code_prefix,''),
    NULLIF(geolocation_lat,''),
    NULLIF(geolocation_lng,''),
    NULLIF(geolocation_city,''),
    NULLIF(geolocation_state,'')
FROM geolocation_staging;

DROP TABLE geolocation_staging;

SET FOREIGN_KEY_CHECKS = 1;

