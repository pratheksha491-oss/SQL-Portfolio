--Which products contain the word "Dog"?(Wildcard characters)
SELECT
 product_id,
 product_name,
 retail_price
FROM `wisdom_pets.products`
WHERE product_name LIKE '%Dog%';