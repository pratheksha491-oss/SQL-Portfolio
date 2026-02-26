--bigquery math operations
--Top five products by wholesale price
SELECT
 product_id,
 product_name,
 retail_price,
 wholesale_discount_percentage,
 ROUND(
  retail_price * (
    1 - wholesale_discount_percentage / 100
  ),
  2
 ) AS wholesale_price
FROM `wisdom_pets.products`
ORDER BY wholesale_price DESC
LIMIT 5;