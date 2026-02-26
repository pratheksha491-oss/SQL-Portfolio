--Multiple group by calculations
SELECT
 category_name,
 COUNT(*) AS record_count,
 AVG(retail_price) AS average_retail_price,
 MAX(rating) AS max_rating
FROM `wisdom_pets.products`
GROUP BY category_name
ORDER BY category_name;