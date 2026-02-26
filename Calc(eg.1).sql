--what is the price range of products?
SELECT
 MIN(retail_price) AS minimum_price,
 MAX(retail_price) AS maximum_price
FROM `wisdom_pets.products`