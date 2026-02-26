--Product category not in Care And Supplements
SELECT
 product_id,
 product_name,
 category_name,
 retail_price
FROM `wisdom_pets.products`
WHERE category_name NOT IN (
  'Care',
  'Supplement'
)
ORDER BY category_name;
