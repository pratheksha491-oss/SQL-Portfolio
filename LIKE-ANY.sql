--We can use LIKE ANY similarly to IN 
SELECT
 product_id,
 product_name,
 retail_price
FROM `wisdom_pets.products`
WHERE product_name LIKE ANY ('%Dog%', '%Cat%')
