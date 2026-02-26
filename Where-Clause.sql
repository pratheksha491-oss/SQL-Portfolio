--What is the most expensive product in the Care category?

SELECT
 product_id,
 product_name,
 retail_price,
 category_name
FROM `wisdom_pets.products`
WHERE category_name = "Care"
ORDER BY retail_price DESC