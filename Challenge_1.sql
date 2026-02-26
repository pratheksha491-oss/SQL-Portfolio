--To find the five star rating products
SELECT
 product_id,
 product_name,
 category_name,
 retail_price,
 rating
FROM `wisdom_pets.products`
WHERE rating >= 5.0
ORDER BY retail_price ASC


 