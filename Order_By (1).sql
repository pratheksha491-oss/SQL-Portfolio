 --For finding the discount percentage of each category 
SELECT 
 product_id,
  product_name,
  category_name,
  retail_price,
  wholesale_discount_percentage
FROM `wisdom_pets.products`
ORDER BY 
 category_name,
 wholesale_discount_percentage DESC;
