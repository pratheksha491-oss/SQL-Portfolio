/* ----------------------------------------------
How many products are between the price bands of:
 $1 to $5
 $5 to $10
 $10 to $25
 $25 +
------------------------------------------------*/

SELECT
 CASE
    WHEN retail_price BETWEEN 1 AND 5 
      THEN '$1 to $5'
    WHEN retail_price > 5 AND retail_price <= 10
      THEN '$5 to $10'
    WHEN retail_price > 10 AND retail_price <= 25
      THEN '$10 to $25'
    WHEN retail_price > 25
      THEN '$25+'
    ELSE NULL
  END AS PRICE_BAND,
  COUNT(*) AS product_count
FROM `wisdom_pets.products`
GROUP BY PRICE_BAND