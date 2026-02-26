--product with specific product IDs 
SELECT
 product_id,
 product_name,
 retail_price
FROM `wisdom_pets.products`
WHERE product_id IN (100013, 100041, 100051)
ORDER BY product_id;