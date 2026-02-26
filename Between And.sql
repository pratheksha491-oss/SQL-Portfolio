--Products between 15$ and 55$
SELECT
 product_id,
 product_name,
 retail_price
 FROM `wisdom_pets.products`
 WHERE retail_price BETWEEN 15 AND 55
 ORDER BY retail_price;
