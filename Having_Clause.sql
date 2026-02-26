--Having Clause
SELECT
 category_name,
 COUNT(*) AS record_count,
 AVG(retail_price) AS average_retail_price,
 MAX(rating) AS max_rating
FROM `wisdom_pets.products`
GROUP BY category_name
HAVING average_retail_price < 10
ORDER BY category_name;