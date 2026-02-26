--products with specific product names
SELECT
  product_id,
  product_name,
  retail_price
FROM `wisdom_pets.products`
WHERE product_name IN (
  'Strong Joints Cat Supplement',
  'Strong Joints Dog Supplement'
);
