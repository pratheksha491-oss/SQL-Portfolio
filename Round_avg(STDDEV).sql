--what are the avg and std of the retail price for all wisdom pet products?

SELECT
 ROUND(
   AVG(retail_price),
   2
 ) AS average_retail_price,
 ROUND(
   STDDEV(retail_price),
   2
 ) AS std_retail_price
FROM `wisdom_pets.products`