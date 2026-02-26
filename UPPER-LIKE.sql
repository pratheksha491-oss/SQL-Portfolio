--We can use UPPER and use all capitals
SELECT
 product_id,
 product_name,
 retail_price
FROM `wisdom_pets.products`
WHERE upper(product_name) LIKE '%DOG%';
