--Which Care products have wholesale discount between 20 and 30% ?
SELECT
 product_id,
 product_name,
 retail_price,
 category_name,
 wholesale_discount_percentage
FROM `wisdom_pets.products`
WHERE
 category_name = 'Care'
 AND wholesale_discount_percentage BETWEEN 20 AND 30;