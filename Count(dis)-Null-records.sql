-- COUNT DISTINCT ignores NULLs 
SELECT
 product_id,
 product_name,
 rating
FROM `wisdom_pets.products`
ORDER BY rating;