--Calculate supplement category summary statistics

SELECT
 AVG(retail_price) AS average_retail_price,
 STDDEV(retail_price) AS stddev_retail_price,
 COUNT(DISTINCT product_id) AS unique_product_count,
 FROM `wisdom_pets.products`
 WHERE category_name = 'Supplement';

