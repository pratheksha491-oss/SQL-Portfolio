--count functions can also be used with WHERE clause
SELECT 
 COUNT(*) AS record_count,
 COUNT(rating) AS rating_count,
 COUNT(DISTINCT category_name) AS unique_category_count,
 COUNT(DISTINCT rating) AS unique_category_count,
FROM `wisdom_pets.products`
WHERE retail_price <= 6;