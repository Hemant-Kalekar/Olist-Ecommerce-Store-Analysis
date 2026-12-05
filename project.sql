CREATE DATABASE ecommerce_project;

USE ecommerce_project;


/* Orders Table Create */

CREATE TABLE olist_orders_dataset (
    order_id VARCHAR(50),
    customer_id VARCHAR(50),
    order_status VARCHAR(50),
    order_purchase_timestamp DATETIME,
    order_approved_at DATETIME,
    order_delivered_carrier_date DATETIME,
    order_delivered_customer_date DATETIME,
    order_estimated_delivery_date DATETIME
);
 
/* Data Load into Orders */

LOAD DATA LOCAL INFILE 'D:/E-Commerce Analytics/E-Commerce/olist_orders_dataset.csv'
INTO TABLE olist_orders_dataset
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;


/* To Check local file connection id on or off */
SHOW VARIABLES LIKE 'local_infile';



/* To check all the data are loaded */
SELECT COUNT(*) AS total_rows
FROM olist_orders_dataset;



 /*Customers Table Create */
CREATE TABLE olist_customers_dataset (
    customer_id VARCHAR(50),
    customer_unique_id VARCHAR(50),
    customer_zip_code_prefix INT,
    customer_city VARCHAR(100),
    customer_state VARCHAR(10)
);


/* Data Load into Customers */
LOAD DATA LOCAL INFILE 'D:/E-Commerce Analytics/E-Commerce/olist_customers_dataset.csv'
INTO TABLE olist_customers_dataset
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;



/* Create Geolocation Table */
CREATE TABLE olist_geolocation_dataset (
    geolocation_zip_code_prefix INT,
    geolocation_lat DECIMAL(10,8),
    geolocation_lng DECIMAL(11,8),
    geolocation_city VARCHAR(100),
    geolocation_state VARCHAR(10)
);



/* Data Load into Geolocation */
LOAD DATA LOCAL INFILE 'D:/E-Commerce Analytics/E-Commerce/olist_geolocation_dataset.csv'
INTO TABLE olist_geolocation_dataset
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;



SELECT COUNT(*) AS total_rows
FROM olist_geolocation_dataset;



/* Create Item Table */
CREATE TABLE olist_order_items_dataset (
    order_id VARCHAR(50),
    order_item_id INT,
    product_id VARCHAR(50),
    seller_id VARCHAR(50),
    shipping_limit_date DATETIME,
    price DECIMAL(10,2),
    freight_value DECIMAL(10,2)
);


/* Data Load into Item */
LOAD DATA LOCAL INFILE 'D:/E-Commerce Analytics/E-Commerce/olist_order_items_dataset.csv'
INTO TABLE olist_order_items_dataset
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;


/* Create Payments Table */
CREATE TABLE olist_order_payments_dataset (
    order_id VARCHAR(50),
    payment_sequential INT,
    payment_type VARCHAR(50),
    payment_installments INT,
    payment_value DECIMAL(10,2)
);



/* Data Load into Payments */
LOAD DATA LOCAL INFILE 'D:/E-Commerce Analytics/E-Commerce/olist_order_payments_dataset.csv'
INTO TABLE olist_order_payments_dataset
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;


/* Create Reviews Table */
CREATE TABLE olist_order_reviews_dataset (
    review_id VARCHAR(50),
    order_id VARCHAR(50),
    review_score INT,
    review_comment_title VARCHAR(255),
    review_comment_message TEXT,
    review_creation_date DATETIME,
    review_answer_timestamp DATETIME
);


/* Data Load into Reviews */
LOAD DATA LOCAL INFILE 'D:/E-Commerce Analytics/E-Commerce/olist_order_reviews_dataset.csv'
INTO TABLE olist_order_reviews_dataset
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

SELECT COUNT(*) AS total_rows
FROM olist_order_reviews_dataset;


/* Create Products Table */
CREATE TABLE olist_products_dataset (
    product_id VARCHAR(50),
    product_category_name VARCHAR(100),
    product_name_lenght INT,
    product_description_lenght INT,
    product_photos_qty INT,
    product_weight_g DECIMAL(10,2),
    product_length_cm DECIMAL(10,2),
    product_height_cm DECIMAL(10,2),
    product_width_cm DECIMAL(10,2)
);


/* Data Load into Products */
LOAD DATA LOCAL INFILE 'D:/E-Commerce Analytics/E-Commerce/olist_products_dataset.csv'
INTO TABLE olist_products_dataset
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

SELECT COUNT(*) AS total_rows
FROM olist_products_dataset;

/* Create Sellers Table */
CREATE TABLE olist_sellers_dataset (
    seller_id VARCHAR(50),
    seller_zip_code_prefix INT,
    seller_city VARCHAR(100),
    seller_state VARCHAR(10)
);


/* Data Load into Sellers */
LOAD DATA LOCAL INFILE 'D:/E-Commerce Analytics/E-Commerce/olist_sellers_dataset.csv'
INTO TABLE olist_sellers_dataset
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;



/* Create Category Traslation Table */
CREATE TABLE product_category_name_translation (
    product_category_name VARCHAR(100),
    product_category_name_english VARCHAR(100)
);


/* Data Load into Category Traslation Table */
LOAD DATA LOCAL INFILE 'D:/E-Commerce Analytics/E-Commerce/product_category_name_translation.csv'
INTO TABLE product_category_name_translation
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;


/* To check all table row count at onces */
SELECT 'customers' AS table_name, COUNT(*) AS total_rows
FROM olist_customers_dataset

UNION ALL

SELECT 'geolocation', COUNT(*)
FROM olist_geolocation_dataset

UNION ALL

SELECT 'order_items', COUNT(*)
FROM olist_order_items_dataset

UNION ALL

SELECT 'order_payments', COUNT(*)
FROM olist_order_payments_dataset

UNION ALL

SELECT 'order_reviews', COUNT(*)
FROM olist_order_reviews_dataset

UNION ALL

SELECT 'orders', COUNT(*)
FROM olist_orders_dataset

UNION ALL

SELECT 'products', COUNT(*)
FROM olist_products_dataset

UNION ALL

SELECT 'sellers', COUNT(*)
FROM olist_sellers_dataset

UNION ALL

SELECT 'category_translation', COUNT(*)
FROM product_category_name_translation;


/* To Check for NULL values */
SELECT
    COUNT(*) AS total_products,
    SUM(product_category_name IS NULL) AS missing_category,
    SUM(product_weight_g IS NULL) AS missing_weight
FROM olist_products_dataset;


/* Check your relationships */


-- Orders → Customers
SELECT COUNT(*)
FROM olist_orders_dataset o
JOIN olist_customers_dataset c
ON o.customer_id = c.customer_id;


-- Orders → Order Items
SELECT COUNT(*)
FROM olist_orders_dataset o
JOIN olist_order_items_dataset oi
ON o.order_id = oi.order_id;


-- Order Items → Products
SELECT COUNT(*)
FROM olist_order_items_dataset oi
JOIN olist_products_dataset p
ON oi.product_id = p.product_id;


-- Order Items → Sellers
SELECT COUNT(*)
FROM olist_order_items_dataset oi
JOIN olist_sellers_dataset
 s
ON oi.seller_id = s.seller_id;


-- Orders → Payments
SELECT COUNT(*)
FROM olist_orders_dataset o
JOIN olist_order_payments_dataset p
ON o.order_id = p.order_id;


-- Orders → Reviews
SELECT COUNT(*)
FROM olist_orders_dataset o
JOIN olist_order_reviews_dataset r
ON o.order_id = r.order_id;



-- 

CREATE VIEW sales_summary AS
SELECT
    o.order_id,
    o.customer_id,
    o.order_status,
    o.order_purchase_timestamp,
    o.order_delivered_customer_date,
    o.order_estimated_delivery_date,
    SUM(oi.price) AS product_sales,
    SUM(oi.freight_value) AS freight_value,
    SUM(oi.price + oi.freight_value) AS total_order_value
FROM olist_orders_dataset o
JOIN olist_order_items_dataset oi
    ON o.order_id = oi.order_id
GROUP BY
    o.order_id,
    o.customer_id,
    o.order_status,
    o.order_purchase_timestamp,
    o.order_delivered_customer_date,
    o.order_estimated_delivery_date;
    
    
--     
SELECT *
FROM sales_summary
LIMIT 10;    




-- KPIs
/* Weekday vs Weekend Payment Statistics */
SELECT
    CASE
        WHEN DAYOFWEEK(o.order_purchase_timestamp) IN (1,7)
        THEN 'Weekend'
        ELSE 'Weekday'
    END AS day_type,
    
    COUNT(DISTINCT o.order_id) AS total_orders,
    ROUND(SUM(p.payment_value),2) AS total_payment,
    ROUND(AVG(p.payment_value),2) AS average_payment

FROM olist_orders_dataset o
JOIN olist_order_payments_dataset p
    ON o.order_id = p.order_id

GROUP BY day_type
ORDER BY day_type;


/* Number of 5-Star Credit Card Orders */
SELECT
    COUNT(DISTINCT r.order_id) AS five_star_credit_card_orders
FROM olist_order_reviews_dataset r
JOIN olist_order_payments_dataset p
    ON r.order_id = p.order_id
WHERE r.review_score = 5
AND p.payment_type = 'credit_card';


/* Average delivery days for Pet Shop */
SELECT
    ROUND(
        AVG(
            DATEDIFF(
                o.order_delivered_customer_date,
                o.order_purchase_timestamp
            )
        ),
        2
    ) AS avg_delivery_days
FROM olist_orders_dataset o
JOIN olist_order_items_dataset oi
    ON o.order_id = oi.order_id
JOIN olist_products_dataset p
    ON oi.product_id = p.product_id
WHERE p.product_category_name = 'pet_shop'
AND o.order_delivered_customer_date IS NOT NULL;


/* Average Price and Payment for São Paulo */
SELECT
    ROUND(AVG(oi.price),2) AS average_price
FROM olist_orders_dataset o
JOIN olist_customers_dataset c
    ON o.customer_id = c.customer_id
JOIN olist_order_items_dataset oi
    ON o.order_id = oi.order_id
WHERE LOWER(c.customer_city) = 'sao paulo';


-- Average payment:
SELECT
    ROUND(AVG(p.payment_value),2) AS average_payment
FROM olist_orders_dataset o
JOIN olist_customers_dataset c
    ON o.customer_id = c.customer_id
JOIN olist_order_payments_dataset p
    ON o.order_id = p.order_id
WHERE LOWER(c.customer_city) = 'sao paulo';


/* Shipping Days vs Review Score */
SELECT
    r.review_score,

    ROUND(
        AVG(
            DATEDIFF(
                o.order_delivered_customer_date,
                o.order_purchase_timestamp
            )
        ),
        2
    ) AS average_shipping_days,

    COUNT(DISTINCT o.order_id) AS total_orders

FROM olist_orders_dataset o

JOIN olist_order_reviews_dataset r
    ON o.order_id = r.order_id

WHERE o.order_delivered_customer_date IS NOT NULL

GROUP BY r.review_score

ORDER BY r.review_score;



-- Sales by Month
SELECT
    DATE_FORMAT(order_purchase_timestamp, '%Y-%m') AS month,
    COUNT(*) AS total_orders,
    ROUND(SUM(product_sales),2) AS total_sales
FROM sales_summary
GROUP BY month
ORDER BY month;


-- Sales by State
SELECT
    c.customer_state,
    COUNT(DISTINCT o.order_id) AS total_orders,
    ROUND(SUM(oi.price),2) AS total_sales
FROM olist_orders_dataset o

JOIN olist_customers_dataset c
    ON o.customer_id = c.customer_id

JOIN olist_order_items_dataset oi
    ON o.order_id = oi.order_id

GROUP BY c.customer_state
ORDER BY total_sales DESC;






