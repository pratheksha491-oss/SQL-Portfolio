--This exactly matches Dog only
SELECT
  product_id,
  product_name,
  retail_price
 FROM `wisdom_pets.products`
 WHERE product_name LIKE 'Dog';
-- you have to provide wildcard charac's [%]
