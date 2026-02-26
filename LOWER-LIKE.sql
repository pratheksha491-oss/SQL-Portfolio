--We can use LOWER and use all lowercase
SELECT
 product_id,
 product_name,
 retail_price
FROM `wisdom_pets.products`
WHERE LOWER(product_name) LIKE '%dog%';
